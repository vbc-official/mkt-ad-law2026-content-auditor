# Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-ad-law2026-content-auditor` | **Giấy phép:** MIT

Kiểm toán và rà soát toàn diện nội dung bài viết, video quảng cáo, kịch bản Livestream và hợp tác KOL/KOC/Influencer tại Việt Nam nhằm phát hiện sớm vi phạm và đề xuất chỉnh sửa an toàn theo Luật sửa đổi, bổ sung một số điều của Luật Quảng cáo số 75/2025/QH15 (hiệu lực từ 01/01/2026).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Trước khi xuất bản chiến dịch quảng cáo, bài PR, landing page hoặc kịch bản livestream bán hàng cho sản phẩm nhạy cảm (mỹ phẩm, thực phẩm bảo vệ sức khỏe, y tế, tài chính, giáo dục).
- Doanh nghiệp ký hợp đồng thuê KOL/KOC/Người có ảnh hưởng review sản phẩm và cần kiểm duyệt nội dung trước khi lên sóng.
- Cần rà soát lại kho bài viết cũ trên website/fanpage để gỡ bỏ các từ ngữ khẳng định quá mức có nguy cơ bị xử phạt hành chính.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-ad-law2026-content-auditor` để thực hiện: Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Quảng cáo 2012 và Luật sửa đổi, bổ sung một số điều của Luật Quảng cáo số 75/2025/QH15 (thông qua tháng 06/2025, có hiệu lực từ 01/01/2026) về quyền, nghĩa vụ của người chuyển tải sản phẩm quảng cáo (KOL/Influencer) và quảng cáo trên mạng.
- Nghị định 38/2021/NĐ-CP (và các văn bản sửa đổi, hướng dẫn xử phạt vi phạm hành chính trong lĩnh vực văn hóa và quảng cáo).
- Nghị định 181/2013/NĐ-CP (và quy định chuyên ngành về xác nhận nội dung quảng cáo đối với mỹ phẩm, thực phẩm chức năng, thuốc, trang thiết bị y tế).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Nội dung cần rà soát** | Toàn văn bài viết, kịch bản video/livestream, nội dung landing page hoặc bài đăng dự kiến của KOL/KOC. |
| **Nhóm sản phẩm/dịch vụ** | Sản phẩm thông thường hay nhóm hàng hóa, dịch vụ đặc biệt (mỹ phẩm, thực phẩm bảo vệ sức khỏe, khám chữa bệnh, sữa, phân bón, tài chính). |
| **Hồ sơ pháp lý đi kèm (nếu có)** | Giấy tiếp nhận đăng ký bản công bố sản phẩm, Giấy xác nhận nội dung quảng cáo, tài liệu chứng minh giải thưởng/số 1. |
| **Kênh phát hành & Hình thức hợp tác** | Facebook/TikTok/Website/Báo chí; tự chạy hay thuê KOL/KOC (có trả phí/tặng sản phẩm). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Nội dung cần rà soát": "<Toàn văn bài viết, kịch bản video/livestream, nộ>",
  "Nhóm sản phẩm/dịch vụ": "<Sản phẩm thông thường hay nhóm hàng hóa, dịch vụ>",
  "Hồ sơ pháp lý đi kèm (nếu có)": "<Giấy tiếp nhận đăng ký bản công bố sản phẩm, Giấ>",
  "Kênh phát hành & Hình thức hợp tác": "<Facebook/TikTok/Website/Báo chí; tự chạy hay thu>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại Nhóm hàng hóa & Kiểm tra Điều kiện tiên quyết
  - Xác định sản phẩm có thuộc danh mục sản phẩm, hàng hóa, dịch vụ đặc biệt bắt buộc phải có Giấy xác nhận nội dung quảng cáo của cơ quan có thẩm quyền trước khi chạy hay không.
  - Kiểm tra xem nội dung quảng cáo có vượt quá công dụng đã ghi trong bản công bố/hồ sơ cấp phép hay không.

### Bước 2: Rà soát Từ ngữ Cấm và Tuyên bố Tuyệt đối không có căn cứ
  - Quét các từ khóa rủi ro cao: 'nhất', 'duy nhất', 'tốt nhất', 'số 1' (khi không có tài liệu hợp pháp chứng minh theo quy định).
  - Với thực phẩm bảo vệ sức khỏe/mỹ phẩm: quét và loại bỏ ngay các từ gây hiểu nhầm như thuốc chữa bệnh ('điều trị', 'chữa khỏi', 'dứt điểm', 'đặc trị', 'cam kết khỏi 100%'); kiểm tra câu khuyến cáo bắt buộc ('Thực phẩm này không phải là thuốc và không có tác dụng thay thế thuốc chữa bệnh').

### Bước 3: Kiểm tra Nghĩa vụ Người chuyển tải quảng cáo (KOL/KOC) theo Luật 75/2025/QH15
  - Kiểm tra dấu hiệu nhận biết quảng cáo rõ ràng: bài đăng/video hợp tác có gắn nhãn hoặc thông báo rõ đây là nội dung quảng cáo/tài trợ để không gây nhầm lẫn với chia sẻ trải nghiệm tự nhiên.
  - Đảm bảo KOL đã được cung cấp tài liệu pháp lý sản phẩm và chỉ phát ngôn dựa trên tài liệu đã kiểm chứng hoặc trải nghiệm sử dụng thực tế (không đọc kịch bản thổi phồng sai sự thật).

### Bước 4: Kiểm tra Quy định Quảng cáo trên Mạng và Bảo vệ người dùng
  - Kiểm tra tính năng tắt/đóng quảng cáo (nút X rõ ràng, không tạo nút tắt giả, không che khuất nội dung chính quá thời gian quy định đối với quảng cáo không ở vùng cố định).
  - Rà soát việc sử dụng hình ảnh, tên tuổi cá nhân, bác sĩ, đơn vị y tế hoặc thư cảm ơn của người bệnh (cấm dùng hình ảnh bác sĩ, nhân viên y tế, thư cảm ơn để quảng cáo thực phẩm chức năng/thuốc theo quy định hiện hành).

### Bước 5: Xuất Báo cáo Rủi ro (Đỏ/Vàng/Xanh) và Đề xuất Câu chữ thay thế
  - Liệt kê từng câu/đoạn vi phạm kèm Mức độ rủi ro (Đỏ: Cấm tuyệt đối/Phạt nặng; Vàng: Cần bổ sung tài liệu chứng minh hoặc điều chỉnh ngữ cảnh; Xanh: An toàn).
  - Cung cấp ngay phương án viết lại (Safe Rewrite) giữ được sức thuyết phục bán hàng mà vẫn tuân thủ đúng luật.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Chuyển đổi An toàn Ngôn từ: Thay 'Chữa dứt điểm/Đặc trị' -> 'Hỗ trợ giảm các triệu chứng / Hỗ trợ cải thiện'; Thay 'Tốt nhất/Số 1' -> 'Được nhiều khách hàng tin dùng / Nổi bật trong phân khúc' (trừ khi có chứng nhận hợp pháp còn hiệu lực).
- Nguyên tắc 3 Đủ của KOL theo Luật Quảng cáo 2026: (1) Đủ thông tin kiểm chứng sản phẩm trước khi nhận job, (2) Đủ dấu hiệu nhận biết nội dung quảng cáo công khai, (3) Đủ trung thực theo đúng công dụng được cấp phép.
- Quy tắc Minh bạch Khuyến cáo: Câu khuyến cáo bắt buộc trên video/hình ảnh/âm thanh phải đọc rõ ràng hoặc hiển thị đủ cỡ chữ, độ tương phản dễ đọc.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Lách luật bằng cách viết tắt hoặc chèn ký tự lạ ('ch.ữa b.ệnh', 'đ.ặc tr.ị') - vẫn bị cơ quan quản lý xử phạt như bình thường khi thanh tra nội dung.
- [!] Để KOL tự ý nói quá công dụng trên Livestream vì nghĩ doanh nghiệp không chịu trách nhiệm (cả nhãn hàng và người chuyển tải quảng cáo đều có trách nhiệm liên đới theo luật).
- [!] Sử dụng hình ảnh áo blouse trắng, bác sĩ hoặc cắt ghép tin tức VTV/báo chí để tăng uy tín quảng cáo thực phẩm chức năng.

### Checklist đầu ra bắt buộc
- [ ] Bảng Kiểm toán Rủi ro từng dòng nội dung (Câu gốc -> Mức độ Đỏ/Vàng -> Căn cứ quy định -> Câu đề xuất viết lại an toàn).
- [ ] Checklist hồ sơ pháp lý cần lưu trữ trước khi chạy chiến dịch (Công bố, Xác nhận nội dung QC, Hợp đồng KOL, Tài liệu chứng minh).
- [ ] Mẫu Điều khoản cam kết tuân thủ nội dung dành cho hợp đồng/brief gửi KOL/KOC.
- [ ] Xác nhận trạng thái cuối cùng (Đạt chuẩn phát hành / Cần sửa trước khi đăng).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-ad-law2026-content-auditor.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-ad-law2026-content-auditor` (Windows) hoặc `~/.gemini/config/plugins/mkt-ad-law2026-content-auditor` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-ad-law2026-content-auditor/` vào `.agents/skills/mkt-ad-law2026-content-auditor` hoặc `.claude/skills/mkt-ad-law2026-content-auditor`.

### Cấu trúc tệp trong Repository
```text
mkt-ad-law2026-content-auditor/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-ad-law2026-content-auditor/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
