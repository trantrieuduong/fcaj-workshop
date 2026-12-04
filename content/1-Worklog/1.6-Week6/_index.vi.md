---
title: "Worklog Tuần 6"
date: 2026-11-14
weight: 6
chapter: false
pre: " <b> 1.6. </b> "
---


### Mục tiêu tuần 6:

* Hoàn thành nội dung lý thuyết về quản trị định danh, quyền truy cập và bảo mật trên AWS qua chuỗi video Module 05. 
* Triển khai thực hành các bài lab trên hệ thống web theo lộ trình: Cấp quyền qua IAM Role (Lab 48), Giới hạn quyền bằng IAM Permission Boundary, Quản lý tài nguyên bằng Tag &amp; Resource Groups (Lab 27), Kiểm soát quyền truy cập EC2 bằng Resource Tag (Lab 28), Cấu hình IAM Role &amp; Condition (Lab 44), Mã hóa dữ liệu với AWS KMS (Lab 33), Tối ưu chi phí EC2 bằng Lambda (Lab 22) và kích hoạt AWS Security Hub.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| ------ | ------ | ------ | ------ | ------ |
| **2** | **Chủ đề: Tổng quan bảo mật, định danh AWS & Lý thuyết Module 05** <br>• *Kiến thức:* Mô hình chia sẻ trách nhiệm (Shared Responsibility Model), các thành phần cốt lõi của IAM (User, Group, Role, Policy, AWS STS), dịch vụ quản lý người dùng ứng dụng Amazon Cognito, quản lý đa tài khoản với AWS Organizations, đăng nhập một lần với IAM Identity Center, quản lý khóa mã hóa AWS KMS và đánh giá tuân thủ qua AWS Security Hub.<br>• *Thực hiện:* Xem chuỗi video bài giảng trên YouTube, ghi chép nội dung kỹ thuật. | 09/11/2026 | 09/11/2026 | [Module 05-01](https://www.youtube.com/watch?v=tsobAlSg19g), [Module 05-02](https://www.youtube.com/watch?v=N_vlJGAqZxo), [Module 05-03](https://www.youtube.com/watch?v=pZ2fgEFK3Vs), [Module 05-04](https://www.youtube.com/watch?v=5oQY8Rogz9Y), [Module 05-05](https://www.youtube.com/watch?v=NW1xrMkNMjU), [Module 05-06](https://www.youtube.com/watch?v=GMihNQojhZc), [Module 05-07](https://www.youtube.com/watch?v=clj2E0rNBEs), [Module 05-08](https://www.youtube.com/watch?v=0SdpD2GPYz4) |
| **3** | **Chủ đề: Tối ưu chi phí EC2 với Lambda (Lab 22) & Quản lý tài nguyên bằng Tag (Lab 27)** <br>• *Kiến thức:* Tự động hóa lịch trình start/stop EC2 theo tag bằng AWS Lambda và EventBridge Scheduler kết nối Webhook Slack; nguyên lý gắn thẻ tài nguyên (Tagging) và gom nhóm quản lý bằng Resource Groups.<br>• *Thực hành:* Tạo VPC, Security Group, EC2 instance gắn tag auto; cấu hình Slack Webhook; triển khai 2 hàm Lambda tự động bật/tắt máy ảo theo lịch; thực hành gắn tag cho EC2 và tạo Resource Group lọc theo tag trên Console và AWS CLI. | 10/11/2026 | 10/11/2026 | [Optimizing EC2 with Lambda](https://000022.awsfcaj.com/), [Manage Resources with Tags](https://000027.awsfcaj.com/) |
| **4** | **Chủ đề: Quản lý quyền truy cập EC2 bằng Resource Tag (Lab 28) & Mã hóa dữ liệu với KMS (Lab 33)** <br>• *Kiến thức:* Kiểm soát thao tác quản trị EC2 dựa trên Resource Tag và Region qua IAM Policy; nguyên lý mã hóa lưu trữ SSE-KMS trên S3, ghi log Data Events với CloudTrail và truy vấn log qua Athena.<br>• *Thực hành:* Tạo 5 chính sách IAM kiểm soát quyền EC2 theo tag Team=Alpha và Region us-east-1/us-west-1, gán vào role và kiểm thử; tạo khóa KMS đối xứng, cấu hình S3 bucket bật mã hóa SSE-KMS, thiết lập CloudTrail ghi log và dùng Athena truy vấn log sự kiện. | 11/11/2026 | 11/11/2026 | [Managing EC2 Access with Tags](https://000028.awsfcaj.com/), [Encryption at Rest with AWS KMS](https://000033.awsfcaj.com/) |
| **5** | **Chủ đề: Kích hoạt AWS Security Hub (Lab 40) & Cấu hình IAM Role Condition (Lab 44)** <br>• *Kiến thức:* Đánh giá an ninh và chấm điểm tuân thủ bảo mật theo tiêu chuẩn CIS Benchmark, PCI DSS với Security Hub CSPM; cơ chế Assume Role kèm điều kiện IP (aws:SourceIp) và thời gian (aws:CurrentTime).<br>• *Thực hành:* Kích hoạt Security Hub CSPM cùng AWS Config, kiểm tra điểm Security Score và vô hiệu hóa tiêu chí không phù hợp; tạo nhóm người dùng và user kiểm thử, cấu hình role lab44-RoleFullAccess kèm điều kiện IP và thời gian, kiểm tra chặn switch role khi vi phạm điều kiện. | 12/11/2026 | 12/11/2026 | [Enable AWS Security Hub](https://000040.awsfcaj.com/), [IAM Role & Condition](https://000044.awsfcaj.com/) |
| **6** | **Chủ đề: Cấp quyền EC2 qua IAM Role (Lab 48) & Giới hạn quyền bằng IAM Permission Boundary** <br>• *Kiến thức:* Cơ chế cấp quyền tạm thời an toàn qua EC2 Instance Profile thay thế Access Key trong code; kiểm soát mức trần quyền hạn tối đa bằng Permission Boundary kết hợp Identity-based Policy.<br>• *Thực hành:* Viết mã Python upload file lên S3 bằng Access Key, sau đó chuyển sang gán IAM Role cho EC2 để upload không cần lưu key; tạo policy giới hạn Region Singapore, gán Permission Boundary cho user ec2-admin và kiểm tra chặn quyền khi sang Region Sydney; dọn dẹp toàn bộ tài nguyên. | 13/11/2026 | 13/11/2026 | [Granting Authorization with IAM Role](https://000048.awsfcaj.com/) |


### Kết quả đạt được tuần 6:
* Nắm vững các kiến thức nền tảng về bảo mật AWS: mô hình Shared Responsibility, các thành phần IAM (User, Group, Policy, Role), AWS STS, Cognito, Organizations, IAM Identity Center, KMS và Security Hub.
* Thực hành cấp quyền an toàn cho ứng dụng: thay Access Key/Secret Key lưu cứng trong mã nguồn bằng IAM Role gắn vào EC2 Instance Profile để upload lên S3.
* Xây dựng cơ chế phân quyền chi tiết: dùng Permissions Boundary giới hạn khu vực hoạt động (Singapore), Switch Role với điều kiện IP nguồn và thời gian, cùng 5 chính sách IAM kiểm soát EC2 theo tag Team=Alpha.
* Áp dụng tag và Tag-based Resource Group để phân loại, gom nhóm và quản lý tài nguyên theo môi trường (Test, UAT); thao tác tag, truy vấn qua AWS CLI.
* Triển khai mã hóa dữ liệu với khóa KMS tự quản lý (SSE-KMS) cho S3, kiểm chứng tài khoản thiếu quyền kms:Decrypt bị chặn truy cập.
* Giám sát và kiểm toán: bật CloudTrail Data Events, truy vấn lịch sử API bằng Athena; dùng Security Hub CSPM và AWS Config để theo dõi Security Score theo CIS và PCI DSS.
* Tự động hóa vận hành: viết 2 hàm Lambda (Python) tắt/bật EC2 theo tag, đặt lịch bằng EventBridge Scheduler và gửi thông báo qua Slack Webhook.
* Thói quen dọn dẹp tài nguyên thử nghiệm sau khi hoàn thành để tránh phát sinh chi phí.