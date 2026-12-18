[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$target = 'C:\Program Files\WinRAR'
$files = @('winrar.lng', 'rarext.lng', 'rar.lng', 'uninstall.lng')
$logPath = Join-Path $PSScriptRoot '安装结果.txt'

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

    if (-not (Test-Path -LiteralPath (Join-Path $target 'WinRAR.exe'))) {
        throw '未找到 C:\Program Files\WinRAR\WinRAR.exe，无法安装。'
    }

    $lines = @(
        'WinRAR 7.30 简体中文语言包 - 安装结果',
        ('时间：' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')),
        ('账户：' + $identity.Name)
    )

    foreach ($name in $files) {
        $src = Join-Path $PSScriptRoot $name
        $dst = Join-Path $target $name
        if (-not (Test-Path -LiteralPath $src)) { throw "语言包文件缺失：$src" }
        Copy-Item -LiteralPath $src -Destination $dst -Force
        $srcHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $src).Hash
        $dstHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $dst).Hash
        if ($srcHash -ne $dstHash) { throw "复制后校验失败：$name" }
        $lines += "OK  $name  SHA256=$dstHash"
    }

    $lines += '安装成功。请退出并重新打开 WinRAR；如右键菜单未更新，请重启资源管理器或注销后重新登录。'
    Write-Result $lines
    Write-Host '汉化安装成功。请重新打开 WinRAR 查看中文界面。'
    exit 0
} catch {
    $message = '安装失败：' + $_.Exception.Message
    Write-Result @($message)
    Write-Host $message
    exit 1
}
