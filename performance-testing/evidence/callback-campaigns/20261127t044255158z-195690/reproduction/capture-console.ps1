param([Parameter(Mandatory=$true)][string]$CommandFile, [switch]$Child)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class CallbackConsole {
    [StructLayout(LayoutKind.Sequential)] public struct Coord { public short X; public short Y; }
    [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)]
    public struct Font { public uint Size; public uint Index; public Coord Dimensions; public int Family; public int Weight; [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string Face; }
    [StructLayout(LayoutKind.Sequential)] public struct Rect { public int Left; public int Top; public int Right; public int Bottom; }
    [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
    [DllImport("kernel32.dll")] public static extern IntPtr GetStdHandle(int number);
    [DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint flags);
    [DllImport("kernel32.dll",CharSet=CharSet.Unicode)] public static extern bool SetCurrentConsoleFontEx(IntPtr handle, bool max, ref Font font);
    [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr handle, out Rect rect);
    [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr handle, IntPtr after, int x, int y, int w, int h, uint flags);
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr handle, IntPtr device, uint flags);
    [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr handle, uint message, IntPtr w, IntPtr l);
}
'@
[CallbackConsole]::SetProcessDPIAware() | Out-Null
$configuration = Get-Content -LiteralPath $CommandFile -Raw -Encoding UTF8 | ConvertFrom-Json
$readyPath = "$CommandFile.ready.json"
if ($Child) {
    $Host.UI.RawUI.WindowTitle = "k6 callback benchmark | pair $($configuration.pair) | $($configuration.label)"
    $font = New-Object CallbackConsole+Font
    $font.Size = [System.Runtime.InteropServices.Marshal]::SizeOf($font)
    $font.Face = 'Consolas'; $font.Dimensions.Y = 16; $font.Weight = 400; $font.Family = 54
    [CallbackConsole]::SetCurrentConsoleFontEx([CallbackConsole]::GetStdHandle(-11), $false, [ref]$font) | Out-Null
    [Console]::SetBufferSize(140, 5000)
    [Console]::SetWindowSize(140, [Math]::Min(55, [Console]::LargestWindowHeight - 2))
    [Console]::BackgroundColor = [ConsoleColor]::Black
    [Console]::ForegroundColor = [ConsoleColor]::Gray
    [Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
    $OutputEncoding = [Console]::OutputEncoding
    [Console]::Clear()
    Write-Host "Pair $($configuration.pair): $($configuration.label) - actual k6 execution" -ForegroundColor Cyan
    $writer = [System.IO.StreamWriter]::new($configuration.logPath, $false, [System.Text.UTF8Encoding]::new($false))
    $writer.AutoFlush = $true
    try {
        $ErrorActionPreference = 'Continue'
        $nativeArguments = @($configuration.arguments)
        & docker.exe @nativeArguments 2>&1 | ForEach-Object {
            $line = $_.ToString()
            [Console]::WriteLine($line)
            $writer.WriteLine($line)
        }
        $exitStatus = $LASTEXITCODE
        $ErrorActionPreference = 'Stop'
    } finally { $writer.Dispose() }
    Write-Host "k6 command completed; exit code: $exitStatus" -ForegroundColor Cyan
    @{ handle=[CallbackConsole]::GetConsoleWindow().ToInt64(); pid=$PID; code=$exitStatus; finishedAt=[DateTime]::UtcNow.ToString('o') } | ConvertTo-Json | Set-Content -LiteralPath $readyPath -Encoding UTF8
    while ($true) { Start-Sleep -Milliseconds 500 }
}

if (Test-Path -LiteralPath $readyPath) { throw 'A capture status file already exists; use a new run directory' }
$arguments = @('powershell.exe','-NoLogo','-NoProfile','-File',('"'+$PSCommandPath+'"'),'-CommandFile',('"'+$CommandFile+'"'),'-Child')
Start-Process -FilePath "$env:WINDIR\System32\conhost.exe" -ArgumentList $arguments -WindowStyle Normal | Out-Null
[CallbackConsole]::SetThreadExecutionState(2147483649) | Out-Null
$deadline = [DateTime]::UtcNow.AddMinutes(25)
while (-not (Test-Path -LiteralPath $readyPath)) {
    if ([DateTime]::UtcNow -gt $deadline) { throw 'Live k6 console did not finish within the capture deadline' }
    Start-Sleep -Milliseconds 500
}
$status = Get-Content -LiteralPath $readyPath -Raw | ConvertFrom-Json
$handle = [IntPtr]$status.handle
try {
    [CallbackConsole]::SetWindowPos($handle,[IntPtr]::Zero,20,20,0,0,0x0015) | Out-Null
    Start-Sleep -Milliseconds 500
    $rectangle = New-Object CallbackConsole+Rect
    [CallbackConsole]::GetWindowRect($handle,[ref]$rectangle) | Out-Null
    $bitmap = [System.Drawing.Bitmap]::new($rectangle.Right-$rectangle.Left,$rectangle.Bottom-$rectangle.Top)
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    try {
        $device = $graphics.GetHdc()
        try {
            if (-not [CallbackConsole]::PrintWindow($handle,$device,2)) { throw 'Actual console window capture failed' }
        } finally { $graphics.ReleaseHdc($device) }
        $bitmap.Save($configuration.screenshotPath,[System.Drawing.Imaging.ImageFormat]::Png)
    } finally { $graphics.Dispose(); $bitmap.Dispose() }
    @{ capture='live-console-after-command-exit'; code=$status.code; finishedAt=$status.finishedAt; capturedAt=[DateTime]::UtcNow.ToString('o'); screenshot=[System.IO.Path]::GetFileName($configuration.screenshotPath) } | ConvertTo-Json | Set-Content -LiteralPath $configuration.captureMetadataPath -Encoding UTF8
} finally {
    [CallbackConsole]::PostMessage($handle,0x0010,[IntPtr]::Zero,[IntPtr]::Zero) | Out-Null
    [CallbackConsole]::SetThreadExecutionState(2147483648) | Out-Null
}
Write-Output "Captured live k6 console: $($configuration.screenshotPath)"
exit $status.code
