import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
