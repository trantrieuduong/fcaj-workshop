---
title: "Blog 3"
date: 2026-12-14
weight: 3
chapter: false
pre: " <b> 3.3. </b> "
---

# KHÔNG CHỈ DỪNG LẠI Ở RETRY: XÂY DỰNG SELF-HEALING DATA RECONCILIATION PIPELINE CHO HỆ THỐNG AWS SERVERLESS

**Tác giả:** [Nguyễn Tấn Thành](https://www.facebook.com/tan.thanh.302451/)

File audio rõ ràng đã upload thành công lên Amazon S3, nhưng tại sao ứng dụng vẫn kẹt mãi ở trạng thái "đang xử lý"?

Đây là một tình huống có thể xảy ra trong các hệ thống Serverless sử dụng nhiều dịch vụ AWS. Một thao tác có thể thành công ở dịch vụ này nhưng thất bại ở dịch vụ khác, khiến trạng thái dữ liệu giữa các thành phần không còn đồng nhất.

Ví dụ, ứng dụng cho phép người dùng tải file audio lên Amazon S3, trong khi thông tin session và trạng thái xử lý được lưu trong Amazon DynamoDB. Sau khi file được upload thành công, một AWS Lambda function chịu trách nhiệm cập nhật trạng thái session trong DynamoDB lại gặp lỗi.

Hệ thống có thể retry thông qua Amazon SQS, nhưng nếu các lần thử đều thất bại, message cuối cùng sẽ được chuyển vào Dead-Letter Queue (DLQ). Khi đó, file vẫn tồn tại trên S3 nhưng metadata trong DynamoDB chưa được cập nhật.

Retry có thể giúp xử lý lỗi tạm thời, nhưng liệu nó có đủ để đảm bảo dữ liệu giữa nhiều dịch vụ luôn nhất quán?

Kiến trúc Self-Healing Data Reconciliation Pipeline nhằm phát hiện, phân loại và khôi phục các trạng thái dữ liệu không nhất quán trong ứng dụng Serverless trên AWS.

### VÌ SAO RETRY CHƯA ĐỦ?

Trong kiến trúc Event-Driven, các dịch vụ thường giao tiếp thông qua event hoặc message thay vì thực hiện toàn bộ thao tác trong một transaction duy nhất. Mặc dù nó mang lại khả năng mở rộng và giảm sự phụ thuộc giữa các thành phần, nhưng cũng tạo ra một số tình huống cần lưu ý.

**Kịch bản lỗi:**

1. Người dùng upload file audio lên Amazon S3 thành công.
2. S3 phát sinh event thông báo có object mới.
3. Lambda nhận event và thực hiện cập nhật metadata trong DynamoDB.
4. Lambda gặp lỗi khi cập nhật DynamoDB.
5. SQS thực hiện retry message theo cấu hình.
6. Sau khi vượt quá số lần nhận được phép, message được chuyển vào DLQ.

**Kết quả:**

* **Amazon S3:** File audio vẫn tồn tại.
* **Amazon DynamoDB:** Session vẫn mang trạng thái `UPLOADING`.
* **Ứng dụng:** Hiển thị trạng thái không phản ánh đúng tình trạng thực tế.

Vấn đề nằm ở chỗ Retry chủ yếu giải quyết việc thực thi lại một thao tác thất bại. Nó không tự động kiểm tra và sửa chữa những dữ liệu đã bị sai lệch giữa các dịch vụ. Vì vậy, hệ thống cần thêm một cơ chế Data Reconciliation.

### KIẾN TRÚC GIẢI PHÁP

![Kiến trúc Self-Healing Data Reconciliation Pipeline](/images/3-BlogsPosted/post3.jpg)

* **Amazon S3:** Lưu trữ file audio.
* **Amazon DynamoDB:** Lưu metadata và trạng thái session.
* **Amazon EventBridge:** Tiếp nhận và định tuyến sự kiện.
* **Amazon SQS + DLQ:** Buffer message, retry và cô lập message thất bại.
* **AWS Lambda:** Xử lý event, phát hiện sai lệch và khôi phục dữ liệu.
* **EventBridge Scheduler:** Kích hoạt reconciliation định kỳ.
* **Amazon CloudWatch:** Theo dõi log, metrics và cảnh báo.
* **S3 Inventory:** Cung cấp danh sách object phục vụ audit.
* **AWS Glue:** Xử lý và chuẩn hóa dữ liệu đối soát.
* **Amazon Athena:** Truy vấn dữ liệu phục vụ phân tích.

Quy trình reconciliation được chia thành bốn bước:

#### 1. DETECTION - PHÁT HIỆN DỮ LIỆU SAI LỆCH

Một Lambda function được kích hoạt định kỳ thông qua EventBridge Scheduler.

Function thực hiện:

* Truy vấn DynamoDB để tìm những session có trạng thái `UPLOADING` trong thời gian dài hơn ngưỡng quy định.
* Sử dụng DynamoDB GSI để tìm các bản ghi ứng viên.
* Đọc lại dữ liệu từ bảng chính để xác minh trạng thái hiện tại.
* Sử dụng Amazon S3 `HeadObject` để kiểm tra sự tồn tại của object tương ứng.

Lưu ý: GSI của DynamoDB hỗ trợ eventual consistency, do đó kết quả truy vấn chỉ nên dùng để xác định các bản ghi cần kiểm tra. Trước khi khôi phục, cần xác minh lại dữ liệu từ bảng chính.

#### 2. CLASSIFICATION - PHÂN LOẠI SAI LỆCH

Sau khi kiểm tra, hệ thống có thể phân loại các tình huống:

* S3 có object tồn tại, nhưng DynamoDB session vẫn ở trạng thái `UPLOADING`.
* S3 không tồn tại object, nhưng DynamoDB metadata vẫn ghi nhận object.
* S3 có object tồn tại, nhưng DynamoDB không tìm thấy metadata tương ứng.

Việc phân loại giúp hệ thống lựa chọn phương án xử lý phù hợp thay vì áp dụng một hành động khôi phục cho tất cả trường hợp.

#### 3. RECOVERY - KHÔI PHỤC DỮ LIỆU

Các bản ghi được xác định có sai lệch sẽ được gửi vào Recovery Queue.

Recovery Worker (Lambda) tiếp nhận message và thực hiện:

* Đọc lại trạng thái hiện tại của session.
* Kiểm tra sự tồn tại của object trên S3.
* Xác định hành động khôi phục phù hợp.
* Cập nhật DynamoDB bằng Conditional Write.

Khi object vẫn tồn tại nhưng metadata chưa được cập nhật, worker có thể chuyển trạng thái session sang trạng thái phù hợp với quy trình xử lý tiếp theo. Việc sử dụng `ConditionExpression` giúp hạn chế ghi đè dữ liệu nếu trạng thái đã thay đổi sau khi reconciliation phát hiện sai lệch.

#### 4. CHỐNG XỬ LÝ TRÙNG LẶP & XỬ LÝ NGOẠI LỆ

Một vấn đề quan trọng trong hệ thống phân tán là cùng một message có thể được xử lý nhiều lần. Vì vậy, Recovery Worker cần đảm bảo tính Idempotency:

* Xác minh trạng thái trước khi thực hiện cập nhật.
* Chỉ thực hiện hành động khi điều kiện phù hợp.
* Tránh tạo ra tác động phụ khi nhận lại cùng một message.
* Đưa các trường hợp không thể tự động xử lý vào DLQ hoặc quy trình kiểm tra thủ công.

Ngoài ra, cần thiết lập Grace Period để tránh reconciliation quá sớm khi luồng xử lý ban đầu vẫn đang diễn ra.

Ngoài việc phát hiện sai lệch theo lịch, hệ thống có thể mở rộng khả năng audit dữ liệu theo lô. Các thành phần đề xuất:

* **Amazon S3 Inventory:** Tạo báo cáo định kỳ về các object trong S3.
* **Amazon DynamoDB Export to S3:** Xuất dữ liệu DynamoDB sang S3 để phục vụ phân tích. Tính năng này yêu cầu DynamoDB Point-in-Time Recovery (PITR).
* **AWS Glue:** Catalog và xử lý dữ liệu từ các nguồn export.
* **Amazon Athena:** Truy vấn dữ liệu để tìm kiếm các bản ghi không nhất quán.

Luồng xử lý:

`S3 Inventory + DynamoDB Export -> S3 -> AWS Glue -> Amazon Athena`

Ví dụ, có thể thực hiện các truy vấn nhằm tìm:

* Object tồn tại trên S3 nhưng không có metadata tương ứng.
* Metadata ghi nhận object nhưng không tìm thấy object trên S3.
* Những session có trạng thái không thay đổi trong thời gian dài.

Điểm cần phân biệt: S3 Inventory phục vụ audit định kỳ, không phải cơ chế phát hiện realtime. Vì vậy, nó bổ sung cho reconciliation workflow chứ không thay thế Event-Driven Processing.

### KẾT LUẬN

Qua việc thiết kế kiến trúc này, có thể rút ra ba điểm quan trọng:

1. Retry giúp thực hiện lại thao tác thất bại, nhưng không đảm bảo dữ liệu giữa nhiều dịch vụ luôn nhất quán.
2. Trong hệ thống Event-Driven, duplicate events và duplicate messages là những tình huống cần được tính đến. Các thao tác xử lý cần được thiết kế để có thể thực hiện lặp lại an toàn.
3. Event-driven processing giúp phản ứng nhanh với sự kiện, trong khi reconciliation giúp kiểm tra và phát hiện những sai lệch mà luồng xử lý thông thường có thể bỏ sót.

### TÀI LIỆU THAM KHẢO

* [Amazon S3 Event Notifications](https://docs.aws.amazon.com/AmazonS3/latest/userguide/EventNotifications.html)
* [Using Lambda with Amazon SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html)
* [DynamoDB Condition Expressions](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Expressions.ConditionExpressions.html)
* [Amazon EventBridge Scheduler](https://docs.aws.amazon.com/scheduler/latest/UserGuide/what-is-scheduler.html)
* [Amazon S3 Inventory](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-inventory.html)
* [Exporting DynamoDB table data to S3](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/S3DataExport.HowItWorks.html)
* [Bài viết gốc trên AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2371631426935149)
