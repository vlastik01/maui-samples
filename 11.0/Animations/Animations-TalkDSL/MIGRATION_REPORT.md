# TalkDSL MAUI Migration Report — Animations

- **Source MAUI directory:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations`
- **Generated TalkDSL workspace:** `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations-TalkDSL`
- **Entry MVU class:** `AnimationsApp`
- **Project manifest:** `AnimationsProject`
- **Validation:** Passed (SmalltalkParser + init + view:dispatch:)

## Summary

- Pages migrated: **8**
- State properties migrated: **50**
- Commands migrated: **0**
- Widgets mapped: **108**
- Diagnostics: **0** gap(s), **26** warning(s), **47** info
- Style catalog: **59** resource value(s), **54** style(s)
- Resources resolved: **25**, unresolved: **0**
- Interactions hoisted: **0**

## Styles & resources

- Resolved `DemoLayout`
- Resolved `Card`
- Resolved `DemoHeader`
- Resolved `Eyebrow`
- Resolved `Title1`
- Resolved `Lead`
- Resolved `DemoSurface`
- Resolved `LayoutSurface`
- Resolved `InGradient`
- Resolved `Pink`
- Resolved `ResetIcon`
- Resolved `DeepViolet`
- Resolved `DeepPink`
- Resolved `Caption`
- Resolved `White`
- Resolved `Hint`
- Resolved `Icon`
- Resolved `HintLabel`
- Resolved `SectionHeader`
- Resolved `OutGradient`
- Resolved `InOutGradient`
- Resolved `StageGlow`
- Resolved `HeroStart`
- Resolved `HeroEnd`
- Resolved `Body`

## Migration Gaps (Manual Follow-up Required)

_None._

## Warnings (Simplified / Best-Effort Mappings)

- **[OnClickedAsync]** (`Pages/CustomAnimationPage.xaml.cs`): Code-behind event handler 'OnClickedAsync' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnClickedAsync]** (`Pages/FadePage.xaml.cs`): Code-behind event handler 'OnClickedAsync' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnClickedAsync]** (`Pages/RotatePage.xaml.cs`): Code-behind event handler 'OnClickedAsync' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnClickedAsync]** (`Pages/ScalePage.xaml.cs`): Code-behind event handler 'OnClickedAsync' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[OnClickedAsync]** (`Pages/TranslatePage.xaml.cs`): Code-behind event handler 'OnClickedAsync' detected. MVP prioritizes MVVM Commands; migrate custom code-behind logic into update:model:.
- **[CustomAnimationPage]** (`Pages/CustomAnimationPage.xaml`): No matching ViewModel found for 'CustomAnimationPage'. Synthesizing MVU model keys from XAML bindings.
- **[EasingEditorPage]** (`Pages/EasingEditorPage.xaml`): No matching ViewModel found for 'EasingEditorPage'. Synthesizing MVU model keys from XAML bindings.
- **[EasingsPage]** (`Pages/EasingsPage.xaml`): No matching ViewModel found for 'EasingsPage'. Synthesizing MVU model keys from XAML bindings.
- **[FadePage]** (`Pages/FadePage.xaml`): No matching ViewModel found for 'FadePage'. Synthesizing MVU model keys from XAML bindings.
- **[MainPage]** (`Pages/MainPage.xaml`): No matching ViewModel found for 'MainPage'. Synthesizing MVU model keys from XAML bindings.
- **[RotatePage]** (`Pages/RotatePage.xaml`): No matching ViewModel found for 'RotatePage'. Synthesizing MVU model keys from XAML bindings.
- **[ScalePage]** (`Pages/ScalePage.xaml`): No matching ViewModel found for 'ScalePage'. Synthesizing MVU model keys from XAML bindings.
- **[TranslatePage]** (`Pages/TranslatePage.xaml`): No matching ViewModel found for 'TranslatePage'. Synthesizing MVU model keys from XAML bindings.
- **[Grid]** (`Pages/CustomAnimationPage.xaml:11`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/CustomAnimationPage.xaml:25`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/EasingsPage.xaml:21`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/FadePage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/FadePage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/MainPage.xaml:27`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/MainPage.xaml:42`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/RotatePage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/RotatePage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ScalePage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/ScalePage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/TranslatePage.xaml:6`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._
- **[Grid]** (`Pages/TranslatePage.xaml:16`): MAUI <Grid> was flattened into nested VerticalStack/HorizontalStack rows for MVP. _Suggestion: Refine spacing/alignment in view:dispatch: if exact proportional columns are required._

