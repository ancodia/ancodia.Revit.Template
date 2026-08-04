# ancodia.Revit.Template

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
`ancodia.Revit.Template.versions.json`.

Shared UI/Revit libraries, licensing, and telemetry are intentionally not
included yet. They can be introduced once this solution grows to multiple
add-in projects with genuine reuse requirements.

## Creating an add-in command

Replace the sample implementation in `src/Command.cs`, update the class names in
`src/ancodia.Revit.Template.addin`, and keep the ClientId values unique to the add-in.
WPF views can live below `src/Ancodia.Revit.Template.UI`.

## Versioning and packaging

Assembly versions are read from `ancodia.Revit.Template.versions.json`. The installer places
each Release build into its Revit-specific add-in directory and excludes the
Revit API assemblies supplied by Autodesk.
