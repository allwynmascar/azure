$filePath = "C:\ProgramData\Cloudflare\mdm.xml"

$xmlContent = @"
<dict>
  <key>organization</key>
  <string>akmlab</string>
</dict>
"@

$directory = Split-Path $filePath -Parent
if (-not (Test-Path $directory)) {
    New-Item -ItemType Directory -Path $directory | Out-Null
}

$xmlContent | Out-File -Encoding UTF8 -FilePath $filePath
Write-Host "mdm.xml created at: $filePath"