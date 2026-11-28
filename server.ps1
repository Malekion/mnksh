# Mnksh local host - serves this folder at http://localhost:8642 and opens the game.
# Close this window to stop the game server.
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 8642
$url  = "http://localhost:$port/"

function Open-Game {
    $edge   = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
                "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
    $chrome = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
                "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
                "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($chrome)   { Start-Process $chrome "--app=$url --start-maximized" }      # opens like an app window
    elseif ($edge) { Start-Process $edge   "--app=$url --start-maximized" }
    else           { Start-Process $url }
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($url)
try { $listener.Start() }
catch {
    # Already running (or port busy) - just open the game.
    Open-Game
    exit
}

$host.UI.RawUI.WindowTitle = "Mnksh server - close this window to stop"
Write-Host ""
Write-Host "  MNKSH is running at $url" -ForegroundColor Yellow
Write-Host "  Keep this window open while you play. Close it to stop." -ForegroundColor Gray
Write-Host ""
Open-Game

$types = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript'; '.css'='text/css';
            '.png'='image/png'; '.jpg'='image/jpeg'; '.svg'='image/svg+xml'; '.ico'='image/x-icon';
            '.mp3'='audio/mpeg'; '.wav'='audio/wav'; '.json'='application/json' }
$rootFull = [IO.Path]::GetFullPath($root)

while ($listener.IsListening) {
    try {
        $ctx  = $listener.GetContext()
        $rel  = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
        if ($rel -eq '') { $rel = 'index.html' }
        $file = [IO.Path]::GetFullPath((Join-Path $rootFull $rel))
        $res  = $ctx.Response
        if ($file.StartsWith($rootFull, [StringComparison]::OrdinalIgnoreCase) -and (Test-Path $file -PathType Leaf)) {
            $bytes = [IO.File]::ReadAllBytes($file)
            $ext = [IO.Path]::GetExtension($file).ToLower()
            $res.ContentType = if ($types.ContainsKey($ext)) { $types[$ext] } else { 'application/octet-stream' }
            $res.Headers.Add('Cache-Control', 'no-cache')
            $res.ContentLength64 = $bytes.Length
            $res.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $res.StatusCode = 404
        }
        $res.OutputStream.Close()
    } catch { }
}
