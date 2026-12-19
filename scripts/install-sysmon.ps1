# Automated Sysmon Deployment Script for Windows Server
$SysmonDir = "C:\Sysmon"
New-Item -ItemType Directory -Force -Path $SysmonDir | Out-Null
Set-Location $SysmonDir

# Download Sysmon & SwiftOnSecurity Configuration
Invoke-WebRequest -Uri "https://sysinternals.com" -OutFile "Sysmon.zip"
Expand-Archive -Path "Sysmon.zip" -DestinationPath $SysmonDir -Force
Invoke-WebRequest -Uri "https://githubusercontent.com" -OutFile "sysmonconfig.xml"

# Install and Start Sysmon Service
.\Sysmon64.exe -accepteula -i sysmonconfig.xml
