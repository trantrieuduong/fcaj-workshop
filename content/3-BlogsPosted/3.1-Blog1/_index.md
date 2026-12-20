---
title: "Blog 1"
date: 2026-12-14
weight: 1
chapter: false
pre: " <b> 3.1. </b> "
---

# DYNAMODB SINGLE-TABLE DESIGN | How NoSQL Mindset Differs from RDS & Choosing Partition Key, Sort Key, and GSI

**Author:** [Tran Trieu Duong](https://www.facebook.com/trantrieuduong.ttd/)

### THE PROBLEM

Many developers migrate from RDS to DynamoDB by "bringing the exact ERD over": 3 tables (`customers`, `orders`, `order_items`) and joining them manually in application code. As a result, viewing a single order requires 3 requests, adding new features forces full table Scans, and the AWS bill keeps rising.

The root cause is mindset. DynamoDB does not have JOINs; it forces you to decide upfront "how you will query the data," and then organize the data so each query takes only 1 request.

### 1. RDS VS DYNAMODB: WHERE DO THEY DIFFER?

* **Starting point:** RDS starts from an ERD; DynamoDB starts from a list of access patterns.
* **Relationships:** RDS performs JOINs at read time; DynamoDB "JOINs" at write time (grouping items frequently read together into the same item collection).
* **Queries:** Free-form SQL versus `GetItem`/`Query` by key or index (Scan is expensive and slow).
* **Scaling:** Scaling up instance specs versus automatic partitioning (each partition is up to 10 GB).
* **Pricing:** Per instance versus per bytes read/written (1 WCU writes 1 KB/s, 1 RCU reads 4 KB/s).
* **When requirements change:** In RDS, adding columns/indexes is fairly easy; in DynamoDB, you often need to redesign keys or add a GSI.

The first step is not drawing an ERD, but listing access patterns.

### 2. SINGLE-TABLE: STORING ITEMS READ TOGETHER IN ONE PLACE

Multiple entity types live in a single table (applied within the scope of one service; each service should have its own table).

Example Shop table (`PK | SK`):

```text
CUSTOMER#c001 | PROFILE
ORDER#o1001   | HEADER
ORDER#o1001   | ITEM#sku-9
ORDER#o1001   | ITEM#sku-12
```

Fetching order details plus line items (where RDS would require a JOIN) is just 1 `Query` with `PK = ORDER#o1001`. `HEADER` always comes before `ITEM#` thanks to Sort Key ordering.

### 3. CHOOSING A PARTITION KEY

* High cardinality and even access distribution. Each partition supports up to 3,000 read units/s and 1,000 write units/s.
* Avoid low-cardinality PKs like `status`, `country`, or `date`, as all requests hit a few hot keys.
* Use entity prefixes (`CUSTOMER#`, `ORDER#`) to prevent collisions.
* If a single key receives more than 1,000 writes/second, use write sharding (suffixes `0–9`). In return, reads must `Query` each shard and merge results.

### 4. CHOOSING A SORT KEY

* Use hierarchical design, such as `ORDER#<createdAt>#<orderId>`, to leverage `begins_with`, `between`, and retrieve the newest items first (`ScanIndexForward=false`).
* Use ISO 8601 (UTC) or ULID for chronological sorting.
* Do not replace proper key design with `FilterExpression`: it filters after reading, so you still pay for the read capacity.
* Limits: `PK <= 2,048 bytes`, `SK <= 1,024 bytes`, `item <= 400 KB`.

### 5. GSI (GLOBAL SECONDARY INDEX)

Examples in this design:

* **GSI1:** Orders of a customer (newest first) and looking up a customer by email, sharing a single index (GSI overloading).
* **GSI2 (sparse):** Contains only open orders. Once completed, `REMOVE` the key attribute and the order automatically leaves the index. Use `OPEN#0..3` for sharding.

Key things to remember:

* GSIs are eventually consistent only and can only read projected attributes.
* Every write that includes GSI key attributes consumes additional write capacity, so only create GSIs for real access patterns (default limit: 20 GSIs per table).
* GSIs do not enforce uniqueness. To keep emails unique, use a separate lock item plus `ConditionExpression`.
* Since 11/2025, GSIs support multi-attribute keys: up to 4 attributes for PK and 4 for SK, eliminating manual string concatenation at no extra cost (the base table still uses 1 PK + 1 SK).
* LSIs must be declared at table creation and limit item collections to 10 GB, so GSIs are generally preferred.

![DynamoDB Single-Table Design](/images/3-BlogsPosted/post1.jpg)

### CONCLUSION

Single-table design is not the end goal, but the natural outcome of query-driven modeling: group what is read together, choose a PK that distributes load evenly, use SK so one `Query` fetches the exact slice needed, and add GSIs for remaining access patterns. If your DynamoDB table still mirrors an old ERD, try starting over from your access pattern list.

### REFERENCES

* [Data Modeling foundations in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/data-modeling-foundations.html)
* [Best practices for designing and using partition keys effectively in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/bp-partition-key-design.html)
* [Using Global Secondary Indexes in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GSI.html)
* [Single-table vs. multi-table design in Amazon DynamoDB](https://aws.amazon.com/blogs/database/single-table-vs-multi-table-design-in-amazon-dynamodb/)
* [Choosing the Right DynamoDB Partition Key](https://aws.amazon.com/blogs/database/choosing-the-right-dynamodb-partition-key/)
* [Original post on AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2369664573798501)
