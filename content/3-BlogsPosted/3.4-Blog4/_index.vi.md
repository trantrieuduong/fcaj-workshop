---
title: "Blog 4"
date: 2026-12-15
weight: 4
chapter: false
pre: " <b> 3.4. </b> "
---

# AWS Continuum - Khi AI tham gia bảo mật code

**Tác giả:** [Võ Lê Khánh Duy](https://www.facebook.com/volekhanhduy/)

Trong thời đại phát triển của AI Coding Agent, tốc độ phát triển phần mềm đang ngày càng tăng vọt. Tuy nhiên, ở chiều ngược lại, AI cũng giúp kẻ tấn công tìm kiếm và khai thác lỗ hổng nhanh hơn. Vậy, làm thế nào để tốc độ bảo mật theo kịp tốc độ phát triển phần mềm?

AWS Continuum là một trong những câu trả lời của AWS cho bài toán này.

### AWS Continuum là gì?

![AWS Continuum](/images/3-BlogsPosted/post4.jpg)

AWS Continuum là dịch vụ bảo mật tự động, ứng dụng AI để phát hiện, ưu tiên, xác thực và khắc phục các rủi ro bảo mật xuyên suốt vòng đời phần mềm, từ quá trình phát triển đến môi trường vận hành.

Thay vì chỉ phát hiện lỗ hổng rồi gửi cảnh báo, Continuum hướng tới một quy trình bảo mật khép kín:

`Discover -> Prioritize -> Validate -> Remediate`

Điểm đáng chú ý là các hoạt động này được thực hiện dựa trên ngữ cảnh thực tế của hệ thống và trong phạm vi kiểm soát do doanh nghiệp thiết lập.

### AWS Continuum có những khả năng gì?

#### 1. Continuum for Code Vulnerabilities

Không đơn thuần là một công cụ quét mã nguồn, Continuum xây dựng Context Graph để kết nối mã nguồn với tài nguyên AWS, network paths, identity chains, dependencies và ngữ cảnh môi trường thực thi.

Dựa trên đó, dịch vụ có thể:

* Phát hiện lỗ hổng trong mã nguồn.
* Xác minh khả năng khai thác trong môi trường sandbox cô lập.
* Đánh giá phạm vi và mức độ ảnh hưởng đến doanh nghiệp.
* Ưu tiên những lỗ hổng thực sự cần xử lý.
* Đề xuất bản vá thông qua Pull Request để Developer xem xét.

AWS cũng sử dụng nhiều Frontier AI Model chuyên về an ninh mạng và lựa chọn model phù hợp với từng nhiệm vụ, thay vì yêu cầu khách hàng tự xây dựng và quản lý hệ thống AI riêng.

#### 2. Continuum for Penetration Testing

Dịch vụ sử dụng các AI Agent chuyên biệt để thực hiện kiểm thử xâm nhập theo yêu cầu, phân tích ngữ cảnh ứng dụng và xây dựng các kịch bản tấn công nhiều bước.

Phạm vi kiểm thử không chỉ giới hạn ở OWASP Top 10 mà còn bao gồm những lỗ hổng liên quan đến business logic.

Kết quả sẽ cung cấp bằng chứng về khả năng khai thác, hướng dẫn tái hiện, đánh giá tác động và đề xuất khắc phục.

Một điểm khá thú vị là ứng dụng được kiểm thử không nhất thiết phải chạy trên AWS. Dịch vụ hỗ trợ cả môi trường on-premises, hybrid cloud và multicloud.

#### 3. Continuum for Software Supply Chain

Tập trung bảo vệ chuỗi cung ứng phần mềm bằng cách kiểm tra và ngăn chặn các package mã nguồn mở độc hại hoặc chứa lỗ hổng đã được biết là đang bị khai thác trước khi chúng được cài đặt.

AWS cũng cung cấp các runtime container image đã được vá những lỗ hổng có mức độ nghiêm trọng cao và rất cao.

Tính năng này đặc biệt đáng quan tâm khi AI Coding Agent ngày càng tham gia vào quá trình lựa chọn và cài đặt dependencies.

#### 4. Continuum for Agents

Giúp doanh nghiệp phát hiện các AI Agent đang hoạt động trên AWS, Microsoft Azure và Google Cloud, bao gồm cả những Shadow Agent chưa được đăng ký hoặc quản lý chính thức.

Các Agent được phát hiện trên Amazon EKS có thể được đưa vào AWS Agent Registry để quản lý tập trung.

Khi doanh nghiệp triển khai ngày càng nhiều AI Agent, việc biết mình đang có bao nhiêu Agent và chúng thuộc quyền quản lý của ai sẽ trở thành một phần quan trọng của chính sách AI Governance.

#### 5. Continuum for Threats

Tập trung vào phát hiện, điều tra và ứng phó với các mối đe dọa đang diễn ra.

Continuum kết hợp dữ liệu từ Amazon GuardDuty, telemetry của doanh nghiệp và thông tin tình báo mối đe dọa của Amazon để xây dựng bức tranh tổng thể về cuộc tấn công.

Các hành động ứng phó ban đầu cần sự phê duyệt của con người. Doanh nghiệp có thể quyết định mức độ tự động hóa phù hợp với chính sách bảo mật của mình.

### Điều gì khiến AWS Continuum trở nên khác biệt?

Hãy hình dung hệ thống Security Scanner của bạn phát hiện hai lỗ hổng:

* Lỗ hổng A có mức độ nghiêm trọng Critical nhưng nằm trong một ứng dụng thử nghiệm, không có đường truy cập từ bên ngoài.
* Lỗ hổng B có mức độ Medium nhưng có khả năng tạo thành chuỗi tấn công dẫn đến hệ thống thanh toán hoặc dữ liệu khách hàng.

Nếu chỉ nhìn vào điểm severity, đội Security có thể ưu tiên lỗ hổng A.

Nhưng nếu xét đến khả năng khai thác, network path, quyền truy cập và tác động thực tế đến doanh nghiệp, lỗ hổng B cần được xử lý trước.

Đó là hướng tiếp cận mà AWS Continuum đang theo đuổi: chuyển từ quản lý danh sách lỗ hổng sang quản lý rủi ro thực tế.

### Chi phí sử dụng AWS Continuum

AWS áp dụng mô hình Pay-as-you-go, không yêu cầu chi phí trả trước hay cam kết tối thiểu.

Mức giá tại thời điểm 15/12/2026:

* **Code Vulnerabilities:** Phí Context từ 200 USD/tháng cho mỗi 1 triệu dòng code ở 10 triệu dòng mã đầu tiên.
* **Penetration Testing:** 50 USD/task-hour.

Cần lưu ý rằng `task-hour` là tổng thời gian xử lý của các nhiệm vụ, không phải thời gian thực tế từ lúc bắt đầu đến khi kết thúc một phiên pentest. Nhiều nhiệm vụ có thể chạy song song, khiến tổng task-hours cao hơn thời gian chờ của người dùng.

### Tài liệu tham khảo

* [AWS Continuum - Overview](https://aws.amazon.com/vi/continuum/)
* [AWS Continuum - Features](https://aws.amazon.com/continuum/features/)
* [AWS Continuum - Pricing](https://aws.amazon.com/continuum/pricing/)
* [AWS Continuum - FAQs](https://aws.amazon.com/continuum/faqs/)
* [AWS Continuum - User Guide](https://docs.aws.amazon.com/continuum/latest/userguide/what-is-continuum.html)
* [Bài viết gốc trên AWS Study Group](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2371936080238017)
