param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "Universal-Retro-Modern-Suite" }
New-Item -ItemType Directory -Path "$TargetDrive\MiSTer_Scripts", "$TargetDrive\Handhelds_PortMaster", "$TargetDrive\Quest_VR" -Force | Out-Null
foreach ($x in @(
    @{ R = "theypsilon/Update_All_MiSTer"; P = "update_all\.sh$"; D = "$TargetDrive\MiSTer_Scripts" },
    @{ R = "PortsMaster/PortMaster-GUI"; P = "Install\.PortMaster\.sh$"; D = "$TargetDrive\Handhelds_PortMaster" },
    @{ R = "threethan/LightningLauncher"; P = "LightningLauncher.*\.apk$"; D = "$TargetDrive\Quest_VR" }
)) {
    $rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/" + $x.R + "/releases/latest") -Headers $headers
    $a = $rel.assets | Where-Object { $_.name -match $x.P } | Select-Object -First 1
    if ($a) { curl.exe -sL $a.browser_download_url -o (Join-Path $x.D $a.name) }
}
Write-Host "[1-UP] Native MiSTer, Handheld & VR tools staged on $TargetDrive!" -ForegroundColor Green

