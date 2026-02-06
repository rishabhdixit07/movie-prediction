$cwd = 'C:\Users\HP\OneDrive\Desktop\movie prediction'
Set-Location $cwd
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add('http://localhost:8000/')
$listener.Start()
Write-Host "Serving on http://localhost:8000 (Press Ctrl+C to stop)"
while ($listener.IsListening) {
  try {
    $context = $listener.GetContext()
    $path = $context.Request.Url.AbsolutePath.TrimStart('/')
    if ($path -eq '') { $path = 'index.html' }
    $file = Join-Path $PWD.Path $path
    if (Test-Path $file) {
      $bytes = [System.IO.File]::ReadAllBytes($file)
      $context.Response.ContentLength64 = $bytes.Length
      $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $context.Response.StatusCode = 404
      $msg = [System.Text.Encoding]::UTF8.GetBytes('Not found')
      $context.Response.ContentLength64 = $msg.Length
      $context.Response.OutputStream.Write($msg,0,$msg.Length)
    }
    $context.Response.OutputStream.Close()
  } catch {
    # ignore individual request errors
  }
}
