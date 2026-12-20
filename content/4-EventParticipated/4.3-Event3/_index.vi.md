---
title: "Event 3"
date: 2026-12-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---


# Bài thu hoạch “Meet Up: CLOUD MASTERY x FCAJ (12/12)”

&emsp;**Thời gian:** 09:00 ngày 12/12/2026  
&emsp;**Địa điểm:** Tầng 26, tòa nhà Bitexco, số 02 đường Hải Triều, phường Sài Gòn, thành phố Hồ Chí Minh  
&emsp;**Vai trò trong sự kiện:** Người tham dự

### Mục Đích Của Sự Kiện

- Bổ sung kiến thức và kỹ năng thực tế về vận hành hệ thống đám mây (CloudOps).
- Đưa ra các bài toán doanh nghiệp thực tế ở mức độ nâng cao (level 300+ đến 400).
- Giúp sinh viên chuẩn bị tư duy kỹ thuật phù hợp để ứng tuyển và làm việc khi bước vào môi trường doanh nghiệp.

### Danh Sách Diễn Giả

- **Duy Khánh** - FCJ Admin
- **Phúc Khang** - FCAJ Member
- **Lê Lực** - (LPC Co., Ltd)
- **Duy Khiêm** - (Styl Solutions)
- **Đỗ Hoàng Hiếu** - (LPC Co., Ltd)

### Nội Dung Nổi Bật

#### From Secure Code to Safe Release (Duy Khánh)

- Giới thiệu tổng quan về vai trò của CloudOps trong việc quản lý hạ tầng, chi phí, phân quyền, bảo mật và giám sát cho nhiều team cùng lúc.
- Áp dụng mô hình Shift-Left Security bằng công cụ Snyk để quét lỗ hổng trong mã nguồn, thư viện phụ thuộc, container image và Infrastructure as Code (IaC) ngay từ sớm.
- So sánh các chiến lược deploy (Big Bang, Rolling, Blue/Green, Canary) và cách tách biệt giữa *deploy* với *release* thông qua Feature Flag (LaunchDarkly) để bật/tắt tính năng nhanh khi có lỗi.

#### Build, Heal, Break: The Journey Toward Autonomous Cloud Operations on AWS (Phúc Khang)

- **Build:** Xây dựng nền tảng nội bộ (Internal Developer Platform với Backstage) để lập trình viên tự tạo hạ tầng theo mẫu chuẩn (Golden Path) và dùng môi trường tạm thời (Ephemeral Environments) cho từng Pull Request.
- **Break:** Áp dụng Chaos Engineering với dịch vụ AWS Fault Injection Service (FIS) để chủ động gây lỗi có kiểm soát và tìm điểm yếu hệ thống trước khi chạy thực tế.
- **Heal:** Thiết lập vòng lặp tự xử lý sự cố (Detect – Decide – Act – Verify) bằng CloudWatch Alarm, EventBridge, Step Functions và Lambda/SSM để tự động rollback, kết hợp định hướng dùng AIOps và AgenticOps có người duyệt.

#### VPC Peering & Transit Gateway: Connecting the Sky (Lê Lực & Duy Khiêm)

- Giải thích lý do doanh nghiệp và ngân hàng cần tách nhiều tài khoản AWS để đảm bảo tuân thủ quy định (compliance) và cô lập sự cố.
- Trình bày cách hoạt động, cơ chế mã hóa bằng phần cứng Nitro Card và giới hạn của **VPC Peering** (không có tính chất bắc cầu, khó quản lý khi số lượng VPC tăng lên).
- Giới thiệu **AWS Transit Gateway** như một trạm trung chuyển trung tâm giúp quản lý bảng định tuyến, gom NAT Gateway/Firewall vào một nơi và kết nối với hệ thống máy chủ vật lý qua Site-to-Site VPN hoặc Direct Connect.

#### Collapse or Survive: Khi một Availability Zone (AZ) sập (Đỗ Hoàng Hiếu)

- Làm rõ các chỉ số đo lường khi thiết kế hệ thống gồm RTO, RPO, SLO và nguyên tắc dự phòng tải Static Stability (N / (N-1)) để không phụ thuộc vào việc tạo mới tài nguyên lúc đang gặp sự cố.
- Phân tích các tình huống thực tế khiến kiến trúc Multi-AZ vẫn có thể sập, như cấu hình Health Check sai hoặc gặp lỗi xám (gray failure – hệ thống báo xanh nhưng không hoạt động).
- Giới thiệu cách kiểm thử và cô lập sự cố theo từng Availability Zone bằng AWS Zonal Shift và FIS.

### Những Gì Học Được

- Phân biệt được *deploy* và *release*, biết cách chọn chiến lược triển khai phù hợp và dùng Feature Flag để giảm rủi ro cho người dùng.
- Tiếp cận tư duy xem hạ tầng như một sản phẩm (Infrastructure as a Product), chủ động kiểm thử lỗi và tự động hóa khâu khắc phục thay vì xử lý thủ công.
- Biết cách chọn phương án kết nối mạng theo quy mô: dùng VPC Peering cho 2–3 VPC để tiết kiệm chi phí, chuyển sang Transit Gateway khi có nhiều VPC hoặc cần kết nối với hạ tầng tại chỗ.
- Nhận ra các điểm mù thường gặp khi thiết kế hệ thống chịu lỗi, tránh tâm lý chủ quan rằng chỉ cần dùng Multi-AZ là hệ thống sẽ không sập.

### Trải nghiệm trong event

- Không khí tương tác xuyên suốt các phần trình bày thông qua các câu hỏi trắc nghiệm nhanh và trò chơi giơ tay đoán trạng thái sống/sập của kiến trúc hệ thống.
- Điểm nhấn cuối buổi là trò chơi đánh boss tập thể trên nền tảng web quiz do nhóm nội bộ tự phát triển.

#### Một số hình ảnh khi tham gia sự kiện

![Meet Up: CLOUD MASTERY x FCAJ (12/12)](/images/4-EventParticipated/event3.jpg)
