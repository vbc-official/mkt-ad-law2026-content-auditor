#!/usr/bin/env python3
"""Python runner and input validator for mkt-ad-law2026-content-auditor."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "175",
  "slug": "mkt-ad-law2026-content-auditor",
  "title": "Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15",
  "description": "Kiểm toán và rà soát toàn diện nội dung bài viết, video quảng cáo, kịch bản Livestream và hợp tác KOL/KOC/Influencer tại Việt Nam nhằm phát hiện sớm vi phạm và đề xuất chỉnh sửa an toàn theo Luật sửa đổi, bổ sung một số điều của Luật Quảng cáo số 75/2025/QH15 (hiệu lực từ 01/01/2026).",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Nội dung cần rà soát",
      "detail": "Toàn văn bài viết, kịch bản video/livestream, nội dung landing page hoặc bài đăng dự kiến của KOL/KOC."
    },
    {
      "field": "Nhóm sản phẩm/dịch vụ",
      "detail": "Sản phẩm thông thường hay nhóm hàng hóa, dịch vụ đặc biệt (mỹ phẩm, thực phẩm bảo vệ sức khỏe, khám chữa bệnh, sữa, phân bón, tài chính)."
    },
    {
      "field": "Hồ sơ pháp lý đi kèm (nếu có)",
      "detail": "Giấy tiếp nhận đăng ký bản công bố sản phẩm, Giấy xác nhận nội dung quảng cáo, tài liệu chứng minh giải thưởng/số 1."
    },
    {
      "field": "Kênh phát hành & Hình thức hợp tác",
      "detail": "Facebook/TikTok/Website/Báo chí; tự chạy hay thuê KOL/KOC (có trả phí/tặng sản phẩm)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại Nhóm hàng hóa & Kiểm tra Điều kiện tiên quyết",
      "actions": [
        "Xác định sản phẩm có thuộc danh mục sản phẩm, hàng hóa, dịch vụ đặc biệt bắt buộc phải có Giấy xác nhận nội dung quảng cáo của cơ quan có thẩm quyền trước khi chạy hay không.",
        "Kiểm tra xem nội dung quảng cáo có vượt quá công dụng đã ghi trong bản công bố/hồ sơ cấp phép hay không."
      ]
    },
    {
      "stepTitle": "Rà soát Từ ngữ Cấm và Tuyên bố Tuyệt đối không có căn cứ",
      "actions": [
        "Quét các từ khóa rủi ro cao: 'nhất', 'duy nhất', 'tốt nhất', 'số 1' (khi không có tài liệu hợp pháp chứng minh theo quy định).",
        "Với thực phẩm bảo vệ sức khỏe/mỹ phẩm: quét và loại bỏ ngay các từ gây hiểu nhầm như thuốc chữa bệnh ('điều trị', 'chữa khỏi', 'dứt điểm', 'đặc trị', 'cam kết khỏi 100%'); kiểm tra câu khuyến cáo bắt buộc ('Thực phẩm này không phải là thuốc và không có tác dụng thay thế thuốc chữa bệnh')."
      ]
    },
    {
      "stepTitle": "Kiểm tra Nghĩa vụ Người chuyển tải quảng cáo (KOL/KOC) theo Luật 75/2025/QH15",
      "actions": [
        "Kiểm tra dấu hiệu nhận biết quảng cáo rõ ràng: bài đăng/video hợp tác có gắn nhãn hoặc thông báo rõ đây là nội dung quảng cáo/tài trợ để không gây nhầm lẫn với chia sẻ trải nghiệm tự nhiên.",
        "Đảm bảo KOL đã được cung cấp tài liệu pháp lý sản phẩm và chỉ phát ngôn dựa trên tài liệu đã kiểm chứng hoặc trải nghiệm sử dụng thực tế (không đọc kịch bản thổi phồng sai sự thật)."
      ]
    },
    {
      "stepTitle": "Kiểm tra Quy định Quảng cáo trên Mạng và Bảo vệ người dùng",
      "actions": [
        "Kiểm tra tính năng tắt/đóng quảng cáo (nút X rõ ràng, không tạo nút tắt giả, không che khuất nội dung chính quá thời gian quy định đối với quảng cáo không ở vùng cố định).",
        "Rà soát việc sử dụng hình ảnh, tên tuổi cá nhân, bác sĩ, đơn vị y tế hoặc thư cảm ơn của người bệnh (cấm dùng hình ảnh bác sĩ, nhân viên y tế, thư cảm ơn để quảng cáo thực phẩm chức năng/thuốc theo quy định hiện hành)."
      ]
    },
    {
      "stepTitle": "Xuất Báo cáo Rủi ro (Đỏ/Vàng/Xanh) và Đề xuất Câu chữ thay thế",
      "actions": [
        "Liệt kê từng câu/đoạn vi phạm kèm Mức độ rủi ro (Đỏ: Cấm tuyệt đối/Phạt nặng; Vàng: Cần bổ sung tài liệu chứng minh hoặc điều chỉnh ngữ cảnh; Xanh: An toàn).",
        "Cung cấp ngay phương án viết lại (Safe Rewrite) giữ được sức thuyết phục bán hàng mà vẫn tuân thủ đúng luật."
      ]
    }
  ],
  "rules": [
    "Quy tắc Chuyển đổi An toàn Ngôn từ: Thay 'Chữa dứt điểm/Đặc trị' -> 'Hỗ trợ giảm các triệu chứng / Hỗ trợ cải thiện'; Thay 'Tốt nhất/Số 1' -> 'Được nhiều khách hàng tin dùng / Nổi bật trong phân khúc' (trừ khi có chứng nhận hợp pháp còn hiệu lực).",
    "Nguyên tắc 3 Đủ của KOL theo Luật Quảng cáo 2026: (1) Đủ thông tin kiểm chứng sản phẩm trước khi nhận job, (2) Đủ dấu hiệu nhận biết nội dung quảng cáo công khai, (3) Đủ trung thực theo đúng công dụng được cấp phép.",
    "Quy tắc Minh bạch Khuyến cáo: Câu khuyến cáo bắt buộc trên video/hình ảnh/âm thanh phải đọc rõ ràng hoặc hiển thị đủ cỡ chữ, độ tương phản dễ đọc."
  ],
  "pitfalls": [
    "Lách luật bằng cách viết tắt hoặc chèn ký tự lạ ('ch.ữa b.ệnh', 'đ.ặc tr.ị') - vẫn bị cơ quan quản lý xử phạt như bình thường khi thanh tra nội dung.",
    "Để KOL tự ý nói quá công dụng trên Livestream vì nghĩ doanh nghiệp không chịu trách nhiệm (cả nhãn hàng và người chuyển tải quảng cáo đều có trách nhiệm liên đới theo luật).",
    "Sử dụng hình ảnh áo blouse trắng, bác sĩ hoặc cắt ghép tin tức VTV/báo chí để tăng uy tín quảng cáo thực phẩm chức năng."
  ],
  "checklist": [
    "Bảng Kiểm toán Rủi ro từng dòng nội dung (Câu gốc -> Mức độ Đỏ/Vàng -> Căn cứ quy định -> Câu đề xuất viết lại an toàn).",
    "Checklist hồ sơ pháp lý cần lưu trữ trước khi chạy chiến dịch (Công bố, Xác nhận nội dung QC, Hợp đồng KOL, Tài liệu chứng minh).",
    "Mẫu Điều khoản cam kết tuân thủ nội dung dành cho hợp đồng/brief gửi KOL/KOC.",
    "Xác nhận trạng thái cuối cùng (Đạt chuẩn phát hành / Cần sửa trước khi đăng)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
