# Flyout migration route — FlyoutPageSample

- **Classified mode:** `FlyoutAgent`
- **Final mode:** `FlyoutAgent`
- **Promoted:** no
- **SmalltalkParser + init/view:** passed
- **St2Native.Cli emission:** passed
- **dotnet build:** failed

## Why this mode

- is-presented: FlyoutPage.IsPresented is not set. Deterministic routing needs IsPresented bound to the boolean IsFlyoutOpen state. (AppFlyout.xaml)
- menu-selection: The flyout has no menu command that selects a route. Deterministic routing needs item selection stored in the model. (AppFlyout.xaml)
- unsupported-widget: <FlyoutMenuPage> is not a built-in TalkDSL widget, so the parser, desktop SplitView host, and native emitters cannot render it as authored. (AppFlyout.xaml:6)
- unsupported-widget: <MainPage> is not a built-in TalkDSL widget, so the parser, desktop SplitView host, and native emitters cannot render it as authored. (AppFlyout.xaml:11)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/iOS/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/MacCatalyst/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/Main.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/tizen-manifest.xml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/Package.appxmanifest)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/app.manifest)

## Original MAUI source

- XAML: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/AppFlyout.xaml`
- Code-behind: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/AppFlyout.xaml.cs`
- ViewModel: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/AppFlyout.xaml`
- Project: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample.csproj`

## Draft Smalltalk

- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Shared/FlyoutPageSample.st`
- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Projects/Projects.st`

## Verification errors

- dotnet build timed out: /Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharp/FlyoutPageSample.csproj
- dotnet build failed (1) for FlyoutPageSample.csproj: youtPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/TalkDSLDesktopRuntime.cs(4223,20): error CS0120: An object reference is required for the non-static field, method, or property 'TalkDSLMvuWindow.ParseBrush(object?)' [/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/TalkDSLDesktopRuntime.cs(4225,22): error CS0120: An object reference is required for the non-static field, method, or property 'TalkDSLMvuWindow.ParseBrush(object?)' [/Users/vlastik01/FabulousProjects/maui-samples/11.0/Navigation/FlyoutPageSample/FlyoutPageSample/FlyoutPageSample-TalkDSL/Generated/FlyoutPageSample/CSharpDesktop/FlyoutPageSample.csproj]
    2 Warning(s)
    14 Error(s)

Time Elapsed 00:00:02.22

Promoted=no. The Flyout Migration Agent should edit `Shared/*.st` so `update:model:` stays immutable, `view:dispatch:` stays a `Flyout` cascade (`flyout:` = Children[0], `detail:` = Children[1], `; yourself`), and platform calls live in `Platforms/*` plus `talkdsl.interop.json`.