## Info

- **[NuGet:CommunityToolkit.Maui]** (`Animations.csproj`): External NuGet package 'CommunityToolkit.Maui' is not automatically migrated. _Suggestion: Previously resolved (local MigrationGaps, bundled repo catalog, and/or ~/.talkdsl/maui-resolved-gaps)._
- **[PlatformFiles]** (`Platforms/`): Found 19 platform-specific file(s) under Platforms/. TalkDSL generates native Swift/Kotlin/C# targets directly; port any custom native code into .ios.st/.android.st or talkdsl.interop.json.
- **[MauiStyleCatalog]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations`): Loaded 59 resource value(s) and 54 style(s) for MAUI visual parity.
- **[EasingCard]** (`Pages/EasingsPage.xaml:45`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:52`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:58`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:64`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:70`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:76`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:82`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:88`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:94`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:100`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:106`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:121`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:127`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:133`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:139`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:145`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:151`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:157`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:163`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:169`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:175`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:181`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:187`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:193`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:199`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:205`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:211`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:217`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:223`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:229`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:235`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:241`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[EasingCard]** (`Pages/EasingsPage.xaml:247`): MAUI sample <EasingCard> → TalkDSL EasingCard (Path curve, tap axis/box preview, double-tap editor). _Suggestion: Live/desktop host BuildEasingCardControl; EasingTrack for editor play strip._
- **[FlexLayout]** (`Pages/EasingsPage.xaml:40`): Emitted FlexLayout Wrap as WrapStack with Basis=100% section breaks. _Suggestion: MAUI FlexLayout.Wrap + FlexLayout.Basis → TalkDSL WrapStack / VerticalStack._
- **[Ellipse]** (`Pages/FadePage.xaml:18`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse.StageGlow]** (`Pages/FadePage.xaml:18`): MAUI stage Ellipse + Image same-cell Grid → Overlay (pink glow behind subject). _Suggestion: RadialGradientBrush StageGlow resolves to center stop color on remigrate._
- **[BindableLayout.Demos]** (`Pages/MainPage.xaml:83`): Emitted 6 DemoInfo gallery card(s) with openDrill navigation. _Suggestion: Code-behind DemoInfo + NavigateCommand → TalkDSL drillView:/openDrill:._
- **[Ellipse]** (`Pages/RotatePage.xaml:18`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse.StageGlow]** (`Pages/RotatePage.xaml:18`): MAUI stage Ellipse + Image same-cell Grid → Overlay (pink glow behind subject). _Suggestion: RadialGradientBrush StageGlow resolves to center stop color on remigrate._
- **[Ellipse]** (`Pages/ScalePage.xaml:18`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse.StageGlow]** (`Pages/ScalePage.xaml:18`): MAUI stage Ellipse + Image same-cell Grid → Overlay (pink glow behind subject). _Suggestion: RadialGradientBrush StageGlow resolves to center stop color on remigrate._
- **[Ellipse]** (`Pages/TranslatePage.xaml:18`): MAUI <Ellipse> composed as declarative TalkDSL stand-in (no first-class host widget yet). _Suggestion: Prefer widget props / MVU; optional later: first-class host widget._
- **[Ellipse.StageGlow]** (`Pages/TranslatePage.xaml:18`): MAUI stage Ellipse + Image same-cell Grid → Overlay (pink glow behind subject). _Suggestion: RadialGradientBrush StageGlow resolves to center stop color on remigrate._
- **[Validation]** (`/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations-TalkDSL`): Verified AnimationsApp parses cleanly and evaluates init + view:dispatch: (a ScrollView(children: 1)).

## Next Steps

1. Open `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations-TalkDSL` in `SmalltalkBrowser` or run `dotnet run --project src/St2Native.Cli -- "/Users/vlastik01/FabulousProjects/maui-samples/11.0/Animations/Animations-TalkDSL"` to emit Swift, Kotlin, C#, and C# Desktop targets.
2. Review **Migration Gaps** (and `MigrationGaps/*.md`) — implement Suggested Smalltalk in `Shared/*.st`, then set `- **Status:** Resolved …` in the gap file. Remigrate keeps those fixes. Resolutions ship in `src/St2Native.Core/Migration/Maui/BundledResolvedGaps/` (repo) and are also published to `~/.talkdsl/maui-resolved-gaps/` (machine). Override the user catalog with `TALKDSL_MAUI_RESOLVED_GAPS`.
3. Wire native NuGet or platform services through `talkdsl.interop.json` if needed.
