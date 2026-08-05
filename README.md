# Ancodia.Revit.Template

A reusable Autodesk Revit add-in starter supporting Revit 2024–2027.

## Build targets

| Revit | Target framework |
| --- | --- |
| 2024 | `net48-windows` |
| 2025–2026 | `net8.0-windows` |
| 2027 | `net10.0-windows` |

Use `Debug-2024` through `Debug-2027` for local Revit debugging and the matching
Release configurations for packaging. `build-installer.bat` builds all four
versions and compiles the Inno Setup installer, using the version number from
`Ancodia.Revit.Template.versions.json`.

Shared UI/Revit libraries, licensing, and telemetry are intentionally not
included yet. They can be introduced once this solution grows to multiple
add-in projects with genuine reuse requirements.

## Using this as a project template

This repo is also a `dotnet new` template. Install it once from a local clone:

```
dotnet new install .
```

Then generate a new add-in from it (also discoverable by searching "revit-addin"
or "Revit Add-in" in Visual Studio 2026's Create a New Project dialog):

```
dotnet new revit-addin -n MyCompany.Revit.CoolAddin -o MyCompany.Revit.CoolAddin
```

This renames every project file, folder, namespace, and installer reference to
the name you pass via `-n`, and regenerates fresh GUIDs for the `.sln` project,
the `.addin` ClientIds, and the installer's AppId. The publisher name/URL
default to `ancodia`/`https://dregan.dev`; override them per-project with
`--CompanyName` / `--CompanyUrl`. The starting version written to
`<ProjectName>.versions.json` defaults to `0.0.0`; override it with
`--InitialVersion`.

After editing the template itself, reinstall it to pick up the changes:

```
dotnet new uninstall .
dotnet new install .
```

### Visual Studio 2026 template

Visual Studio 2026 can also use the classic project-template format. Build and install
the VS-specific ZIP from Windows PowerShell:

```powershell
.\build-visualstudio-template.ps1
```

Restart Visual Studio and search for `Revit Add-in (ancodia)`. The script installs the
ZIP under `Documents\Visual Studio 18\Templates\ProjectTemplates\Visual C#`.

## Creating an add-in command

Replace the sample implementation in `src/Command.cs`, update the class names in
`src/Ancodia.Revit.Template.addin`, and keep the ClientId values unique to the add-in.
WPF views can live below `src/Ancodia.Revit.Template.UI`.

## Versioning and packaging

Assembly versions are read from `Ancodia.Revit.Template.versions.json`. The installer places
each Release build into its Revit-specific add-in directory and excludes the
Revit API assemblies supplied by Autodesk.
