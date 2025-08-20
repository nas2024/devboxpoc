# Install Chocolatey
Set-ExecutionPolicy Bypass -Scope Process -Force
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Refresh environment variables
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Install software using Chocolatey
choco install visualstudio2022enterprise --package-parameters="--add Microsoft.VisualStudio.Workload.Azure --add Microsoft.VisualStudio.Workload.Data --add Microsoft.VisualStudio.Workload.NetWeb --add Microsoft.VisualStudio.Workload.NetCrossPlat --add Microsoft.VisualStudio.Workload.ManagedDesktop --add Microsoft.VisualStudio.Workload.Node --add Microsoft.VisualStudio.Workload.Python --add Microsoft.VisualStudio.Workload.Universal --add Microsoft.VisualStudio.Workload.VisualStudioExtension --includeRecommended --includeOptional" -y
choco install vscode -y
choco install git -y
choco install gh -y
choco install azure-cli -y
choco install azure-dev-cli -y
choco install nodejs-lts -y
choco install dotnet-8.0-sdk -y
choco install python -y
choco install docker-desktop -y
choco install terraform -y

# Wait for installations to complete
Start-Sleep -Seconds 300

# Configure Git
git config --global user.name "DevBox User"
git config --global user.email "devbox@jdcp.com"

# Clone repository
$repoPath = "C:\Source\DevBox_PoC"
New-Item -ItemType Directory -Path $repoPath -Force
Set-Location $repoPath
git clone https://dev.azure.com/JDCP/Cloud%20Operations/_git/DevBox_PoC .

# Install VS Code extensions
code --install-extension ms-dotnettools.csharp
code --install-extension ms-vscode.PowerShell
code --install-extension ms-azuretools.vscode-azurefunctions
code --install-extension ms-vscode.vscode-node-azure-pack
code --install-extension HashiCorp.terraform

Write-Host "All software installed successfully!"