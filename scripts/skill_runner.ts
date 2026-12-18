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
