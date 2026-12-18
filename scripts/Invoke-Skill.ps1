<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-ad-law2026-content-auditor.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-ad-law2026-content-auditor'
)

$ErrorActionPreference = 'Stop'
$SkillId = '175'
$SkillSlug = 'mkt-ad-law2026-content-auditor'
$RepoUrl = 'https://github.com/vbc-official/mkt-ad-law2026-content-auditor.git'

$RequiredInputs = @(
    @{ Field = 'Nội dung cần rà soát'; Detail = 'Toàn văn bài viết, kịch bản video/livestream, nội dung landing page hoặc bài đăng dự kiến của KOL/KOC.' },
    @{ Field = 'Nhóm sản phẩm/dịch vụ'; Detail = 'Sản phẩm thông thường hay nhóm hàng hóa, dịch vụ đặc biệt (mỹ phẩm, thực phẩm bảo vệ sức khỏe, khám chữa bệnh, sữa, phân bón, tài chính).' },
    @{ Field = 'Hồ sơ pháp lý đi kèm (nếu có)'; Detail = 'Giấy tiếp nhận đăng ký bản công bố sản phẩm, Giấy xác nhận nội dung quảng cáo, tài liệu chứng minh giải thưởng/số 1.' },
    @{ Field = 'Kênh phát hành & Hình thức hợp tác'; Detail = 'Facebook/TikTok/Website/Báo chí; tự chạy hay thuê KOL/KOC (có trả phí/tặng sản phẩm).' }
)
$Checklist = @(
    'Bảng Kiểm toán Rủi ro từng dòng nội dung (Câu gốc -> Mức độ Đỏ/Vàng -> Căn cứ quy định -> Câu đề xuất viết lại an toàn).',
    'Checklist hồ sơ pháp lý cần lưu trữ trước khi chạy chiến dịch (Công bố, Xác nhận nội dung QC, Hợp đồng KOL, Tài liệu chứng minh).',
    'Mẫu Điều khoản cam kết tuân thủ nội dung dành cho hợp đồng/brief gửi KOL/KOC.',
    'Xác nhận trạng thái cuối cùng (Đạt chuẩn phát hành / Cần sửa trước khi đăng).'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại Nhóm hàng hóa & Kiểm tra Điều kiện tiên quyết'; Actions = @('Xác định sản phẩm có thuộc danh mục sản phẩm, hàng hóa, dịch vụ đặc biệt bắt buộc phải có Giấy xác nhận nội dung quảng cáo của cơ quan có thẩm quyền trước khi chạy hay không.', 'Kiểm tra xem nội dung quảng cáo có vượt quá công dụng đã ghi trong bản công bố/hồ sơ cấp phép hay không.') },
    @{ Step = 'Rà soát Từ ngữ Cấm và Tuyên bố Tuyệt đối không có căn cứ'; Actions = @('Quét các từ khóa rủi ro cao: ''nhất'', ''duy nhất'', ''tốt nhất'', ''số 1'' (khi không có tài liệu hợp pháp chứng minh theo quy định).', 'Với thực phẩm bảo vệ sức khỏe/mỹ phẩm: quét và loại bỏ ngay các từ gây hiểu nhầm như thuốc chữa bệnh (''điều trị'', ''chữa khỏi'', ''dứt điểm'', ''đặc trị'', ''cam kết khỏi 100%''); kiểm tra câu khuyến cáo bắt buộc (''Thực phẩm này không phải là thuốc và không có tác dụng thay thế thuốc chữa bệnh'').') },
    @{ Step = 'Kiểm tra Nghĩa vụ Người chuyển tải quảng cáo (KOL/KOC) theo Luật 75/2025/QH15'; Actions = @('Kiểm tra dấu hiệu nhận biết quảng cáo rõ ràng: bài đăng/video hợp tác có gắn nhãn hoặc thông báo rõ đây là nội dung quảng cáo/tài trợ để không gây nhầm lẫn với chia sẻ trải nghiệm tự nhiên.', 'Đảm bảo KOL đã được cung cấp tài liệu pháp lý sản phẩm và chỉ phát ngôn dựa trên tài liệu đã kiểm chứng hoặc trải nghiệm sử dụng thực tế (không đọc kịch bản thổi phồng sai sự thật).') },
    @{ Step = 'Kiểm tra Quy định Quảng cáo trên Mạng và Bảo vệ người dùng'; Actions = @('Kiểm tra tính năng tắt/đóng quảng cáo (nút X rõ ràng, không tạo nút tắt giả, không che khuất nội dung chính quá thời gian quy định đối với quảng cáo không ở vùng cố định).', 'Rà soát việc sử dụng hình ảnh, tên tuổi cá nhân, bác sĩ, đơn vị y tế hoặc thư cảm ơn của người bệnh (cấm dùng hình ảnh bác sĩ, nhân viên y tế, thư cảm ơn để quảng cáo thực phẩm chức năng/thuốc theo quy định hiện hành).') },
    @{ Step = 'Xuất Báo cáo Rủi ro (Đỏ/Vàng/Xanh) và Đề xuất Câu chữ thay thế'; Actions = @('Liệt kê từng câu/đoạn vi phạm kèm Mức độ rủi ro (Đỏ: Cấm tuyệt đối/Phạt nặng; Vàng: Cần bổ sung tài liệu chứng minh hoặc điều chỉnh ngữ cảnh; Xanh: An toàn).', 'Cung cấp ngay phương án viết lại (Safe Rewrite) giữ được sức thuyết phục bán hàng mà vẫn tuân thủ đúng luật.') }
)
$Rules = @(
    'Quy tắc Chuyển đổi An toàn Ngôn từ: Thay ''Chữa dứt điểm/Đặc trị'' -> ''Hỗ trợ giảm các triệu chứng / Hỗ trợ cải thiện''; Thay ''Tốt nhất/Số 1'' -> ''Được nhiều khách hàng tin dùng / Nổi bật trong phân khúc'' (trừ khi có chứng nhận hợp pháp còn hiệu lực).',
    'Nguyên tắc 3 Đủ của KOL theo Luật Quảng cáo 2026: (1) Đủ thông tin kiểm chứng sản phẩm trước khi nhận job, (2) Đủ dấu hiệu nhận biết nội dung quảng cáo công khai, (3) Đủ trung thực theo đúng công dụng được cấp phép.',
    'Quy tắc Minh bạch Khuyến cáo: Câu khuyến cáo bắt buộc trên video/hình ảnh/âm thanh phải đọc rõ ràng hoặc hiển thị đủ cỡ chữ, độ tương phản dễ đọc.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Rà soát nội dung truyền thông và KOL theo Luật Quảng cáo 75/2025/QH15'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
