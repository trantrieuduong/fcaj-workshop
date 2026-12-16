---
title: "Worklog Tuần 8"
date: 2026-11-28
weight: 8
chapter: false
pre: " <b> 1.8. </b> "
---

### Mục tiêu tuần 8:

* Họp nhóm thống nhất đề tài workshop (**AI SpeakApp** – Ứng dụng luyện nói tiếng Anh thời gian thực với AI trên AWS), phạm vi bài toán và phân chia vai trò giữa nhóm Thiết kế và nhóm Triển khai.
* Nghiên cứu thông số kỹ thuật, cơ chế vận hành và giới hạn dịch vụ của các thành phần cốt lõi: Amazon Bedrock (Nova 2.5 Sonic), AWS Lambda, Amazon API Gateway, Amazon Cognito, Amazon SQS và Amazon DynamoDB.
* Tìm hiểu mô hình cấp credentials tạm thời cho trình duyệt qua AWS STS (Voice Broker) và cơ chế tải bản ghi âm riêng tư lên Amazon S3 qua Presigned URL.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Chủ đề: Họp nhóm khởi động Workshop & Chốt phạm vi bài toán AI SpeakApp**<br>• *Nội dung:* Trao đổi cùng các thành viên trong nhóm để xác định bài toán thực tế (thiếu phản xạ nói tiếng Anh, độ trễ ở chuỗi STT -> LLM -> TTS, rủi ro lộ credentials từ trình duyệt, kiểm soát chi phí và quota AI). Thống nhất các phần nằm ngoài phạm vi workshop (viết code frontend chi tiết từ đầu, chấm điểm phát âm theo từng âm, đa ngôn ngữ, pipeline CI/CD).<br>• *Phân công:* Thống nhất chia 2 nhóm gồm nhóm Thiết kế (phụ trách kiến trúc, luồng xử lý, bảo mật, ước tính chi phí) và nhóm Triển khai (phụ trách dựng hạ tầng và cấu hình dịch vụ trên AWS). | 23/11/2026 | 23/11/2026 | [Tài liệu tổng quan Workshop AI SpeakApp](../../2-Proposal/) |
| **3** | **Chủ đề: Nghiên cứu Amazon Bedrock Nova 2.5 Sonic & Cơ chế Bidirectional Streaming**<br>• *Kiến thức:* Tìm hiểu mô hình Nova 2.5 Sonic với khả năng Speech-to-Speech độ trễ thấp thông qua API `InvokeModelWithBidirectionalStream`; xác định yêu cầu định tuyến In-Region tại Region Asia Pacific (Tokyo - `ap-northeast-1`).<br>• *Phân tích kỹ thuật:* Nghiên cứu khả năng tái sử dụng một model duy nhất cho cả hội thoại giọng nói thời gian thực lẫn phân tích transcript bất đồng bộ bằng cách gửi event `TEXT` (`contentStart` với role `USER`, `textInput`) và nhận kết quả JSON đầu ra; ghi nhận giới hạn mặc định 20 phiên stream đồng thời mỗi tài khoản trên mỗi Region. | 24/11/2026 | 24/11/2026 | [Amazon Bedrock User Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/) |
| **4** | **Chủ đề: Tìm hiểu cơ chế Voice Broker (AWS STS) & Upload Audio qua Presigned URL**<br>• *Kiến thức:* Nghiên cứu quy trình cấp AWS credentials ngắn hạn, quyền tối thiểu từ Lambda (API) thông qua `sts:AssumeRole` đối với IAM Role (Sonic), kèm session policy chỉ cho phép `bedrock:InvokeModel` trên đúng ARN model và session tag `userId` để truy vết.<br>• *Bảo mật lưu trữ:* Tìm hiểu cơ chế ký Presigned URL thời hạn ngắn từ execution role của Lambda với quyền `s3:PutObject` giới hạn theo prefix Audio, đảm bảo trình duyệt PUT trực tiếp lên S3 Audio private mà không cần cấp IAM credentials trực tiếp. | 25/11/2026 | 25/11/2026 | [AWS STS Documentation](https://docs.aws.amazon.com/STS/latest/APIReference/), [Amazon S3 Presigned URLs](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-presigned-url.html) |
| **5** | **Chủ đề: Nghiên cứu cơ chế điều phối Serverless, Hàng đợi SQS & Lưu trữ DynamoDB**<br>• *Kiến thức:* Tìm hiểu cách Amazon API Gateway kết hợp Cognito Authorizer xác thực JWT; cách Amazon SQS và Dead-Letter Queue (DLQ) tách luồng phân tích lỗi khỏi buổi hội thoại thời gian thực.<br>• *Ràng buộc vận hành:* Phân tích yêu cầu giới hạn concurrency của Lambda (Worker) và SQS kèm cơ chế retry/backoff khi gặp throttling để tránh chiếm hết quota 20 phiên đồng thời của Nova 2.5 Sonic; tìm hiểu cơ chế conditional write, `expiresAt` và TTL trên DynamoDB để quản lý trạng thái phiên thoại. | 26/11/2026 | 26/11/2026 | [Amazon SQS Developer Guide](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/), [Amazon DynamoDB Developer Guide](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/) |
| **6** | **Chủ đề: Tổng hợp thông số kỹ thuật, giới hạn dịch vụ & Thống nhất hướng thiết kế**<br>• *Thực hiện:* Tổng hợp các ràng buộc kỹ thuật đã tìm hiểu (yêu cầu HTTPS để trình duyệt mở micro, thời hạn tối thiểu của STS credentials dài hơn phiên 5 phút nên cần kết hợp `maxSeconds` và heartbeat, tách biệt hai bucket S3 Web UI và Audio, phân tầng giá speech/text của Bedrock).<br>• *Phối hợp nhóm:* Trao đổi với thành viên còn lại trong nhóm Thiết kế và đại diện nhóm Triển khai để thống nhất khung kiến trúc 6 lớp trước khi chuyển sang giai đoạn thiết kế chi tiết ở Tuần 9. | 27/11/2026 | 27/11/2026 | [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html) |

### Kết quả đạt được tuần 8:

* Chốt đề tài workshop **AI SpeakApp**, phạm vi thực hiện và phân chia vai trò rõ ràng giữa nhóm Thiết kế và nhóm Triển khai.
* Nắm vững cơ chế hoạt động và giới hạn của các dịch vụ AWS cốt lõi phục vụ kiến trúc 6 lớp, đặc biệt là `InvokeModelWithBidirectionalStream` trên Amazon Bedrock Nova 2.5 Sonic.
* Xác định được phương án xử lý các điểm nghẽn bảo mật và vận hành: dùng Voice Broker (STS) với session policy hẹp cho phiên thoại, dùng Presigned URL ngắn hạn cho bản ghi âm, và tách luồng phân tích lỗi qua SQS + DLQ kèm giới hạn concurrency.
* Thống nhất các thông số và ràng buộc kỹ thuật đầu vào giữa nhóm Thiết kế và nhóm Triển khai cho giai đoạn thiết kế chi tiết ở Tuần 9.
