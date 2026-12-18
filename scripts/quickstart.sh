#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="175"
SKILL_SLUG="mkt-ad-law2026-content-auditor"
REPO_URL="https://github.com/vbc-official/mkt-ad-law2026-content-auditor.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Nội dung cần rà soát" "Toàn văn bài viết, kịch bản video/livestream, nội dung landing page hoặc bài đăng dự kiến của KOL/KOC."
  printf '  - %s: %s\n' "Nhóm sản phẩm/dịch vụ" "Sản phẩm thông thường hay nhóm hàng hóa, dịch vụ đặc biệt (mỹ phẩm, thực phẩm bảo vệ sức khỏe, khám chữa bệnh, sữa, phân bón, tài chính)."
  printf '  - %s: %s\n' "Hồ sơ pháp lý đi kèm (nếu có)" "Giấy tiếp nhận đăng ký bản công bố sản phẩm, Giấy xác nhận nội dung quảng cáo, tài liệu chứng minh giải thưởng/số 1."
  printf '  - %s: %s\n' "Kênh phát hành & Hình thức hợp tác" "Facebook/TikTok/Website/Báo chí; tự chạy hay thuê KOL/KOC (có trả phí/tặng sản phẩm)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng Kiểm toán Rủi ro từng dòng nội dung (Câu gốc -> Mức độ Đỏ/Vàng -> Căn cứ quy định -> Câu đề xuất viết lại an toàn)."
  printf '%s\n' "2. [ ] Checklist hồ sơ pháp lý cần lưu trữ trước khi chạy chiến dịch (Công bố, Xác nhận nội dung QC, Hợp đồng KOL, Tài liệu chứng minh)."
  printf '%s\n' "3. [ ] Mẫu Điều khoản cam kết tuân thủ nội dung dành cho hợp đồng/brief gửi KOL/KOC."
  printf '%s\n' "4. [ ] Xác nhận trạng thái cuối cùng (Đạt chuẩn phát hành / Cần sửa trước khi đăng)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
