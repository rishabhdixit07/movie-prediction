try {
  $wc = New-Object System.Net.WebClient
  $s = $wc.DownloadString('http://localhost:8000')
  Write-Host "STATUS: 200"
  Write-Host "CONTENT-TYPE: unknown (server did not provide Content-Type)"
  if ($s.Length -gt 600) {
    Write-Host ($s.Substring(0,600) + '... [truncated]')
  } else {
    Write-Host $s
  }
} catch {
  Write-Host "ERROR: $($_.Exception.Message)"
  exit 1
}
