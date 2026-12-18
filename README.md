# Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu

> **Nhóm chuyên môn:** Nông nghiệp, OCOP, HTX & ESG Xanh | **Kho độc lập:** `vbc-official/agr-planting-area-puc-code` | **Giấy phép:** MIT

Hướng dẫn chuẩn bị hồ sơ kỹ thuật, quy trình kiểm soát sinh vật gây hại, hệ thống sổ sách và đánh giá thực địa để xin cấp Mã số vùng trồng (PUC) và Mã số cơ sở đóng gói (PHC) phục vụ xuất khẩu sang Trung Quốc, Mỹ, EU, Úc, Nhật.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Hợp tác xã hoặc doanh nghiệp trồng sầu riêng, thanh long, xoài, chuối, mít, chanh leo cần xin cấp mới Mã số vùng trồng (PUC) để xuất khẩu chính ngạch.
- Cơ sở sơ chế, đóng gói nông sản xuất khẩu cần xin cấp Mã số cơ sở đóng gói (PHC) đáp ứng Nghị định thư kiểm dịch thực vật.
- Vùng trồng đã có mã số cần hướng dẫn duy trì giám sát định kỳ để tránh bị nước nhập khẩu cảnh báo, tạm đình chỉ hoặc thu hồi mã số.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `agr-planting-area-puc-code` để thực hiện: Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Tiêu chuẩn cơ sở TCCS 774:2020/BVTV về Quy trình thiết lập và giám sát vùng trồng và TCCS 775:2020/BVTV về Quy trình thiết lập và giám sát cơ sở đóng gói do Cục Bảo vệ thực vật ban hành.
- Các Nghị định thư về yêu cầu kiểm dịch thực vật xuất khẩu giữa Việt Nam và nước nhập khẩu (Tổng cục Hải quan Trung Quốc GACC - Lệnh 248/249, USDA APHIS, Úc, Nhật Bản).
- Luật Bảo vệ và Kiểm dịch thực vật 2013 và các văn bản hướng dẫn về kiểm dịch thực vật xuất khẩu.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin vùng trồng** | Tên tổ chức/cá nhân đại diện, địa chỉ hành chính, diện tích tối thiểu theo yêu cầu (thường >= 10 ha cho vùng trồng tập trung), tọa độ GPS và danh sách hộ dân. |
| **Hồ sơ canh tác & sinh vật gây hại** | Nhật ký canh tác, danh sách thuốc BVTV sử dụng, bẫy bả và quy trình phòng trừ các đối tượng kiểm dịch thực vật (ruồi đục quả, rệp sáp, bọ trĩ...). |
| **Thông tin cơ sở đóng gói** | Diện tích nhà xưởng, sơ đồ quy trình 1 chiều, thiết bị xử lý (vòi xịt áp lực cao, bể rửa, máy thổi khô, phòng lạnh), công suất đóng gói. |
| **Hợp đồng liên kết & ủy quyền** | Thỏa thuận liên kết giữa các hộ dân với HTX/doanh nghiệp đại diện đứng tên mã số và hợp đồng xuất khẩu dự kiến. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin vùng trồng": "<Tên tổ chức/cá nhân đại diện, địa chỉ hành chính>",
  "Hồ sơ canh tác & sinh vật gây hại": "<Nhật ký canh tác, danh sách thuốc BVTV sử dụng, >",
  "Thông tin cơ sở đóng gói": "<Diện tích nhà xưởng, sơ đồ quy trình 1 chiều, th>",
  "Hợp đồng liên kết & ủy quyền": "<Thỏa thuận liên kết giữa các hộ dân với HTX/doan>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Rà soát điều kiện vùng trồng theo TCCS 774:2020/BVTV
  - Đảm bảo vùng trồng đồng nhất một loại cây trồng, diện tích tối thiểu đạt ngưỡng (thường từ 10 ha trở lên đối với cây ăn quả xuất khẩu, trừ trường hợp đặc thù theo Nghị định thư).
  - Xác lập bản đồ ranh giới vùng trồng, tọa độ GPS chính xác và danh sách chi tiết từng hộ tham gia kèm diện tích, sản lượng dự kiến.

### Bước 2: Thiết lập hệ thống quản lý sinh vật gây hại và nhật ký điện tử/giấy
  - Triển khai treo bẫy dẫn dụ côn trùng (như bẫy ruồi đục quả), kiểm tra định kỳ và ghi chép mật độ sâu bệnh hại theo tuần/tháng.
  - Áp dụng quy trình phòng trừ tổng hợp (IPM), đảm bảo không sử dụng hoạt chất cấm của nước nhập khẩu và lưu giữ đầy đủ nhật ký canh tác.

