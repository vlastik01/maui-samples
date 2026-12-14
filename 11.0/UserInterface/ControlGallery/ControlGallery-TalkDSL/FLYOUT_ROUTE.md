# Flyout migration route — ControlGallery

- **Classified mode:** `FlyoutAgent`
- **Final mode:** `FlyoutAgent`
- **Promoted:** no
- **SmalltalkParser + init/view:** passed
- **St2Native.Cli emission:** passed
- **dotnet build:** failed

## Why this mode

- is-presented: FlyoutPage.IsPresented is not set. Deterministic routing needs IsPresented bound to the boolean IsFlyoutOpen state. (Views/XAML/FlyoutPageDemoPage.xaml)
- menu-selection: The flyout has no menu command that selects a route. Deterministic routing needs item selection stored in the model. (Views/XAML/FlyoutPageDemoPage.xaml)
- item-template: <CollectionView> uses an ItemTemplate. Custom row templates are not a closed widget mapping. (Views/XAML/FlyoutPageDemoPage.xaml:20)
- ambiguous-binding: A RelativeSource, x:Reference, or MultiBinding is ambiguous for the deterministic MVU model. (Views/XAML/FlyoutPageDemoPage.xaml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/iOS/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/MacCatalyst/SceneDelegate.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/Main.cs)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Tizen/tizen-manifest.xml)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/Package.appxmanifest)
- custom-platform-file: Custom platform file is not part of the stock MAUI template. Port it to a .ios.st, .android.st, .macos.st, or .win.st extension. (Platforms/Windows/app.manifest)

## Original MAUI source

- XAML: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/FlyoutPageDemoPage.xaml`
- Code-behind: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/FlyoutPageDemoPage.xaml.cs`
- ViewModel: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/Views/XAML/FlyoutPageDemoPage.xaml`
- Project: `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery/ControlGallery.csproj`

## Draft Smalltalk

- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Shared/NavStackChrome.st`
- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Shared/Anim.st`
- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Shared/ControlGallery.st`
- `/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Projects/Projects.st`

## Verification errors

- dotnet build failed (1) for ControlGallery.csproj: ed/ControlGallery/CSharp/ControlGallery.csproj]

Build FAILED.

/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(457,2931): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(3523,3016): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.st(3703,6688): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharp/ControlGallery.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:01.04
- dotnet build failed (1) for ControlGallery.csproj: proj]

Build FAILED.

/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(457,2931): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(3523,3016): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.st(3703,6688): error CS1001: Identifier expected [/Users/vlastik01/FabulousProjects/maui-samples/11.0/UserInterface/ControlGallery/ControlGallery-TalkDSL/Generated/ControlGallery/CSharpDesktop/ControlGallery.csproj]
    0 Warning(s)
    3 Error(s)

Time Elapsed 00:00:00.25

Promoted=no. The Flyout Migration Agent should edit `Shared/*.st` so `update:model:` stays immutable, `view:dispatch:` stays a `Flyout` cascade (`flyout:` = Children[0], `detail:` = Children[1], `; yourself`), and platform calls live in `Platforms/*` plus `talkdsl.interop.json`.

