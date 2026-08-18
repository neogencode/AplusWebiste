$bytes = [System.Text.Encoding]::UTF8.GetBytes("doctor@aplusclinic")
$sha256 = [System.Security.Cryptography.SHA256]::Create()
$hashBytes = $sha256.ComputeHash($bytes)
$hash = [System.BitConverter]::ToString($hashBytes).Replace("-", "").ToLower()
Write-Host "SHA256: $hash"
