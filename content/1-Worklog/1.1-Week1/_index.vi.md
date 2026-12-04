---
title: "Worklog Tuần 1"
date: 2026-10-10
weight: 1
chapter: false
pre: " <b> 1.1. </b> "
---

### Mục tiêu tuần 1:

* Tìm hiểu các khái niệm nền tảng về Điện toán đám mây, triết lý vận hành và hạ tầng toàn cầu của AWS.
* Thực hành khởi tạo tài khoản thực tế, thiết lập bảo mật định danh nhiều lớp với AWS IAM & MFA, tìm hiểu các phương pháp tối ưu hóa chi phí cùng dịch vụ AWS Budgets, quy trình làm việc với AWS Support và cách tự đánh giá kiến trúc bằng AWS Well-Architected Framework.


### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Chủ đề: Tổng quan Điện toán đám mây, Sự khác biệt của AWS & Khởi tạo tài khoản thực hành**<br>• **Kiến thức:**<br>- Định nghĩa Điện toán đám mây theo AWS: phân phối tài nguyên CNTT theo nhu cầu qua Internet với mô hình thanh toán theo mức sử dụng (pay-as-you-go).<br>- Lợi ích cốt lõi: tối ưu chi phí, gia tăng tốc độ triển khai, tự do co giãn tài nguyên và mở rộng quy mô ứng dụng lên toàn cầu.<br>- Phương pháp tiếp cận: học qua tài khoản thực tế với gói AWS Free Tier.<br>• **Thực hành:**<br>- Đăng ký tài khoản AWS cá nhân (*personal account*), làm 5 nhiệm vụ **Explore AWS.** | 05/10/2026 | 05/10/2026 | [Module 01-01](https://www.youtube.com/watch?v=HxYZAK1coOI), [Module 01-02](https://www.youtube.com/watch?v=IK59Zdd1poE), [Module 01-03](https://www.youtube.com/watch?v=HSzrWGqo3ME), [Module 01-Lab01-01](https://www.youtube.com/watch?v=waR5S_lljrk), [AWS Free Tier 2025](https://000001.awsstudygroup.com/) |
| **3** | **Chủ đề: Hạ tầng toàn cầu của AWS, Công cụ quản lý & Bảo mật tài khoản Root với MFA**<br>• **Kiến thức:**<br>- Cấu trúc hạ tầng toàn cầu AWS: Trung tâm dữ liệu, Availability Zone (AZ) thiết kế cô lập lỗi (*fault isolation*), Region gồm tối thiểu 3 AZ kết nối qua mạng backbone riêng.<br>- Các tiêu chí lựa chọn Region: vị trí địa lý người dùng (độ trễ), tính sẵn sàng của dịch vụ mới và sự chênh lệch chi phí giữa các vùng.<br>- Mạng lưới điểm biên (*Edge Locations*): triển khai Amazon CloudFront (CDN), AWS WAF (tường lửa Web Layer 7) và Amazon Route 53 (DNS).<br>- Bộ công cụ tương tác: AWS Management Console, giao diện dòng lệnh AWS CLI (sử dụng Access Key / Secret Access Key) và bộ phát triển phần mềm AWS SDK.<br>• **Thực hành:**<br>- Đăng nhập AWS Management Console bằng tài khoản Root.<br>- Kích hoạt Virtual MFA Device cho tài khoản Root qua ứng dụng xác thực (Authenticator).<br>- Nắm quy trình liên hệ AWS Support giải quyết sự cố tài khoản bị treo hoặc lỗi kích hoạt (Account & Billing Activation). | 06/10/2026 | 06/10/2026 | [Module 01-04](https://www.youtube.com/watch?v=pjr5a-HYAjI), [Module 01-05](https://www.youtube.com/watch?v=2PQYqH_HkXw), [Module 01-Lab01-02](https://www.youtube.com/watch?v=1dG5xutGbr4), [Module 01-Lab01-04](https://www.youtube.com/watch?v=69iKhwI7k2Y) |
| **4** | **Chủ đề: Quản lý định danh, Phân quyền truy cập với AWS IAM & Quản lý Access Keys**<br>• **Kiến thức:**<br>- Phân biệt tài khoản toàn quyền Root User và IAM User đại diện có quyền hạn giới hạn.<br>- Mô hình quản trị truy cập AWS IAM: IAM Users, IAM Groups, IAM Roles và IAM Policies (gắn quyền hạn, áp dụng nguyên tắc đặc quyền tối thiểu).<br>- Cơ chế xác thực thông tin đăng nhập và quản lý bảo mật thông tin xác thực.<br>• **Thực hành:**<br>- Tạo IAM User Group tên `admin-group` và đính kèm chính sách `AdministratorAccess`.<br>- Khởi tạo IAM User tên `admin-user`, kích hoạt quyền truy cập Console, thêm vào `admin-group`.<br>- Tải về tệp thông tin đăng nhập (.csv), kiểm tra đăng nhập bằng IAM User qua đường dẫn Console Sign-in link riêng biệt với Account ID gồm 12 chữ số.<br>- Khởi tạo Access Key phục vụ AWS CLI, tải file chứa thông tin bảo mật; thực hành vô hiệu hóa (*deactivate*) và xóa an toàn Access Key trên giao diện điều khiển. | 07/10/2026 | 07/10/2026 | [Module 01-05](https://www.youtube.com/watch?v=2PQYqH_HkXw), [Module 01-Lab01-03](https://www.youtube.com/watch?v=b9pK1oG534Q) |
| **5** | **Chủ đề: Chiến lược tối ưu chi phí & Quản trị ngân sách kèm cảnh báo tự động với AWS Budgets**<br>• **Kiến thức:**<br>- Các nguyên tắc tối ưu hóa chi phí trên AWS: chọn cấu hình phù hợp nhu cầu, cơ chế bật/tắt tự động tài nguyên ngoài giờ làm việc, tận dụng kiến trúc Serverless.<br>- Các mô hình thanh toán tài nguyên tính toán: On-Demand (mặc định), Reserved Instances (RI) và Savings Plans (cam kết dài hạn), Spot Instances (tận dụng tài nguyên nhàn rỗi).<br>- Phân loại chi phí theo dự án/phòng ban với Cost Allocation Tags và ước tính ngân sách bằng công cụ AWS Pricing Calculator.<br>- 4 loại ngân sách trong AWS Budgets: Cost Budget, Usage Budget, RI Budget và Savings Plans Budget.<br>• **Thực hành:**<br>- Tạo Cost Budget theo mẫu định sẵn (*template*), thiết lập ngưỡng cảnh báo và dự báo (*forecast*) gửi về email cá nhân.<br>- Tạo Cost Budget tùy chỉnh (*Custom Cost Budget*) theo chu kỳ quý/tháng kèm các hành động xử lý.<br>- Tạo Usage Budget giới hạn thời gian vận hành.<br>- Thực hiện dọn dẹp (*Clean Up*) các ngân sách đã tạo để tránh phát sinh chi phí hoặc rác tài nguyên. | 08/10/2026 | 08/10/2026 | [Module 01-06](https://www.youtube.com/watch?v=IY61YlmXQe8), [Module 01-Lab07-01](https://www.youtube.com/watch?v=_a09nLVw6Sg), [Module 01-Lab07-02](https://www.youtube.com/watch?v=sd_KCcZOou0), [Module 01-Lab07-03](https://www.youtube.com/watch?v=kkcdRBRnxl4), [Module 01-Lab07-04](https://www.youtube.com/watch?v=aPQynt3CfYc), [Module 01-Lab07-05](https://www.youtube.com/watch?v=NoF8eEIEA6M), [Module 01-Lab07-06](https://www.youtube.com/watch?v=KeZi7eOLpOA) |
| **6** | **Chủ đề: Cơ chế làm việc với AWS Support & Đánh giá chuẩn kiến trúc với AWS Well-Architected Framework**<br>• **Kiến thức:**<br>- 4 gói dịch vụ AWS Support: Basic (miễn phí), Developer, Business, Enterprise.<br>- 3 nhóm yêu cầu hỗ trợ: Tài khoản & Thanh toán (*Account and Billing*), Nâng hạn mức dịch vụ (*Service Limit Increase*) và Hỗ trợ kỹ thuật (*Technical Support*).<br>- Các mức độ nghiêm trọng (*Severity levels*) và thời gian phản hồi: hướng dẫn thông thường (<24h), ảnh hưởng hệ thống (<12h), hệ thống production ngừng hoạt động (<1h), hệ thống quan trọng doanh nghiệp ngừng hoạt động (<15 phút).<br>- Nghiên cứu bổ sung AWS Well-Architected Framework: bộ tự đánh giá (*self-assessment*) gồm hơn 100 câu hỏi nhằm đo lường và cải thiện kiến trúc theo các trụ cột (Bảo mật, Tối ưu chi phí, Vận hành xuất sắc, Độ tin cậy, Hiệu năng).<br>• **Thực hành:**<br>- Truy cập AWS Support Center, thực hành quy trình mở một Support Case xử lý yêu cầu về tài khoản/thanh toán hoặc xin tăng quota dịch vụ.<br>- Đọc hiểu báo cáo đề xuất từ công cụ tự đánh giá kiến trúc để định hướng xây dựng các dự án cá nhân (*side projects*) chuẩn hóa. | 09/10/2026 | 09/10/2026 | [Module 01-06](https://www.youtube.com/watch?v=IY61YlmXQe8), [Module 01-07](https://www.youtube.com/watch?v=Hku7exDBURo), [Module 01-Lab09-01](https://www.youtube.com/watch?v=4FDcK0_kbfY), [Module 01-Lab09-02](https://www.youtube.com/watch?v=BAEh-_RzmNg), [Module 01-Lab09-03](https://www.youtube.com/watch?v=haafDPugAnE), [Module 01-Lab09-04](https://www.youtube.com/watch?v=ThJBaQ3DEBs) |


### Kết quả đạt được tuần 1:

#### **Thứ Hai (05/10/2026):**
- **Tìm hiểu bản chất** của điện toán đám mây là mô hình phân phối tài nguyên CNTT qua Internet với chính sách thanh toán linh hoạt theo mức sử dụng.
- **Đăng ký và kích hoạt thành công** tài khoản AWS cá nhân trên môi trường thực tế, vượt qua các bước xác minh thẻ ngân hàng quốc tế và biết được phạm vi sử dụng của gói AWS Free Tier.

#### **Thứ Ba (06/10/2026):**
- **Tìm hiểu cấu trúc phân lớp** của hạ tầng toàn cầu AWS từ Trung tâm dữ liệu vật lý đến Availability Zone (thiết kế cô lập lỗi) và Region (tối thiểu 3 AZ kết nối bằng đường truyền riêng biệt).
- **Kích hoạt và bảo mật** tài khoản Root thông qua việc kích hoạt Virtual MFA; biết các kênh hỗ trợ tài khoản khi gặp sự cố xác minh thông tin.

#### **Thứ Tư (07/10/2026):**
- **Tìm hiểu nguyên lý quản trị định danh** và phân quyền truy cập của dịch vụ AWS IAM theo nguyên tắc đặc quyền tối thiểu (*Least Privilege*).
- **Khởi tạo thành công** IAM Group (`admin-group`) và tài khoản quản trị viên phụ trợ (`admin-user`), hạn chế tối đa việc đăng nhập bằng tài khoản Root.
- **Thực hành quy trình quản lý thông tin xác thực**: tạo, tải về, kích hoạt và thu hồi/xóa Access Key / Secret Access Key phục vụ tương tác an toàn qua AWS CLI.

#### **Thứ Năm (08/10/2026):**
- **Tìm hiểu các phương thức tối ưu hóa chi phí** thực tế: lựa chọn cấu hình vừa đủ tải (*right-sizing*), tắt bật tài nguyên tự động, áp dụng dịch vụ Serverless và kết hợp linh hoạt giữa các mô hình thanh toán On-Demand, Spot, Savings Plans, Reserved Instances.
- **Thiết lập thành công hệ thống giám sát chi phí tự động** với AWS Budgets bằng template và custom.
- **Thực hành quy trình** dọn dẹp ngân sách (*Clean Up*) sau khi hoàn thành bài thực hành.

#### **Thứ Sáu (09/10/2026):**
- **Phân biệt rõ ràng phạm vi, chi phí và thời gian đáp ứng** của 4 gói hỗ trợ: Basic, Developer, Business và Enterprise; hiểu cách ứng dụng AWS Trusted Advisor và Support API để nâng cao hiệu quả vận hành.
- **Thực hành thành công** các thao tác trên AWS Support Center: phân loại đúng nhóm yêu cầu (Account, Quota, Technical), lựa chọn mức độ nghiêm trọng (*Severity*) và tạo ticket hỗ trợ chuẩn xác.
- **Nghiên cứu phương pháp tự đánh giá kiến trúc** hệ thống đám mây thông qua bộ hơn 100 câu hỏi của AWS Well-Architected Framework để áp dụng cho các dự án cá nhân (*side projects*) theo chuẩn thực tế của AWS.
