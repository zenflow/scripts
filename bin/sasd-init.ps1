param([string]$Name = $(Read-Host 'Project name'))
$ErrorActionPreference = 'Stop'

if (-not $Name) { throw 'Project name is required.' }
if (Test-Path $Name) { throw "'$Name' already exists." }

New-Item -ItemType Directory $Name | Out-Null
Set-Location $Name
git init
if ($LASTEXITCODE) { throw 'git init failed.' }

npx -y skills add zenflow/spec-as-source-development --skill spec-as-source-development -y
if ($LASTEXITCODE) { throw 'Installing spec-as-source-development failed.' }
npx -y skills add DietrichGebert/ponytail --skill ponytail -y
if ($LASTEXITCODE) { throw 'Installing ponytail failed.' }

Invoke-WebRequest https://raw.githubusercontent.com/zenflow/spec-as-source-development/main/examples/AGENTS.md -OutFile AGENTS.md

@"
# $Name

<insert project description here>

## Features

- 
"@ | Set-Content README.md

code .
