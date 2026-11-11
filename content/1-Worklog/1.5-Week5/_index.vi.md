---
title: "Worklog Tuần 5"
date: 2026-11-07
weight: 5
chapter: false
pre: " <b> 1.5. </b> "
---

### Mục tiêu tuần 5:

* Hoàn thành các nội dung lý thuyết về dịch vụ lưu trữ trên AWS qua video lý thuyết Module 04.
* Triển khai thực hành các bài lab trên hệ thống web theo lộ trình: Lab 14, Lab 24, Lab 25.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| :--- | :--- | :---: | :---: | :--- |
| **2** | **Chủ đề: Tổng quan dịch vụ lưu trữ AWS & Lý thuyết Module 04**<br>• *Kiến thức:* Đặc tính lưu trữ đối tượng Amazon S3, cơ chế phân lớp lưu trữ (Storage Classes), vòng đời dữ liệu (Lifecycle), tính năng S3 Versioning, hosting Static Website và cấu hình CORS. Tổng quan thiết bị ngoại tuyến Snow Family, các dạng cổng kết nối của AWS Storage Gateway, khái niệm Disaster Recovery (RTO/RPO) và dịch vụ quản lý sao lưu tập trung AWS Backup.<br>• *Thực hiện:* Xem chuỗi video bài giảng, ghi chép thông số kỹ thuật và chuẩn bị môi trường tài khoản. | 02/11/2026 | 02/11/2026 | [Module 04-01](https://www.youtube.com/watch?v=hsCfP0IxoaM), [Module 04-02](https://www.youtube.com/watch?v=_yunukwcAwc), [Module 04-03](https://www.youtube.com/watch?v=mPBjB6Ltl_Q), [Module 04-04](https://www.youtube.com/watch?v=YXn8Q_Hpsu4) |
| **3** | **Chủ đề: Di chuyển máy ảo với AWS VM Import/Export (Lab 14)**<br>• *Kiến thức:* Nguyên lý chuyển đổi đĩa ảo cục bộ (.vmdk/.vhd) thành AMI trên AWS và ngược lại qua giao diện dòng lệnh AWS CLI. Cấu hình IAM role `vmimport` và quyền truy cập S3 Bucket.<br>• *Thực hành:* Tạo máy ảo Ubuntu trên VMware Workstation, xuất file vmdk, upload lên S3 bucket, cấu hình IAM role và policy qua CLI, chạy lệnh `import-image` tạo AMI, khởi chạy EC2 từ AMI để kiểm tra, thử nghiệm tác vụ export ngược về S3 và xóa tài nguyên. | 03/11/2026 | 03/11/2026 | [VM Import/Export](https://000014.awsfcaj.com/) |
| **4** | **Chủ đề: Lưu trữ đám mây lai với AWS Storage Gateway (Lab 24)**<br>• *Kiến thức:* Kiến trúc File Gateway, cơ chế ánh xạ giữa thư mục chia sẻ mạng (SMB/NFS) với đối tượng S3, vai trò của bộ nhớ đệm (Cache Storage) cục bộ.<br>• *Thực hành:* Tạo S3 bucket, triển khai EC2 instance từ AMI Storage Gateway kèm ổ đĩa phụ 150GB làm bộ nhớ đệm cache, kích hoạt File Gateway, tạo SMB File Share kết nối tới S3, thực hiện mount ổ đĩa logic trên Windows qua lệnh `net use`, kiểm tra tính năng đồng bộ tệp tin hai chiều và dọn dẹp môi trường. | 04/11/2026 | 04/11/2026 | [Deploy File Storage Gateway](https://000024.awsfcaj.com/) |
| **5** | **Chủ đề: Triển khai Amazon FSx for Windows File Server & Đo kiểm hiệu năng (Lab 25 - Phần 1)**<br>• *Kiến thức:* Kiến trúc FSx for Windows File Server, mô hình triển khai Multi-AZ trên các loại ổ đĩa SSD và HDD, tích hợp Microsoft Active Directory quản lý tập trung.<br>• *Thực hành:* Triển khai hạ tầng qua CloudFormation, khởi tạo hệ thống tệp FSx Multi-AZ SSD và HDD, kết nối RDP vào máy chủ Windows quản trị file share qua `fsmgmt.msc`, phân quyền thư mục chia sẻ, chạy kịch bản đo kiểm hiệu năng đọc/ghi thực tế bằng công cụ DiskSpd và fio trên PowerShell. | 05/11/2026 | 05/11/2026 | [Amazon FSx for Windows File Server](https://000025.awsfcaj.com/) |
| **6** | **Chủ đề: Quản trị tính năng nâng cao & Tối ưu hóa Amazon FSx (Lab 25 - Phần 2)**<br>• *Kiến thức:* Cơ chế chống trùng lặp dữ liệu (Data Deduplication), cơ chế sao lưu bản sao  (Shadow Copies), hạn ngạch người dùng (User Storage Quotas) và thư mục chia sẻ tính sẵn sàng liên tục (Continuously Available Share) cho Microsoft SQL Server.<br>• *Thực hành:* Kết nối phiên PowerShell từ xa tới FSx để bật và lập lịch Data Deduplication, kích hoạt Shadow Copies, thiết lập hạn mức lưu trữ người dùng, cấu hình CA Share, chạy thử nghiệm mở rộng dung lượng ổ đĩa cùng băng thông Throughput và dọn dẹp toàn bộ hạ tầng. | 06/11/2026 | 06/11/2026 | [Amazon FSx for Windows File Server](https://000025.awsfcaj.com/) |


### Kết quả đạt được tuần 5:
#### Thứ Hai (02/11/2026)
* Xem xong chuỗi 4 video bài giảng trên kênh YouTube của AWS Study Group về các dịch vụ lưu trữ trọng tâm của Module 04.
* Tổng hợp các đặc tính cốt lõi của Amazon S3 về mô hình lưu trữ đối tượng, không giới hạn dung lượng lưu trữ tổng, dung lượng tối đa 5TB cho mỗi object và các phân lớp lưu trữ khác nhau.
* Ghi nhận các cơ chế phân quyền truy cập S3 qua ACL, Bucket Policy cũng như cách vận hành của tính năng Versioning và cấu hình CORS cho website tĩnh.
* Tìm hiểu các dòng thiết bị phần cứng thuộc Snow Family chuyên phục vụ việc di chuyển dữ liệu ngoại tuyến quy mô lớn.
* Phân biệt được trường hợp sử dụng của ba loại cổng lưu trữ trong AWS Storage Gateway gồm File Gateway, Volume Gateway và Tape Gateway.
* Ghi chép các khái niệm về Disaster Recovery với hai chỉ số then chốt RTO, RPO và chức năng quản lý sao lưu tập trung của AWS Backup.

#### Thứ Ba (03/11/2026)
* Cài đặt một máy ảo Ubuntu Desktop trên phần mềm VMware Workstation tại máy cá nhân và xuất thành công file đĩa ảo định dạng `.vmdk`.
* Tạo S3 bucket trên AWS và tải tệp tin đĩa ảo `Ubuntu-disk1.vmdk` lên bucket để chuẩn bị dữ liệu đầu vào.
* Sử dụng AWS CLI để tạo IAM role có tên `vmimport`, đồng thời gán chính sách tin cậy và quyền thao tác với S3 bucket tương ứng.
* Chạy lệnh `aws ec2 import-image` từ dòng lệnh và theo dõi tiến trình tạo thành công một AMI mới từ file vmdk.
* Khởi tạo một EC2 instance từ AMI vừa tạo, cấu hình security group và đăng nhập SSH thành công vào hệ điều hành qua MobaXterm.
* Thực hiện chạy thử nghiệm lệnh xuất ngược máy ảo từ EC2 instance và AMI về lại file vmdk lưu trên S3 thông qua AWS CLI trước khi dọn dẹp tài nguyên.

#### Thứ Tư (04/11/2026)
* Tạo S3 bucket tại khu vực Singapore để làm vùng lưu trữ dữ liệu đích cho bài thực hành Storage Gateway.
* Khởi chạy một EC2 instance từ AMI do dịch vụ Storage Gateway cung cấp với loại máy `m5.large` và gắn thêm ổ EBS 150GB làm bộ nhớ đệm cache.
* Hoàn tất các bước kích hoạt File Gateway trên bảng điều khiển và thiết lập phân vùng Cache Storage.
* Tạo một SMB File Share kết nối thẳng vào S3 bucket vừa tạo và cấu hình mật khẩu truy cập tài khoản guest.
* Sử dụng lệnh `net use` trong Command Prompt trên máy Windows để mount thư mục chia sẻ mạng thành một ổ đĩa cục bộ.
* Thử tạo một file mới bên trong ổ đĩa vừa mount và kiểm tra thấy tệp tin được tự động đồng bộ lên S3 bucket trước khi thực hiện dọn dẹp môi trường.

#### Thứ Năm (05/11/2026)
* Dùng CloudFormation template để triển khai tự động môi trường thực hành gồm VPC, Active Directory và máy chủ quản trị Windows.
* Cấu hình và tạo hai hệ thống tệp Amazon FSx for Windows File Server dạng Multi-AZ trên cả đĩa SSD và HDD.
* Kết nối RDP vào máy chủ Windows và sử dụng tiện ích Shared Folders GUI (`fsmgmt.msc`) để khởi tạo các thư mục chia sẻ mới.
* Phân quyền truy cập chi tiết cho các thư mục chia sẻ dựa trên tài khoản người dùng và nhóm trong Active Directory.
* Chạy các kịch bản kiểm thử đo lường hiệu năng đọc và ghi của hệ thống tệp bằng hai công cụ DiskSpd và fio trên PowerShell.
* Theo dõi các chỉ số tài nguyên và băng thông của hệ thống tệp trên bảng điều khiển Amazon CloudWatch.

#### Thứ Sáu (06/11/2026)
* Kết nối phiên PowerShell từ xa tới hệ thống FSx để bật tính năng Data Deduplication và thiết lập lịch quét dữ liệu tự động.
* Kích hoạt tính năng bản sao bóng Shadow Copies và thực hiện kiểm tra khôi phục tệp tin về phiên bản trước đó.
* Thiết lập hạn ngạch lưu trữ User Storage Quotas nhằm giới hạn mức dung lượng tối đa mà từng người dùng được phép sử dụng.
* Cấu hình thành công thư mục chia sẻ liên tục Continuously Available (CA) phục vụ nhu cầu lưu trữ cho cơ sở dữ liệu Microsoft SQL Server.
* Thử nghiệm tác vụ nâng dung lượng ổ đĩa Storage Capacity và băng thông Throughput Capacity trên bảng điều khiển AWS.
* Kiểm tra lại toàn bộ tiến trình thay đổi quy mô và hoàn tất xóa sạch stack CloudFormation cùng hệ thống FSx theo đúng quy trình dọn dẹp.
