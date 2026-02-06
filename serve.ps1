$folder = "C:\Users\HP\OneDrive\Desktop\movie prediction"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8000/")
$listener.Start()
Write-Host "Serving $folder at http://localhost:8000/"
while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    try {
        $req = $ctx.Request
        $path = $req.Url.AbsolutePath.TrimStart('/')
        if ([string]::IsNullOrEmpty($path)) { $path = 'sha.html' }
        $file = Join-Path $folder $path
        if (Test-Path $file) {
            $bytes = [System.IO.File]::ReadAllBytes($file)
            $ctx.Response.ContentLength64 = $bytes.Length
            $ext = [System.IO.Path]::GetExtension($file).ToLower()
            switch ($ext) {
                '.html' { $ctx.Response.ContentType = 'text/html' }
                '.css' { $ctx.Response.ContentType = 'text/css' }
                '.js' { $ctx.Response.ContentType = 'application/javascript' }
                '.png' { $ctx.Response.ContentType = 'image/png' }
                '.jpg' { $ctx.Response.ContentType = 'image/jpeg' }
                default { $ctx.Response.ContentType = 'application/octet-stream' }
            }
            $ctx.Response.OutputStream.Write($bytes,0,$bytes.Length)
        } else {
            $ctx.Response.StatusCode = 404
            $resp = [System.Text.Encoding]::UTF8.GetBytes('404 - Not Found')
            $ctx.Response.ContentLength64 = $resp.Length
            $ctx.Response.OutputStream.Write($resp,0,$resp.Length)
        }
    } catch { }
    finally { $ctx.Response.Close() }
}
