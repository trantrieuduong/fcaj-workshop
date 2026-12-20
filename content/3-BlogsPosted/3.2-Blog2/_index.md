---
title: "Blog 2"
date: 2026-12-13
weight: 2
chapter: false
pre: " <b> 3.2. </b> "
---

# BUILDING A CONTEXTUAL CHATBOT WITH AMAZON BEDROCK KNOWLEDGE BASES

**Author:** [Van Phu Hien](https://www.facebook.com/profile.php?id=100038574930966)

A chatbot that only answers basic questions offers limited value. To be truly useful, a chatbot needs to respond based on an organization's internal data. This post summarizes and shares a solution for building a contextual chatbot using Amazon Bedrock Knowledge Bases.

### 1. RAG AND THE CHALLENGES OF BUILDING IT YOURSELF

Retrieval Augmented Generation (RAG) combines an LLM with an information retrieval step from a private data store, grounding answers in real data and reducing "hallucination." RAG consists of two flows:

* **Data ingestion:** Documents are split into chunks, converted into embeddings, and stored in a vector database.
* **Answer generation:** The user's question is converted into an embedding, matched against the most similar chunks, and injected into the prompt for the LLM to answer.

Building RAG from scratch requires managing multiple components (vector database, retrieval, prompting, models) and manually tuning chunk sizes, generating embeddings, and more. This setup phase can take several weeks.

### 2. AMAZON BEDROCK KNOWLEDGE BASES

This is a fully managed, serverless service:

* The `StartIngestionJob` API automatically chunks documents, generates embeddings, and writes them into a vector index.
* The `RetrieveAndGenerate` API retrieves relevant chunks and invokes the LLM to generate the answer.
* All retrieved information includes source citations.
* Supports short-term conversational memory via `sessionId`.

### 3. SOLUTION ARCHITECTURE

**Data ingestion flow:**

1. Upload documents to Amazon S3.
2. S3 triggers AWS Lambda to sync with the knowledge base.
3. Lambda calls `StartIngestionJob`. Documents are chunked, embedded using Amazon Titan, and stored in Amazon OpenSearch Serverless.

**Q&A flow:**

1. The user enters a question in the React UI.
2. The request passes through Amazon API Gateway to Lambda, which calls `RetrieveAndGenerate`.
3. The question is vectorized, similar chunks are retrieved, combined into the prompt, and sent to the LLM.
4. The answer and citations are displayed to the user.

![Amazon Bedrock Knowledge Bases Chatbot Architecture](/images/3-BlogsPosted/post2_1.jpg)

### 4. DEPLOYMENT

1. Enable model access for Titan Embeddings G1 - Text and Claude Instant 1.2 in Bedrock.
2. Install AWS CLI, AWS CDK, Node.js 20.x, and Docker.
3. Clone the `aws-samples/amazon-bedrock-rag` repository, navigate to the `backend` folder, run `npm install`, and then `cdk deploy --context allowedip="x.x.x.x/32"`. Record two outputs: `APIGatewayUrl` and `DocsBucketName`.
4. Upload Amazon's shareholder letter into the `DocsBucketName` bucket.
5. Navigate to the `frontend` folder, run `npm install` and `npm run start`, enter the API Gateway URL, and start asking questions.

![CDK BackendStack Deployment Outputs](/images/3-BlogsPosted/post2_2.jpg)

### 5. RESULTS

For example, asking "What is AWS year-over-year revenue in 2022?" returns that AWS revenue grew 29%. Thanks to `sessionId`, the chatbot also understands follow-up questions such as "and, 2021?" without repeating the context.

Note: Run `cdk destroy` to clean up resources after testing to avoid unnecessary costs.

![Chatbot Q&A Result with Citation](/images/3-BlogsPosted/post2_3.jpg)

### 6. CONCLUSION

Amazon Bedrock Knowledge Bases enables building a serverless RAG system without manually handling chunking, embeddings, or retrieval infrastructure, allowing teams to focus on business logic and user experience.

### REFERENCES

* [AWS: Build a contextual chatbot application using Amazon Bedrock Knowledge Bases](https://aws.amazon.com/blogs/machine-learning/build-a-contextual-chatbot-application-using-knowledge-bases-for-amazon-bedrock/)
* [AWS: Amazon Bedrock Knowledge Bases](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base.html)
* [GitHub: aws-samples/amazon-bedrock-rag](https://github.com/aws-samples/amazon-bedrock-rag)
* [Original post on AWS Study Group](https://web.facebook.com/groups/awsstudygroupfcj/posts/2370335717064720)
