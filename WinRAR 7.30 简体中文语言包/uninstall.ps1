[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$target = 'C:\Program Files\WinRAR'
$files = @('winrar.lng', 'rarext.lng', 'rar.lng', 'uninstall.lng')
$logPath = Join-Path $PSScriptRoot '卸载结果.txt'

function Write-Result([string[]]$Lines) {
    try {
        [System.IO.File]::WriteAllLines($logPath, $Lines, (New-Object System.Text.UTF8Encoding($true)))
    } catch { }
}

try {
    $identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object System.Security.Principal.WindowsPrincipal($identity)

    if (-not $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)) {
        Write-Host '正在请求管理员权限，请在弹出的 Windows 提示中点击“是”……'
        $arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + $PSCommandPath + '"'
        $elevated = Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList $arguments -PassThru -Wait
        exit $elevated.ExitCode
    }

    $lines = @(
        'WinRAR 7.30 简体中文语言包 - 卸载结果',
        ('时间：' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')),
        ('账户：' + $identity.Name)
    )

    foreach ($name in $files) {
        $dst = Join-Path $target $name
        $packFile = Join-Path $PSScriptRoot $name
        if (-not (Test-Path -LiteralPath $dst)) {
            $lines += "SKIP  $name（不存在）"
            continue
        }
        $packHash = if (Test-Path -LiteralPath $packFile) { (Get-FileHash -Algorithm SHA256 -LiteralPath $packFile).Hash } else { '' }
        $dstHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $dst).Hash
        if ($packHash -and ($packHash -ne $dstHash)) {
            $lines += "KEEP  $name（哈希与语言包不同，可能被其他程序替换，未删除）"
            continue
        }
        Remove-Item -LiteralPath $dst -Force
        $lines += "REMOVED  $name"
    }

    # 把此前由汉化改名的五个默认压缩配置恢复为原来的英文默认名。
    # 如果名称已被用户改过，则保留不动。
    $profiles = @{
        0 = @('默认配置', 'Default Profile')
        1 = @('创建电子邮件附件', 'Create e-mail attachment')
        2 = @('备份所选文件', 'Backup selected files')
        3 = @('创建 10 MB 分卷', 'Create 10 MB volumes')
        4 = @('ZIP 压缩包（低压缩率）', 'ZIP archive (low compression)')
    }
    foreach ($i in 0..4) {
        $key = 'HKCU:\Software\WinRAR\Profiles\' + $i
        if (Test-Path -LiteralPath $key) {
            $current = (Get-ItemProperty -LiteralPath $key).Name
            if ($current -ceq $profiles[$i][0]) {
                Set-ItemProperty -LiteralPath $key -Name Name -Value $profiles[$i][1]
                $lines += "RESTORED  profile $i -> $($profiles[$i][1])"
            }
        }
    }

    $lines += '卸载完成：WinRAR 界面将恢复英文原版。请退出并重新打开 WinRAR；如右键菜单未更新，请重启资源管理器或注销后重新登录。'
    Write-Result $lines
    Write-Host '汉化已卸载，WinRAR 界面已恢复英文原版。'
    exit 0
} catch {
    $message = '卸载失败：' + $_.Exception.Message
    Write-Result @($message)
    Write-Host $message
    exit 1
}
