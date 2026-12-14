# TalkDSL MAUI Migration Report — TabbedPageSVGIcons

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons-TalkDSL`
- **Entry MVU class:** `TabbedPageSVGIconsApp`
- **Project manifest:** `TabbedPageSVGIconsProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **1**
- State properties migrated: **2**
- Commands migrated: **0**
- Widgets mapped: **0**
- Diagnostics: **1** gap(s), **1** warning(s), **3** info
- Style catalog: **52** resource value(s), **56** style(s)
- Resources resolved: **12**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `IconCanvas`
- Resolved `IconPreview`
- Resolved `Caption`
- Resolved `Code`
- Resolved `Hint`
- Resolved `HintLabel`

## Migration Gaps (Manual Follow-up Required)

Per-gap files: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons-TalkDSL/MigrationGaps`

### [ContentPage] (`MainPage.xaml:31`)

MAUI control <ContentPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label.
_Replace with a custom View subclass or compose using built-in TalkDSL widgets._

**Category:** `Other`

**Suggested Smalltalk**

```smalltalk
"TODO migration gap: ContentPage"
"MAUI control <ContentPage> does not have a direct built-in TalkDSL widget in MVP; emitted a placeholder Label."
^ model
```

**Host / emitter notes**

Replace with a custom View subclass or compose using built-in TalkDSL widgets.

**Agent prompt**

```
TalkDSL MAUI migration gap (Other).
Source: MainPage.xaml:31
MAUI type: ContentPage on <View>
Suggested message: #todoGap
Implement the suggested Smalltalk in Shared/*.st update:model: / view:dispatch:, and any host or Platforms/*.st notes in the MigrationGaps/*.md file. Prefer declarative widget props over custom native code when possible.
```

## Warnings (Simplified / Best-Effort Mappings)

- **[MainPage]** (`MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.

## Info

- **[PlatformFiles]** (`Platforms/`): Found 22 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons`): Loaded 52 resource value(s) and 56 style(s) for MAUI visual parity.
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons-TalkDSL`): Verified TabbedPageSVGIconsApp parses cleanly and evaluates init + view:dispatch: (a Label(children: 0)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/TabbedPageSVGIcons/TabbedPageSVGIcons-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
