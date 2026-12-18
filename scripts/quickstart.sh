#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="379"
SKILL_SLUG="agr-planting-area-puc-code"
REPO_URL="https://github.com/vbc-official/agr-planting-area-puc-code.git"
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
  printf '  - %s: %s\n' "Thông tin vùng trồng" "Tên tổ chức/cá nhân đại diện, địa chỉ hành chính, diện tích tối thiểu theo yêu cầu (thường >= 10 ha cho vùng trồng tập trung), tọa độ GPS và danh sách hộ dân."
  printf '  - %s: %s\n' "Hồ sơ canh tác & sinh vật gây hại" "Nhật ký canh tác, danh sách thuốc BVTV sử dụng, bẫy bả và quy trình phòng trừ các đối tượng kiểm dịch thực vật (ruồi đục quả, rệp sáp, bọ trĩ...)."
  printf '  - %s: %s\n' "Thông tin cơ sở đóng gói" "Diện tích nhà xưởng, sơ đồ quy trình 1 chiều, thiết bị xử lý (vòi xịt áp lực cao, bể rửa, máy thổi khô, phòng lạnh), công suất đóng gói."
  printf '  - %s: %s\n' "Hợp đồng liên kết & ủy quyền" "Thỏa thuận liên kết giữa các hộ dân với HTX/doanh nghiệp đại diện đứng tên mã số và hợp đồng xuất khẩu dự kiến."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Tờ khai kỹ thuật đề nghị cấp Mã số vùng trồng (PUC) và Cơ sở đóng gói (PHC)"
  printf '%s\n' "2. [ ] Danh sách hộ nông dân, bản đồ tọa độ GPS vùng trồng và quy trình kiểm soát sinh vật gây hại"
  printf '%s\n' "3. [ ] Sơ đồ mặt bằng quy trình đóng gói một chiều đạt chuẩn TCCS 775:2020/BVTV"
  printf '%s\n' "4. [ ] Mẫu sổ nhật ký giám sát bẫy bả và mẫu văn bản ủy quyền sử dụng mã số vùng trồng"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Rà soát điều kiện vùng trồng theo TCCS 774:2020/BVTV"
  printf '   - %s\n' "Đảm bảo vùng trồng đồng nhất một loại cây trồng, diện tích tối thiểu đạt ngưỡng (thường từ 10 ha trở lên đối với cây ăn quả xuất khẩu, trừ trường hợp đặc thù theo Nghị định thư)."
  printf '   - %s\n' "Xác lập bản đồ ranh giới vùng trồng, tọa độ GPS chính xác và danh sách chi tiết từng hộ tham gia kèm diện tích, sản lượng dự kiến."
  printf '%s\n' "2. Thiết lập hệ thống quản lý sinh vật gây hại và nhật ký điện tử/giấy"
  printf '   - %s\n' "Triển khai treo bẫy dẫn dụ côn trùng (như bẫy ruồi đục quả), kiểm tra định kỳ và ghi chép mật độ sâu bệnh hại theo tuần/tháng."
  printf '   - %s\n' "Áp dụng quy trình phòng trừ tổng hợp (IPM), đảm bảo không sử dụng hoạt chất cấm của nước nhập khẩu và lưu giữ đầy đủ nhật ký canh tác."
  printf '%s\n' "3. Chuẩn hóa cơ sở đóng gói theo TCCS 775:2020/BVTV"
  printf '   - %s\n' "Thiết kế dây chuyền đóng gói theo nguyên tắc một chiều: khu tiếp nhận nguyên liệu -> làm sạch/loại bỏ côn trùng (xịt khí, rửa nước) -> phân loại -> đóng gói -> kho thành phẩm."
  printf '   - %s\n' "Lắp đặt lưới chắn côn trùng tại cửa sổ/cửa ra vào, đèn bẫy côn trùng, rèm nhựa PVC và có khu vực cách ly riêng cho hàng không đạt."
  printf '%s\n' "4. Nộp hồ sơ đề nghị cấp mã và tiếp đoàn kiểm tra"
  printf '   - %s\n' "Nộp Tờ khai kỹ thuật và hồ sơ đề nghị cấp mã số tới Chi cục Trồng trọt và Bảo vệ thực vật tỉnh để thẩm định thực tế."
  printf '   - %s\n' "Phối hợp kiểm tra thực địa cùng cán bộ kiểm dịch (và chuyên gia nước nhập khẩu trực tuyến/trực tiếp nếu Nghị định thư yêu cầu) để Cục BVTV gửi danh sách sang nước nhập khẩu phê duyệt."
  printf '%s\n' "5. Quản lý sử dụng mã số và giám sát sau cấp mã"
  printf '   - %s\n' "Thực hiện cân đối sản lượng xuất khẩu hàng năm khớp với năng lực thực tế của vùng trồng, chỉ cấp giấy ủy quyền sử dụng mã cho các lô hàng thu mua đúng từ vùng trồng đó."
  printf '   - %s\n' "Thực hiện giám sát định kỳ theo yêu cầu của cơ quan chuyên môn để duy trì hiệu lực mã số, tuyệt đối không cho mượn hoặc bán mã số vùng trồng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Sản lượng xuất khẩu tối đa trên một PUC = Diện tích được cấp mã (ha) x Năng suất bình quân thực tế (tấn/ha/năm). Xuất vượt ngưỡng này là dấu hiệu gian lận mã số."
  printf '  * %s\n' "Cơ sở đóng gói xuất khẩu sang Trung Quốc bắt buộc tuân thủ quy trình làm sạch sinh vật gây hại (rệp sáp, ruồi đục quả, nấm bệnh) và lưu hồ sơ truy xuất tối thiểu 2 năm."
  printf '  * %s\n' "Mỗi lô hàng xuất khẩu chỉ được sử dụng mã PUC khi có Văn bản ủy quyền hợp lệ từ chủ sở hữu mã số (nếu đơn vị xuất khẩu không phải chủ mã)."
    ;;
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
