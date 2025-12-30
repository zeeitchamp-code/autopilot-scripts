# ---- CHANGE THIS TAG ONLY ----
$GroupTag = "GWD-LT"

Set-ExecutionPolicy Bypass -Scope Process -Force

# Auto-accept the usual prompts (NuGet/PSGallery trust)
try { Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force | Out-Null } catch {}
try { Set-PSRepository -Name PSGallery -InstallationPolicy Trusted } catch {}

Install-Script Get-WindowsAutopilotInfo -Force
Get-WindowsAutopilotInfo -Online -GroupTag $GroupTag
