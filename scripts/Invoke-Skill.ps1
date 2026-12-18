<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-planting-area-puc-code.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-planting-area-puc-code'
)

$ErrorActionPreference = 'Stop'
$SkillId = '379'
$SkillSlug = 'agr-planting-area-puc-code'
$RepoUrl = 'https://github.com/vbc-official/agr-planting-area-puc-code.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin vùng trồng'; Detail = 'Tên tổ chức/cá nhân đại diện, địa chỉ hành chính, diện tích tối thiểu theo yêu cầu (thường >= 10 ha cho vùng trồng tập trung), tọa độ GPS và danh sách hộ dân.' },
    @{ Field = 'Hồ sơ canh tác & sinh vật gây hại'; Detail = 'Nhật ký canh tác, danh sách thuốc BVTV sử dụng, bẫy bả và quy trình phòng trừ các đối tượng kiểm dịch thực vật (ruồi đục quả, rệp sáp, bọ trĩ...).' },
    @{ Field = 'Thông tin cơ sở đóng gói'; Detail = 'Diện tích nhà xưởng, sơ đồ quy trình 1 chiều, thiết bị xử lý (vòi xịt áp lực cao, bể rửa, máy thổi khô, phòng lạnh), công suất đóng gói.' },
    @{ Field = 'Hợp đồng liên kết & ủy quyền'; Detail = 'Thỏa thuận liên kết giữa các hộ dân với HTX/doanh nghiệp đại diện đứng tên mã số và hợp đồng xuất khẩu dự kiến.' }
)
$Checklist = @(
    'Tờ khai kỹ thuật đề nghị cấp Mã số vùng trồng (PUC) và Cơ sở đóng gói (PHC)',
    'Danh sách hộ nông dân, bản đồ tọa độ GPS vùng trồng và quy trình kiểm soát sinh vật gây hại',
    'Sơ đồ mặt bằng quy trình đóng gói một chiều đạt chuẩn TCCS 775:2020/BVTV',
    'Mẫu sổ nhật ký giám sát bẫy bả và mẫu văn bản ủy quyền sử dụng mã số vùng trồng'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập hồ sơ cấp Mã số vùng trồng (PUC) và cơ sở đóng gói xuất khẩu'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
