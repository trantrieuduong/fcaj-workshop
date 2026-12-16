---
title: "Worklog Tuần 10"
date: 2026-12-12
weight: 10
chapter: false
pre: " <b> 1.10. </b> "
---

### Mục tiêu tuần 10:

* Đóng vai người dùng thật kiểm thử trực tiếp trên giao diện ứng dụng **AI SpeakApp** theo các kịch bản đã chuẩn bị và phản hồi lại cho nhóm Triển khai tinh chỉnh.
* Biên soạn các phần nội dung được phân công trong tài liệu Proposal: **Bảo mật và Tối ưu chi phí**, **Đánh giá theo AWS Well-Architected Framework và Hướng phát triển**, và **Kết luận**.
* Phối hợp với các thành viên trong nhóm rà soát tính nhất quán của toàn bộ tài liệu Proposal, Workshop Overview và hoàn thiện bản dịch song ngữ Việt – Anh trước khi nộp báo cáo.

### Các công việc cần triển khai trong tuần này:
| Thứ | Nội dung công việc | Ngày bắt đầu | Ngày hoàn thành | Tài liệu tham khảo |
| :--- | :--- | :--- | :--- | :--- |
| **2** | **Chủ đề: Kiểm thử luồng chính trên giao diện web (Đóng vai người dùng thật)**<br>• *Kiểm thử tương tác:* Truy cập ứng dụng qua HTTPS, thực hiện quy trình đăng ký/đăng nhập Cognito, kiểm tra hiển thị danh sách chủ đề và cấp quyền micro trên trình duyệt.<br>• *Trải nghiệm hội thoại:* Thử nghiệm nói chuyện trực tiếp với AI theo chủ đề nhập vai, cố ý mắc lỗi ngữ pháp/từ vựng trong lúc nói để kiểm tra khả năng AI phản ứng tự nhiên theo đúng câu vừa nghe và duy trì mạch hội thoại. | 07/12/2026 | 07/12/2026 | [Tài liệu tổng quan Workshop](../../2-Proposal/) |
| **3** | **Chủ đề: Kiểm thử các kịch bản biên trên giao diện & Phản hồi nhóm Triển khai**<br>• *Kịch bản biên & sau phiên nói:* Kiểm tra bộ đếm thời gian `maxSeconds` khi phiên gần hết giờ, thử mở thêm phiên thứ hai trên tab khác để kiểm tra thông báo giới hạn 1 phiên/người dùng, kiểm tra hiển thị bản ghi chữ (transcript), tùy chọn lưu tệp ghi âm và xem lại danh sách lỗi sai sau buổi nói.<br>• *Phản hồi điều chỉnh:* Tổng hợp các bất tiện nhỏ về trải nghiệm thao tác và thông báo trạng thái trên giao diện để trao đổi với nhóm Triển khai hoàn thiện trước khi chốt sản phẩm. | 08/12/2026 | 08/12/2026 | [Tài liệu Proposal AI SpeakApp](../../2-Proposal/) |
| **4** | **Chủ đề: Biên soạn Phần Bảo mật và Tối ưu chi phí trong Proposal**<br>• *Bảo mật hệ thống:* Viết chi tiết 6 nhóm biện pháp bảo mật theo từng lớp kiến trúc (Biên & truy cập, Xác thực & phân quyền, Voice Broker qua STS, Kiểm soát hạn mức sử dụng, Bảo mật dữ liệu & tệp âm thanh qua Presigned URL, Độ tin cậy/giám sát/chi phí).<br>• *Chi phí & tối ưu:* Trình bày bảng Giả định lưu lượng 100 MAU, bảng Chi phí triển khai dự kiến (76,50 USD/tháng), bảng Quy đổi token Amazon Bedrock và tổng hợp 9 giải pháp tối ưu chi phí (S3 Lifecycle, tối ưu rule group WAF, tắt WAF ở môi trường dev/test, giới hạn concurrency...). | 09/12/2026 | 09/12/2026 | [AWS Pricing Calculator Estimate](https://calculator.aws/#/estimate?id=77dce1f3537fc0b300520069348b2ce48b5f00ff) |
| **5** | **Chủ đề: Biên soạn Phần Đánh giá Well-Architected Framework, Hướng phát triển & Kết luận**<br>• *Đánh giá kiến trúc:* Phân tích mức độ đáp ứng của AI SpeakApp theo cả 6 trụ cột AWS Well-Architected Framework (Operational Excellence, Security, Reliability, Performance Efficiency, Cost Optimization, Sustainability).<br>• *Hướng phát triển & Kết luận:* Tổng hợp 8 hướng phát triển tương lai, nêu rõ kết quả đạt được và các hạn chế thực tế (cần đo đạc token thực tế qua phiên thử nghiệm, nguy cơ tính phí voice nếu model sinh âm thanh ở luồng phân tích, chia sẻ quota 20 phiên đồng thời, chi phí cố định WAF ở quy mô nhỏ) cùng phần Kết luận tổng quát. | 10/12/2026 | 10/12/2026 | [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html) |
| **6** | **Chủ đề: Rà soát chéo toàn bộ Proposal, Đồng bộ song ngữ & Hoàn thiện báo cáo**<br>• *Rà soát nội dung:* Phối hợp cùng thành viên nhóm Thiết kế (phụ trách phần Tổng quan, Bài toán, Kiến trúc) và nhóm Triển khai để đối chiếu tính nhất quán về tên dịch vụ, số liệu chi phí và luồng hoạt động giữa Proposal và tài liệu Workshop.<br>• *Hoàn thiện:* Chỉnh sửa lỗi diễn đạt, chính tả và hoàn thiện bản dịch tiếng Anh cho các phần đã phụ trách trước khi đóng gói báo cáo. | 11/12/2026 | 11/12/2026 | [Bản đề xuất AI SpeakApp](../../2-Proposal/) |

### Kết quả đạt được tuần 10:

* Hoàn tất việc kiểm thử trực tiếp trên giao diện người dùng thực tế từ khâu đăng nhập, hội thoại giọng nói hai chiều đến kiểm tra giới hạn phiên và xem lại lịch sử lỗi sai.
* Hoàn thành trọn vẹn nội dung các phần được phân công trong tài liệu Proposal: **Bảo mật và Tối ưu chi phí**, **Đánh giá theo AWS Well-Architected Framework và Hướng phát triển**, và **Kết luận**.
* Phối hợp hiệu quả với thành viên nhóm Thiết kế và nhóm Triển khai để rà soát, đồng bộ số liệu và hoàn thiện tài liệu song ngữ Việt – Anh đúng tiến độ 10 tuần thực tập.
