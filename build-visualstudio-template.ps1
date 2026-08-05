$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$packageRoot = Join-Path $repoRoot 'artifacts\visualstudio-template'
$stageRoot = Join-Path $packageRoot 'RevitAddinTemplate'
$zipPath = Join-Path $packageRoot 'RevitAddinTemplate.zip'

if (Test-Path $packageRoot) {
    Remove-Item $packageRoot -Recurse -Force
}
New-Item $stageRoot -ItemType Directory -Force | Out-Null

$excludedDirectories = @('.git', '.vs', '.template.config', 'bin', 'obj', 'output', 'staging', 'artifacts', 'packages')
$sourceFiles = Get-ChildItem $repoRoot -File -Recurse | Where-Object {
    $relative = $_.FullName.Substring($repoRoot.Length + 1)
    $parts = $relative -split '[\\/]'
    ($parts | Where-Object { $excludedDirectories -contains $_ }).Count -eq 0 -and
    $_.Name -ne 'build-visualstudio-template.ps1'
}

function Convert-TemplateText([string] $text) {
    $text = $text.Replace('Ancodia.Revit.Template', '$safeprojectname$')
    $text = $text.Replace('ancodia.Revit.Template', '$safeprojectname$')
    return $text
}

$projectItems = [System.Collections.Generic.List[string]]::new()
foreach ($sourceFile in $sourceFiles) {
    $relative = $sourceFile.FullName.Substring($repoRoot.Length + 1).Replace('/', '\')
    $targetRelative = $relative.Replace('Ancodia.Revit.Template', '$safeprojectname$').Replace('ancodia.Revit.Template', '$safeprojectname$')
    if ($targetRelative -eq '$safeprojectname$.csproj') {
        $targetRelative = 'Template.csproj'
    }
    $targetPath = Join-Path $stageRoot $targetRelative
    $targetDirectory = Split-Path $targetPath -Parent
    New-Item $targetDirectory -ItemType Directory -Force | Out-Null

    $textExtensions = @('.bat', '.cs', '.csproj', '.iss', '.json', '.props', '.targets', '.xaml', '.xml', '.sln', '.md')
    if ($textExtensions -contains $sourceFile.Extension.ToLowerInvariant()) {
        $content = [System.IO.File]::ReadAllText($sourceFile.FullName)
        [System.IO.File]::WriteAllText($targetPath, (Convert-TemplateText $content), [System.Text.UTF8Encoding]::new($false))
    } else {
        Copy-Item $sourceFile.FullName $targetPath
    }

    if ($targetRelative -ne '$safeprojectname$.sln' -and $targetRelative -ne 'Template.csproj') {
        $escapedSource = [System.Security.SecurityElement]::Escape($targetRelative)
        $escapedTarget = [System.Security.SecurityElement]::Escape($targetRelative)
        $projectItems.Add(('    <ProjectItem ReplaceParameters="true" TargetFileName="{0}">{1}</ProjectItem>' -f $escapedTarget, $escapedSource))
    }
}

$projectItemXml = $projectItems -join [Environment]::NewLine
$vstemplate = @"
<?xml version="1.0" encoding="utf-8"?>
<VSTemplate Version="3.0.0" Type="Project" xmlns="http://schemas.microsoft.com/developer/vstemplate/2005">
  <TemplateData>
    <Name>Revit Add-in (ancodia)</Name>
    <Description>Creates a Revit add-in project with WPF support for Revit 2024-2027.</Description>
    <ProjectType>CSharp</ProjectType>
    <SortOrder>100</SortOrder>
    <CreateNewFolder>true</CreateNewFolder>
    <DefaultName>MyRevitAddin</DefaultName>
    <ProvideDefaultName>true</ProvideDefaultName>
    <LocationField>Enabled</LocationField>
    <EnableLocationBrowseButton>true</EnableLocationBrowseButton>
    <LanguageTag>C#</LanguageTag>
    <ProjectTypeTag>Revit</ProjectTypeTag>
  </TemplateData>
  <TemplateContent>
    <Project File="Template.csproj" TargetFileName="`$safeprojectname`.csproj" ReplaceParameters="true">
$projectItemXml
    </Project>
  </TemplateContent>
</VSTemplate>
"@
[System.IO.File]::WriteAllText((Join-Path $stageRoot 'RevitAddinTemplate.vstemplate'), $vstemplate.TrimStart(), [System.Text.UTF8Encoding]::new($false))

Compress-Archive -Path (Join-Path $stageRoot '*') -DestinationPath $zipPath -CompressionLevel Optimal

$userTemplateDirectory = Join-Path $env:USERPROFILE 'Documents\Visual Studio 18\Templates\ProjectTemplates\Visual C#'
New-Item $userTemplateDirectory -ItemType Directory -Force | Out-Null
Copy-Item $zipPath (Join-Path $userTemplateDirectory 'RevitAddinTemplate.zip') -Force

Write-Host "Created: $zipPath"
Write-Host "Installed to: $userTemplateDirectory\RevitAddinTemplate.zip"
