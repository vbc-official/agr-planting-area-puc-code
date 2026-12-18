#!/usr/bin/env python3
"""Python runner and input validator for agr-planting-area-puc-code."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "379",
  "slug": "agr-planting-area-puc-code",
  "title": "Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu",
  "description": "Hướng dẫn chuẩn bị hồ sơ kỹ thuật, quy trình kiểm soát sinh vật gây hại, hệ thống sổ sách và đánh giá thực địa để xin cấp Mã số vùng trồng (PUC) và Mã số cơ sở đóng gói (PHC) phục vụ xuất khẩu sang Trung Quốc, Mỹ, EU, Úc, Nhật.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin vùng trồng",
      "detail": "Tên tổ chức/cá nhân đại diện, địa chỉ hành chính, diện tích tối thiểu theo yêu cầu (thường >= 10 ha cho vùng trồng tập trung), tọa độ GPS và danh sách hộ dân."
    },
    {
      "field": "Hồ sơ canh tác & sinh vật gây hại",
      "detail": "Nhật ký canh tác, danh sách thuốc BVTV sử dụng, bẫy bả và quy trình phòng trừ các đối tượng kiểm dịch thực vật (ruồi đục quả, rệp sáp, bọ trĩ...)."
    },
    {
      "field": "Thông tin cơ sở đóng gói",
      "detail": "Diện tích nhà xưởng, sơ đồ quy trình 1 chiều, thiết bị xử lý (vòi xịt áp lực cao, bể rửa, máy thổi khô, phòng lạnh), công suất đóng gói."
    },
    {
      "field": "Hợp đồng liên kết & ủy quyền",
      "detail": "Thỏa thuận liên kết giữa các hộ dân với HTX/doanh nghiệp đại diện đứng tên mã số và hợp đồng xuất khẩu dự kiến."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Rà soát điều kiện vùng trồng theo TCCS 774:2020/BVTV",
      "actions": [
        "Đảm bảo vùng trồng đồng nhất một loại cây trồng, diện tích tối thiểu đạt ngưỡng (thường từ 10 ha trở lên đối với cây ăn quả xuất khẩu, trừ trường hợp đặc thù theo Nghị định thư).",
        "Xác lập bản đồ ranh giới vùng trồng, tọa độ GPS chính xác và danh sách chi tiết từng hộ tham gia kèm diện tích, sản lượng dự kiến."
      ]
    },
    {
      "stepTitle": "Thiết lập hệ thống quản lý sinh vật gây hại và nhật ký điện tử/giấy",
      "actions": [
        "Triển khai treo bẫy dẫn dụ côn trùng (như bẫy ruồi đục quả), kiểm tra định kỳ và ghi chép mật độ sâu bệnh hại theo tuần/tháng.",
        "Áp dụng quy trình phòng trừ tổng hợp (IPM), đảm bảo không sử dụng hoạt chất cấm của nước nhập khẩu và lưu giữ đầy đủ nhật ký canh tác."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa cơ sở đóng gói theo TCCS 775:2020/BVTV",
      "actions": [
        "Thiết kế dây chuyền đóng gói theo nguyên tắc một chiều: khu tiếp nhận nguyên liệu -> làm sạch/loại bỏ côn trùng (xịt khí, rửa nước) -> phân loại -> đóng gói -> kho thành phẩm.",
        "Lắp đặt lưới chắn côn trùng tại cửa sổ/cửa ra vào, đèn bẫy côn trùng, rèm nhựa PVC và có khu vực cách ly riêng cho hàng không đạt."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ đề nghị cấp mã và tiếp đoàn kiểm tra",
      "actions": [
        "Nộp Tờ khai kỹ thuật và hồ sơ đề nghị cấp mã số tới Chi cục Trồng trọt và Bảo vệ thực vật tỉnh để thẩm định thực tế.",
        "Phối hợp kiểm tra thực địa cùng cán bộ kiểm dịch (và chuyên gia nước nhập khẩu trực tuyến/trực tiếp nếu Nghị định thư yêu cầu) để Cục BVTV gửi danh sách sang nước nhập khẩu phê duyệt."
      ]
    },
    {
      "stepTitle": "Quản lý sử dụng mã số và giám sát sau cấp mã",
      "actions": [
        "Thực hiện cân đối sản lượng xuất khẩu hàng năm khớp với năng lực thực tế của vùng trồng, chỉ cấp giấy ủy quyền sử dụng mã cho các lô hàng thu mua đúng từ vùng trồng đó.",
        "Thực hiện giám sát định kỳ theo yêu cầu của cơ quan chuyên môn để duy trì hiệu lực mã số, tuyệt đối không cho mượn hoặc bán mã số vùng trồng."
      ]
    }
  ],
  "rules": [
    "Sản lượng xuất khẩu tối đa trên một PUC = Diện tích được cấp mã (ha) x Năng suất bình quân thực tế (tấn/ha/năm). Xuất vượt ngưỡng này là dấu hiệu gian lận mã số.",
    "Cơ sở đóng gói xuất khẩu sang Trung Quốc bắt buộc tuân thủ quy trình làm sạch sinh vật gây hại (rệp sáp, ruồi đục quả, nấm bệnh) và lưu hồ sơ truy xuất tối thiểu 2 năm.",
    "Mỗi lô hàng xuất khẩu chỉ được sử dụng mã PUC khi có Văn bản ủy quyền hợp lệ từ chủ sở hữu mã số (nếu đơn vị xuất khẩu không phải chủ mã)."
  ],
  "pitfalls": [
    "Mua hàng trôi nổi bên ngoài rồi gắn mã số vùng trồng của mình để xuất khẩu, dẫn đến bị phát hiện gian lận sản lượng hoặc dính đối tượng kiểm dịch làm mất mã cả vùng.",
    "Cơ sở đóng gói không có lưới chắn côn trùng, nền xưởng đọng nước hoặc đi ngược chiều giữa khu nguyên liệu bẩn và khu thành phẩm sạch.",
    "Không ghi chép nhật ký bẫy bả côn trùng và nhật ký phun thuốc khiến đoàn kiểm tra của nước nhập khẩu đánh trượt ngay khi kiểm tra trực tuyến (video audit)."
  ],
  "checklist": [
    "Tờ khai kỹ thuật đề nghị cấp Mã số vùng trồng (PUC) và Cơ sở đóng gói (PHC)",
    "Danh sách hộ nông dân, bản đồ tọa độ GPS vùng trồng và quy trình kiểm soát sinh vật gây hại",
    "Sơ đồ mặt bằng quy trình đóng gói một chiều đạt chuẩn TCCS 775:2020/BVTV",
    "Mẫu sổ nhật ký giám sát bẫy bả và mẫu văn bản ủy quyền sử dụng mã số vùng trồng"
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
