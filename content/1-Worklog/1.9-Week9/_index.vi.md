---
title: "Worklog Tuần 9"
date: 2026-12-05
weight: 9
chapter: false
pre: " <b> 1.9. </b> "
---

### Mục tiêu tuần 9:

* Phối hợp trong nhóm Thiết kế hoàn thiện luồng xử lý dữ liệu 13 bước, cấu trúc lưu trữ DynamoDB/S3 và các yêu cầu bảo mật nhiều lớp để bàn giao cho nhóm Triển khai.
* Xây dựng bảng giả định lưu lượng cho quy mô 100 người dùng hoạt động mỗi tháng (MAU) và thực hiện ước tính chi phí triển khai trên công cụ AWS Pricing Calculator.
* Thiết kế bộ kịch bản kiểm thử trải nghiệm người dùng trên giao diện web chuẩn bị cho tuần nghiệm thu và hỗ trợ giải đáp vướng mắc cho nhóm Triển khai.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Chủ đề: Chốt luồng xử lý 13 bước & Thiết kế cấu trúc lưu trữ (DynamoDB, S3)**<br>• *Thiết kế luồng:* Phối hợp với thành viên còn lại trong nhóm Thiết kế rà soát quy trình request End-to-End 13 bước qua 6 lớp (CloudFront/WAF -> Cognito/API Gateway -> Lambda Voice Broker -> STS -> Nova 2.5 Sonic -> SQS/Worker -> DynamoDB/S3).<br>• *Lưu trữ dữ liệu:* Thống nhất cấu trúc 4 bảng DynamoDB (`Topics`, `Transcripts`, `Mistakes`, `VoiceSessions` gồm `sessionId`, `status`, `startedAt`, `expiresAt`, `secondsUsed`, bộ đếm ngày, bộ đếm toàn hệ thống và cờ `voice_enabled`) cùng hai bucket S3 tách biệt (`Web UI` và `Audio` private). | 30/11/2026 | 30/11/2026 | [Amazon DynamoDB Best Practices](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/best-practices.html) |
| **3** | **Chủ đề: Thiết kế cơ chế bảo mật nhiều lớp & Bàn giao thông số cho nhóm Triển khai**<br>• *Bảo mật:* Chi tiết hóa cấu hình bảo mật gồm CloudFront HTTPS + OAC, hai Web ACL của AWS WAF (tại `us-east-1` cho CloudFront và `ap-northeast-1` cho API Gateway kèm rate-based rule), Cognito JWT Authorizer, execution role riêng theo Least Privilege cho Lambda (API) và Lambda (Worker), và kiểm soát `expiresAt` không phụ thuộc thời điểm xóa TTL.<br>• *Bàn giao:* Chốt các tham số kỹ thuật và gửi bản thiết kế sang nhóm Triển khai để tiến hành dựng hạ tầng trên AWS. | 01/12/2026 | 01/12/2026 | [AWS Security Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/welcome.html) |
| **4** | **Chủ đề: Xây dựng bảng Giả định lưu lượng (Traffic Assumptions) cho quy mô 100 MAU**<br>• *Tính toán tải:* Thiết lập bộ giả định lưu lượng thực tế cho 100 MAU: tần suất 8 buổi/người dùng/tháng (800 phiên/tháng), thời lượng trung bình 5 phút/phiên (4.000 phút = 240.000 giây), ~15 API request/phiên (gồm 10 heartbeat mỗi 30 giây, tổng ~12.000 request/tháng).<br>• *Kích thước & Token:* Ước tính dung lượng transcript + JSON lỗi (~5 KB/phiên), audio (~1 MB/phút -> ~4 GB/tháng), Web UI tĩnh (~5 MB), ~25 token âm thanh/giây (~3M input + ~3M output speech tokens/tháng) và ~1,2M input + ~0,8M output text tokens/tháng. | 02/12/2026 | 02/12/2026 | [Tài liệu Giả định lưu lượng](../../2-Proposal/) |
| **5** | **Chủ đề: Ước tính chi phí triển khai trên AWS Pricing Calculator & Quy đổi token Bedrock**<br>• *Phương pháp quy đổi:* Do AWS Pricing Calculator chưa có sẵn danh mục Nova 2.5 Sonic, tôi sử dụng model Nova Lite làm đơn vị quy đổi (0,072 USD/1M input và 0,288 USD/1M output) cho cả tầng Speech (3,7411 / 14,9643 USD/1M token -> 155,88M token quy đổi -> 56,12 USD/tháng) và tầng Text (0,396 / 3,311 USD/1M token -> 6,60M / 9,19M token quy đổi -> 3,12 USD/tháng).<br>• *Tổng hợp chi phí:* Nhập đủ 13 hạng mục dịch vụ tại Tokyo (`ap-northeast-1`) và WAF CloudFront tại US East (`us-east-1`), ra tổng chi phí **76,50 USD/tháng** (918,00 USD/12 tháng), trong đó Bedrock chiếm 77,4% và WAF chiếm 20,9%; trao đổi nhóm Triển khai về cấu hình WAF và dọn dẹp tài nguyên để tránh đội phí. | 03/12/2026 | 03/12/2026 | [AWS Pricing Calculator Estimate](https://calculator.aws/#/estimate?id=77dce1f3537fc0b300520069348b2ce48b5f00ff) |
| **6** | **Chủ đề: Soạn kịch bản kiểm thử giao diện người dùng & Hỗ trợ nhóm Triển khai**<br>• *Kịch bản kiểm thử:* Soạn danh sách kịch bản kiểm thử từ góc độ người dùng thật trên giao diện web: đăng ký/đăng nhập Cognito, tải danh sách chủ đề, cấp quyền micro qua HTTPS, hội thoại giọng nói hai chiều khi nói đúng và khi cố ý nói sai, kiểm tra giới hạn `maxSeconds`, thông báo lỗi khi mở trùng phiên, lưu bản ghi âm và xem lại danh sách lỗi sai.<br>• *Phối hợp nhóm:* Trao đổi, giải đáp vướng mắc cho nhóm Triển khai về luồng `VoiceSessions`, cách tính thời gian `secondsUsed` qua heartbeat và xử lý cảnh báo ngân sách. | 04/12/2026 | 04/12/2026 | [Tài liệu tổng quan Workshop](../../2-Proposal/) |

### Kết quả đạt được tuần 9:

* Phối hợp cùng nhóm Thiết kế chốt xong kiến trúc luồng dữ liệu 13 bước, cấu trúc bảng DynamoDB/S3 và bộ biện pháp bảo mật nhiều lớp để bàn giao cho nhóm Triển khai.
* Xây dựng hoàn chỉnh bảng giả định lưu lượng cho quy mô 100 MAU làm cơ sở tính toán tài nguyên và ngân sách.
* Hoàn thành bảng ước tính chi phí trên AWS Pricing Calculator với tổng chi phí **76,50 USD/tháng**, đồng thời xây dựng công thức quy đổi token minh bạch cho hai tầng Speech và Text của Nova 2.5 Sonic.
* Hoàn tất bộ kịch bản kiểm thử trải nghiệm người dùng trên giao diện web, sẵn sàng kiểm thử thực tế cùng nhóm Triển khai ở Tuần 10.
