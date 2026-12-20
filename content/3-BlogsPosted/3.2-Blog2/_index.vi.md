---
title: "Blog 2"
date: 2026-12-13
weight: 2
chapter: false
pre: " <b> 3.2. </b> "
---

# XÂY DỰNG CHATBOT CÓ NGỮ CẢNH VỚI AMAZON BEDROCK KNOWLEDGE BASES

**Tác giả:** [Văn Phú Hiền](https://www.facebook.com/profile.php?id=100038574930966)

Chatbot chỉ trả lời câu hỏi cơ bản thì giá trị khá hạn chế. Để thực sự hữu ích, chatbot cần trả lời dựa trên dữ liệu nội bộ của doanh nghiệp. Trong bài viết này sẽ tổng hợp và chia sẻ giải pháp xây dựng chatbot bằng Amazon Bedrock Knowledge Bases.

### 1. RAG VÀ THÁCH THỨC KHI TỰ XÂY DỰNG

Retrieval Augmented Generation (RAG) kết hợp LLM với bước truy xuất thông tin từ kho dữ liệu riêng, giúp câu trả lời bám sát dữ liệu thật và giảm hiện tượng “hallucination”. RAG gồm hai luồng:

* **Nạp dữ liệu:** Tài liệu được chia thành chunk, chuyển thành embedding và lưu vào vector database.
* **Sinh câu trả lời:** Câu hỏi được chuyển thành embedding, tìm các chunk giống nhất, ghép vào prompt để LLM trả lời.

Tự xây dựng RAG đòi hỏi quản lý nhiều thành phần (vector database, truy xuất, prompt, mô hình) và phải tự chọn kích thước chunk, tạo embedding... Phần chuẩn bị này có thể mất nhiều tuần.

### 2. AMAZON BEDROCK KNOWLEDGE BASES

Đây là dịch vụ serverless, được quản lý hoàn toàn:

* API `StartIngestionJob` tự động chia chunk, tạo embedding và ghi vào vector index.
* API `RetrieveAndGenerate` truy xuất chunk liên quan và gọi LLM để trả lời.
* Mọi thông tin truy xuất đều có trích dẫn nguồn (citation).
* Hỗ trợ bộ nhớ ngắn hạn cho hội thoại qua `sessionId`.

### 3. KIẾN TRÚC GIẢI PHÁP

**Luồng nạp dữ liệu:**

1. Tải tài liệu lên Amazon S3.
2. S3 kích hoạt AWS Lambda để đồng bộ với knowledge base.
3. Lambda gọi `StartIngestionJob`. Tài liệu được chia chunk, chuyển thành embedding bằng Amazon Titan và lưu vào Amazon OpenSearch Serverless.

**Luồng hỏi đáp:**

1. Người dùng nhập câu hỏi trên giao diện React.
2. Yêu cầu đi qua Amazon API Gateway tới Lambda, gọi `RetrieveAndGenerate`.
3. Câu hỏi được chuyển thành vector, tìm chunk tương đồng, ghép vào prompt và gửi tới LLM.
4. Câu trả lời và trích dẫn được hiển thị cho người dùng.

![Kiến trúc giải pháp Chatbot Amazon Bedrock Knowledge Bases](/images/3-BlogsPosted/post2_1.jpg)

### 4. TRIỂN KHAI

1. Bật quyền truy cập mô hình Titan Embeddings G1 - Text và Claude Instant 1.2 trong Bedrock.
2. Cài AWS CLI, AWS CDK, Node.js 20.x và Docker.
3. Clone repo `aws-samples/amazon-bedrock-rag`, vào thư mục `backend`, chạy `npm install` rồi `cdk deploy --context allowedip="x.x.x.x/32"`. Ghi lại hai output: `APIGatewayUrl` và `DocsBucketName`.
4. Upload thư cổ đông của Amazon vào bucket `DocsBucketName`.
5. Vào thư mục `frontend`, chạy `npm install` và `npm run start`, nhập API Gateway URL rồi đặt câu hỏi.

![Kết quả triển khai CDK BackendStack](/images/3-BlogsPosted/post2_2.jpg)

### 5. KẾT QUẢ

Ví dụ: Hỏi “What is AWS year-over-year revenue in 2022?” chatbot trả lời doanh thu AWS tăng 29%. Nhờ `sessionId`, chatbot còn hiểu được các câu hỏi nối tiếp như “and, 2021?” mà không cần nhắc lại ngữ cảnh.

Lưu ý: Chạy `cdk destroy` để xóa tài nguyên sau khi thử, tránh phát sinh chi phí.

![Kết quả hỏi đáp Chatbot kèm trích dẫn nguồn](/images/3-BlogsPosted/post2_3.jpg)

### 6. KẾT LUẬN

Amazon Bedrock Knowledge Bases giúp xây dựng hệ thống RAG serverless mà không phải tự lo chia chunk, embedding hay hạ tầng truy xuất, để nhóm phát triển tập trung vào nghiệp vụ và trải nghiệm người dùng.

### TÀI LIỆU THAM KHẢO

* [AWS: Build a contextual chatbot application using Amazon Bedrock Knowledge Bases](https://aws.amazon.com/blogs/machine-learning/build-a-contextual-chatbot-application-using-knowledge-bases-for-amazon-bedrock/)
* [AWS: Amazon Bedrock Knowledge Bases](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base.html)
* [GitHub: aws-samples/amazon-bedrock-rag](https://github.com/aws-samples/amazon-bedrock-rag)
* [Bài viết gốc trên AWS Study Group](https://web.facebook.com/groups/awsstudygroupfcj/posts/2370335717064720)
