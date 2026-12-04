---
title: "Worklog Tuần 7"
date: 2026-11-21
weight: 7
chapter: false
pre: " <b> 1.7. </b> "
---


### Mục tiêu tuần 7:

* Hoàn thành nội dung lý thuyết về các dịch vụ cơ sở dữ liệu trên AWS qua chuỗi video Module 06 (RDS, Aurora, Redshift, ElastiCache). 
* Triển khai bài lab thực hành khởi tạo, kết nối và vận hành cơ sở dữ liệu với Amazon RDS (Lab 05). 
* Thực hiện bài lab chuyển đổi cấu trúc schema và di chuyển dữ liệu bằng công cụ AWS SCT và AWS DMS (Lab 43). 
* Kiểm thử tính năng co giãn tự động của AWS DMS Serverless và thực hành giám sát, xử lý lỗi tác vụ di chuyển dữ liệu.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| ------ | ------ | ------ | ------ | ------ |
| **2** | **Chủ đề: Tổng quan dịch vụ cơ sở dữ liệu trên AWS & Lý thuyết Module 06** <br>• *Kiến thức:* Phân biệt cơ sở dữ liệu quan hệ (RDBMS) và phi quan hệ (NoSQL), mô hình giao dịch OLTP và phân tích OLAP, cơ chế Indexing và Transaction Log; kiến trúc dịch vụ Amazon RDS (Multi-AZ, Read Replica); kiến trúc lưu trữ cụm Amazon Aurora; giải pháp kho dữ liệu Amazon Redshift (kiến trúc MPP, Redshift Spectrum, Columnar storage) và bộ nhớ đệm Amazon ElastiCache (Redis, Memcached).<br>• *Thực hiện:* Xem chuỗi video bài giảng trên YouTube, ghi chép nội dung kỹ thuật. | 16/11/2026 | 16/11/2026 | [Module 06-01](https://www.youtube.com/watch?v=OOD2RwWuLRw), [Module 06-02](https://www.youtube.com/watch?v=qbrobQZrokY), [Module 06-03](https://www.youtube.com/watch?v=UvdiRW34aNI) |
| **3** | **Chủ đề: Triển khai và quản trị Amazon RDS (Lab 05)** <br>• *Kiến thức:* Cấu trúc mạng cho cơ sở dữ liệu (VPC, DB Subnet Group qua 2 AZ, Security Group); cơ chế sao lưu tự động và tạo bản chụp (Snapshot) thủ công trên RDS.<br>• *Thực hành:* Tạo VPC, Security Group và DB Subnet Group; khởi tạo DB instance MySQL; tạo máy ảo EC2 làm ứng dụng kết nối; cài MySQL client, tạo database, bảng và nhập dữ liệu; triển khai ứng dụng Node.js chạy ngầm với PM2 kết nối tới RDS; kiểm tra tính năng tạo snapshot và khôi phục dữ liệu; dọn dẹp tài nguyên. | 17/11/2026 | 17/11/2026 | [Amazon Relational Database Service (Amazon RDS)](https://000005.awsfcaj.com/) |
| **4** | **Chủ đề: Chuyển đổi Schema bằng AWS SCT & Cấu hình AWS DMS (Lab 43 - Phần 1)** <br>• *Kiến thức:* Quy trình chuyển đổi cấu trúc bảng, khóa ngoại, thủ tục từ cơ sở dữ liệu nguồn (SQL Server/Oracle) sang cơ sở dữ liệu đích (Aurora MySQL/PostgreSQL); vai trò của Replication Instance và Endpoint trong AWS DMS.<br>• *Thực hành:* Khởi tạo hạ tầng bằng CloudFormation; kết nối EC2 qua Fleet Manager và cài đặt AWS Schema Conversion Tool (SCT); kết nối database nguồn, phân tích báo cáo tương thích và chuyển đổi schema sang Aurora; chỉnh sửa mã thủ tục chưa tương thích; tạo DMS Replication Instance, tạo Source Endpoint và Target Endpoint. | 18/11/2026 | 18/11/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |
| **5** | **Chủ đề: Thực thi tác vụ di chuyển dữ liệu & Kiểm thử DMS Serverless (Lab 43 - Phần 2)** <br>• *Kiến thức:* Cơ chế di chuyển dữ liệu Full Load kết hợp sao chép thay đổi liên tục (CDC); cơ chế tự động mở rộng và thu hẹp đơn vị năng lực (DCU) của AWS DMS Serverless theo lưu lượng thực tế.<br>• *Thực hành:* Tạo và chạy DMS Migration Task; kiểm tra dữ liệu đã chuyển đổi trên database đích; cấu hình Serverless Replication; chạy script sinh dữ liệu ngẫu nhiên trên database nguồn để giả lập tăng tải; quan sát sự kiện scale up và scale down của DCU trên biểu đồ CloudWatch. | 19/11/2026 | 19/11/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |
| **6** | **Chủ đề: Giám sát, Xử lý sự cố DMS & Dọn dẹp môi trường (Lab 43 - Phần 3)** <br>• *Kiến thức:* Các chỉ số giám sát tiến trình di chuyển dữ liệu (CloudWatch Metrics, Task Logs, Table Statistics); nguyên nhân và phương án xử lý sự cố quá tải bộ nhớ (Memory Pressure) và lỗi bảng (Table Errors).<br>• *Thực hành:* Kiểm tra thống kê dòng dữ liệu di chuyển qua Table Statistics; xem log tác vụ trên CloudWatch; thực hành các bước kiểm tra khi gặp sự cố; dọn dẹp toàn bộ tài nguyên theo thứ tự: xóa DMS Task, Endpoints, Replication Instance, S3 Bucket và CloudFormation Stack. | 20/11/2026 | 20/11/2026 | [AWS Workshop - Data Migration](https://000043.awsfcaj.com/) |


### Kết quả đạt được tuần 7:
* Hoàn thành học lý thuyết Module 06: các mô hình cơ sở dữ liệu trên AWS, kiến trúc hoạt động của Amazon RDS, Amazon Aurora, Amazon Redshift và Amazon ElastiCache.
* Thiết lập hệ thống mạng cho cơ sở dữ liệu gồm VPC, DB Subnet Group phân bổ trên nhiều Availability Zone và cấu hình Security Group cho phép EC2 truy cập cổng cơ sở dữ liệu.
* Khởi tạo thành công cơ sở dữ liệu MySQL trên RDS, kết nối từ EC2 qua dòng lệnh và triển khai ứng dụng web Node.js kết nối cơ sở dữ liệu.
* Thực hiện tạo bản chụp Snapshot thủ công và kiểm tra quy trình khôi phục cơ sở dữ liệu từ snapshot trên RDS.
* Cài đặt và sử dụng công cụ AWS SCT để phân tích độ tương thích, tự động chuyển đổi cấu trúc bảng từ database nguồn sang Aurora và sửa mã thủ tục cho phù hợp cú pháp.
* Thiết lập AWS DMS với đầy đủ Replication Instance, Source Endpoint, Target Endpoint và thực thi tác vụ di chuyển dữ liệu kết hợp sao chép thay đổi liên tục (CDC).
* Cấu hình và kiểm thử tính năng tự động co giãn DCU của AWS DMS Serverless khi có tải giao dịch phát sinh trên database nguồn.
* Sử dụng CloudWatch Logs và Table Statistics để kiểm tra tính toàn vẹn của dữ liệu và chẩn đoán sự cố trong quá trình di chuyển.
* Hoàn thành dọn dẹp toàn bộ tài nguyên thử nghiệm trên tài khoản AWS đúng trình tự để tránh phát sinh chi phí.