### Bước 3: Chuẩn hóa cơ sở đóng gói theo TCCS 775:2020/BVTV
  - Thiết kế dây chuyền đóng gói theo nguyên tắc một chiều: khu tiếp nhận nguyên liệu -> làm sạch/loại bỏ côn trùng (xịt khí, rửa nước) -> phân loại -> đóng gói -> kho thành phẩm.
  - Lắp đặt lưới chắn côn trùng tại cửa sổ/cửa ra vào, đèn bẫy côn trùng, rèm nhựa PVC và có khu vực cách ly riêng cho hàng không đạt.

### Bước 4: Nộp hồ sơ đề nghị cấp mã và tiếp đoàn kiểm tra
  - Nộp Tờ khai kỹ thuật và hồ sơ đề nghị cấp mã số tới Chi cục Trồng trọt và Bảo vệ thực vật tỉnh để thẩm định thực tế.
  - Phối hợp kiểm tra thực địa cùng cán bộ kiểm dịch (và chuyên gia nước nhập khẩu trực tuyến/trực tiếp nếu Nghị định thư yêu cầu) để Cục BVTV gửi danh sách sang nước nhập khẩu phê duyệt.

### Bước 5: Quản lý sử dụng mã số và giám sát sau cấp mã
  - Thực hiện cân đối sản lượng xuất khẩu hàng năm khớp với năng lực thực tế của vùng trồng, chỉ cấp giấy ủy quyền sử dụng mã cho các lô hàng thu mua đúng từ vùng trồng đó.
  - Thực hiện giám sát định kỳ theo yêu cầu của cơ quan chuyên môn để duy trì hiệu lực mã số, tuyệt đối không cho mượn hoặc bán mã số vùng trồng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Sản lượng xuất khẩu tối đa trên một PUC = Diện tích được cấp mã (ha) x Năng suất bình quân thực tế (tấn/ha/năm). Xuất vượt ngưỡng này là dấu hiệu gian lận mã số.
- Cơ sở đóng gói xuất khẩu sang Trung Quốc bắt buộc tuân thủ quy trình làm sạch sinh vật gây hại (rệp sáp, ruồi đục quả, nấm bệnh) và lưu hồ sơ truy xuất tối thiểu 2 năm.
- Mỗi lô hàng xuất khẩu chỉ được sử dụng mã PUC khi có Văn bản ủy quyền hợp lệ từ chủ sở hữu mã số (nếu đơn vị xuất khẩu không phải chủ mã).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Mua hàng trôi nổi bên ngoài rồi gắn mã số vùng trồng của mình để xuất khẩu, dẫn đến bị phát hiện gian lận sản lượng hoặc dính đối tượng kiểm dịch làm mất mã cả vùng.
- [!] Cơ sở đóng gói không có lưới chắn côn trùng, nền xưởng đọng nước hoặc đi ngược chiều giữa khu nguyên liệu bẩn và khu thành phẩm sạch.
- [!] Không ghi chép nhật ký bẫy bả côn trùng và nhật ký phun thuốc khiến đoàn kiểm tra của nước nhập khẩu đánh trượt ngay khi kiểm tra trực tuyến (video audit).

### Checklist đầu ra bắt buộc
- [ ] Tờ khai kỹ thuật đề nghị cấp Mã số vùng trồng (PUC) và Cơ sở đóng gói (PHC)
- [ ] Danh sách hộ nông dân, bản đồ tọa độ GPS vùng trồng và quy trình kiểm soát sinh vật gây hại
- [ ] Sơ đồ mặt bằng quy trình đóng gói một chiều đạt chuẩn TCCS 775:2020/BVTV
- [ ] Mẫu sổ nhật ký giám sát bẫy bả và mẫu văn bản ủy quyền sử dụng mã số vùng trồng

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/agr-planting-area-puc-code.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\agr-planting-area-puc-code` (Windows) hoặc `~/.gemini/config/plugins/agr-planting-area-puc-code` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/agr-planting-area-puc-code/` vào `.agents/skills/agr-planting-area-puc-code` hoặc `.claude/skills/agr-planting-area-puc-code`.

### Cấu trúc tệp trong Repository
```text
agr-planting-area-puc-code/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/agr-planting-area-puc-code/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
