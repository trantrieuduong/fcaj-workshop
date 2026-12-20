---
title: "Blog 1"
date: 2026-12-14
weight: 1
chapter: false
pre: " <b> 3.1. </b> "
---

# DYNAMODB SINGLE-TABLE DESIGN | Tư duy NoSQL khác gì RDS? Cách chọn Partition Key, Sort Key và GSI

**Tác giả:** [Trần Triều Dương](https://www.facebook.com/trantrieuduong.ttd/)

### VẤN ĐỀ

Nhiều bạn chuyển từ RDS sang DynamoDB bằng cách “mang nguyên ERD sang”: 3 bảng `customers`, `orders`, `order_items` rồi tự ghép bằng code. Kết quả: xem 1 đơn hàng phải gọi 3 request, thêm tính năng lại phải Scan cả bảng, hóa đơn tăng theo.

Gốc rễ là tư duy. DynamoDB không có JOIN, nó buộc mình quyết định trước “sẽ truy vấn thế nào”, rồi tổ chức dữ liệu để mỗi truy vấn chỉ tốn 1 request.

### 1. RDS VS DYNAMODB: KHÁC Ở ĐÂU?

* **Điểm xuất phát:** RDS đi từ ERD, DynamoDB đi từ danh sách access pattern.
* **Quan hệ:** RDS JOIN lúc đọc, DynamoDB “JOIN” lúc ghi (để các item hay đọc cùng nhau vào cùng một item collection).
* **Truy vấn:** SQL tự do, so với chỉ GetItem/Query theo key hoặc index (Scan đắt và chậm).
* **Mở rộng:** Tăng cấu hình instance, so với tự chia partition (mỗi partition tối đa 10 GB).
* **Chi phí:** Theo instance, so với theo byte đọc/ghi (1 WCU ghi 1 KB/s, 1 RCU đọc 4 KB/s).
* **Khi yêu cầu đổi:** RDS thêm cột/index khá dễ, DynamoDB thường phải đổi key hoặc thêm GSI.

Bước đầu tiên không phải vẽ ERD, mà là liệt kê access pattern.

### 2. SINGLE-TABLE: LƯU CÙNG NHAU NHỮNG GÌ ĐƯỢC ĐỌC CÙNG NHAU

Nhiều loại entity nằm trong một bảng (áp dụng trong phạm vi 1 service, mỗi service nên có bảng riêng).

Ví dụ bảng Shop (`PK | SK`):

```text
CUSTOMER#c001 | PROFILE
ORDER#o1001   | HEADER
ORDER#o1001   | ITEM#sku-9
ORDER#o1001   | ITEM#sku-12
```

Xem chi tiết đơn + các dòng hàng (chỗ RDS cần JOIN) chỉ là 1 Query với `PK = ORDER#o1001`. `HEADER` luôn đứng trước `ITEM#` nhờ thứ tự Sort Key.

### 3. CHỌN PARTITION KEY

* Cardinality cao, truy cập đều. Mỗi partition chịu tối đa 3.000 read unit/s và 1.000 write unit/s.
* Tránh PK ít giá trị như `status`, `country`, `date` vì mọi request đổ vào vài key nóng.
* Dùng tiền tố entity (`CUSTOMER#`, `ORDER#`) để không đụng nhau.
* Một key ghi quá 1.000 lần/giây thì dùng write sharding (hậu tố `0–9`). Đổi lại, khi đọc phải Query từng shard rồi gộp kết quả.

### 4. CHỌN SORT KEY

* Thiết kế phân cấp, ví dụ `ORDER#<createdAt>#<orderId>`, để dùng `begins_with`, `between` và lấy mới nhất trước (`ScanIndexForward=false`).
* Dùng ISO 8601 (UTC) hoặc ULID để sắp theo thời gian.
* Đừng thay thiết kế key bằng `FilterExpression`: nó lọc sau khi đã đọc nên vẫn tính tiền.
* Giới hạn: `PK <= 2.048 byte`, `SK <= 1.024 byte`, `item <= 400 KB`.

### 5. GSI (GLOBAL SECONDARY INDEX)

Ví dụ trong bài:

* **GSI1:** Đơn của một khách (mới nhất trước) và tra khách theo email, dùng chung 1 index (GSI overloading).
* **GSI2 (sparse):** Chỉ chứa đơn đang mở. Đơn hoàn tất thì `REMOVE` thuộc tính key, đơn tự rời index. Dùng `OPEN#0..3` để chia shard.

Cần nhớ:

* GSI chỉ eventually consistent và chỉ đọc được phần đã project.
* Mỗi lần ghi có thuộc tính của GSI đều tốn thêm write capacity, nên chỉ tạo khi có access pattern thật (mặc định tối đa 20 GSI/bảng).
* GSI không đảm bảo unique. Muốn email không trùng cần item khóa riêng + `ConditionExpression`.
* Từ 11/2025, GSI hỗ trợ multi-attribute key: tối đa 4 thuộc tính cho PK và 4 cho SK, khỏi ghép chuỗi thủ công, không tính phí thêm (bảng gốc vẫn 1 PK + 1 SK).
* LSI phải khai báo lúc tạo bảng và giới hạn item collection 10 GB, nên ưu tiên GSI.

![DynamoDB Single-Table Design](/images/3-BlogsPosted/post1.jpg)

### KẾT LUẬN

Single-table không phải mục tiêu, mà là hệ quả của việc thiết kế theo truy vấn: gom cái gì đọc cùng nhau, chọn PK để tải phân tán đều, dùng SK để một Query lấy đúng phần cần, thêm GSI cho các cách truy cập còn lại. Nếu bảng DynamoDB của bạn đang giống hệt ERD cũ, hãy thử bắt đầu lại từ danh sách access pattern.

### TÀI LIỆU THAM KHẢO

* [Data Modeling foundations in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/data-modeling-foundations.html)
* [Best practices for designing and using partition keys effectively in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/bp-partition-key-design.html)
* [Using Global Secondary Indexes in DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GSI.html)
* [Single-table vs. multi-table design in Amazon DynamoDB](https://aws.amazon.com/blogs/database/single-table-vs-multi-table-design-in-amazon-dynamodb/)
* [Choosing the Right DynamoDB Partition Key](https://aws.amazon.com/blogs/database/choosing-the-right-dynamodb-partition-key/)
* [Bài viết gốc trên AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2369664573798501)
