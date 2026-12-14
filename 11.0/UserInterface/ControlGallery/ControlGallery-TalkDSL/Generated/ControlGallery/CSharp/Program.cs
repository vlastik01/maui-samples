// Auto-generated TalkDSL NativeAOT C# Entry Point
#nullable enable
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;

namespace TalkDSL.Generated;

public static class Program
{
    public static void Main(string[] args)
    {
        Console.WriteLine("=== TalkDSL C# NativeAOT Runner: ControlGallery (Entry: ControlGalleryApp) ===");
        var appName = args.FirstOrDefault(a => !a.StartsWith("--")) ?? "ControlGalleryApp";
        var smokeTest = args.Contains("--smoke-test");

        TalkDSLMVUApp? CreateMvuApp(string name) => name switch
        {
            "AbsoluteLayoutDemoPageApp" => new AbsoluteLayoutDemoPageApp(),
            "ActivityIndicatorDemoPageApp" => new ActivityIndicatorDemoPageApp(),
            "BlazorWebViewDemoPageApp" => new BlazorWebViewDemoPageApp(),
            "BorderDemoPageApp" => new BorderDemoPageApp(),
            "BoxViewDemoPageApp" => new BoxViewDemoPageApp(),
            "ButtonDemoPageApp" => new ButtonDemoPageApp(),
            "CarouselViewDemoPageApp" => new CarouselViewDemoPageApp(),
            "CheckBoxPageApp" => new CheckBoxPageApp(),
            "CollectionViewDemoPageApp" => new CollectionViewDemoPageApp(),
            "ContentPageDemoPageApp" => new ContentPageDemoPageApp(),
            "ContentViewDemoPageApp" => new ContentViewDemoPageApp(),
            "DatePickerDemoPageApp" => new DatePickerDemoPageApp(),
            "EditorDemoPageApp" => new EditorDemoPageApp(),
            "EllipseDemoPageApp" => new EllipseDemoPageApp(),
            "EntryDemoPageApp" => new EntryDemoPageApp(),
            "FlexLayoutDemoPageApp" => new FlexLayoutDemoPageApp(),
            "MigratedFlyoutApp" => new MigratedFlyoutApp(),
            "GraphicsViewDemoPageApp" => new GraphicsViewDemoPageApp(),
            "GridDemoPageApp" => new GridDemoPageApp(),
            "HorizontalStackLayoutDemoPageApp" => new HorizontalStackLayoutDemoPageApp(),
            "ImageButtonDemoPageApp" => new ImageButtonDemoPageApp(),
            "ImageDemoPageApp" => new ImageDemoPageApp(),
            "IndicatorViewDemoPageApp" => new IndicatorViewDemoPageApp(),
            "LabelDemoPageApp" => new LabelDemoPageApp(),
            "LineDemoPageApp" => new LineDemoPageApp(),
            "MainPageApp" => new MainPageApp(),
            "NavigationPageDemoPageApp" => new NavigationPageDemoPageApp(),
            "PathDemoPageApp" => new PathDemoPageApp(),
            "PickerDemoPageApp" => new PickerDemoPageApp(),
            "PolygonDemoPageApp" => new PolygonDemoPageApp(),
            "PolylineDemoPageApp" => new PolylineDemoPageApp(),
            "ProgressBarDemoPageApp" => new ProgressBarDemoPageApp(),
            "RadioButtonDemoPageApp" => new RadioButtonDemoPageApp(),
            "RectangleDemoPageApp" => new RectangleDemoPageApp(),
            "RefreshViewDemoPageApp" => new RefreshViewDemoPageApp(),
            "RelativeLayoutDemoPageApp" => new RelativeLayoutDemoPageApp(),
            "ScrollViewDemoPageApp" => new ScrollViewDemoPageApp(),
            "SearchBarDemoPageApp" => new SearchBarDemoPageApp(),
            "SliderDemoPageApp" => new SliderDemoPageApp(),
            "StackLayoutDemoPageApp" => new StackLayoutDemoPageApp(),
            "StepperDemoPageApp" => new StepperDemoPageApp(),
            "SwipeViewDemoPageApp" => new SwipeViewDemoPageApp(),
            "SwitchDemoPageApp" => new SwitchDemoPageApp(),
            "TabbedPageDemoPageApp" => new TabbedPageDemoPageApp(),
            "TimePickerDemoPageApp" => new TimePickerDemoPageApp(),
            "VerticalStackLayoutDemoPageApp" => new VerticalStackLayoutDemoPageApp(),
            "WebViewDemoPageApp" => new WebViewDemoPageApp(),
            "ControlGalleryApp" => new ControlGalleryApp(),
            _ => null
        };

        if (CreateMvuApp(appName) is { } mvuApp)
        {
            RunMvuConsole(mvuApp, appName, smokeTest);
            return;
        }

        RunMvuConsole(new ControlGalleryApp(), "ControlGalleryApp", smokeTest);
    }

    private static void RunMvuConsole(TalkDSLMVUApp app, string name, bool smokeTest)
    {
        var mvuLock = new object();
        object? model = null;
        TalkDSLCmdRunner? runner = null;
        Func<object?, object?> dispatch = null!;
        dispatch = msg =>
        {
            TalkDSLCmd nextCmd;
            object? nextSub;
            lock (mvuLock)
            {
                (model, nextCmd) = TalkDSLTransition.Unwrap(app.UpdateModel(msg, model));
                nextSub = app.Subscriptions(model);
            }
            runner?.ReconcileSubscriptions(nextSub);
            runner?.Execute(nextCmd);
            return null;
        };
        using var cmdRunner = new TalkDSLCmdRunner(msg => _ = dispatch(msg));
        runner = cmdRunner;
        var (initModel, initCmd) = TalkDSLTransition.Unwrap(app.Init());
        model = initModel;
        cmdRunner.ReconcileSubscriptions(app.Subscriptions(model));
        cmdRunner.Execute(initCmd);

        void PrintState(string label)
        {
            object? snap;
            lock (mvuLock) snap = model;
            Console.WriteLine($"[{name}] {label} -> {TalkDSLRuntime.FormatValue(snap)}");
            if (app.ViewDispatch(snap, dispatch) is TalkDSLWidget root)
                PrintWidget(root, 1);
        }

        PrintState("init");
        var buttons = CollectButtons(app.ViewDispatch(model, dispatch) as TalkDSLWidget);
        if (smokeTest || Console.IsInputRedirected)
        {
            if (buttons.Count > 0)
            {
                var btn = buttons[^1];
                Console.WriteLine($"Triggering button '{btn.StringProp("text", "Button")}'...");
                TalkDSLRuntime.CallBlock(btn.GetProp("onTap"));
                PrintState("after tap");
            }
            return;
        }

        while (true)
        {
            buttons = CollectButtons(app.ViewDispatch(model, dispatch) as TalkDSLWidget);
            Console.WriteLine("Actions: " + string.Join(", ", buttons.Select((b, i) => $"[{i + 1}] {b.StringProp("text", "Button")}")) + ", [q] quit");
            Console.Write("> ");
            var input = Console.ReadLine()?.Trim();
            if (string.IsNullOrEmpty(input) || input.Equals("q", StringComparison.OrdinalIgnoreCase)) break;
            if (int.TryParse(input, out var idx) && idx >= 1 && idx <= buttons.Count)
            {
                TalkDSLRuntime.CallBlock(buttons[idx - 1].GetProp("onTap"));
                PrintState("updated");
            }
        }
    }

    private static List<TalkDSLWidget> CollectButtons(TalkDSLWidget? node)
    {
        var list = new List<TalkDSLWidget>();
        if (node is null) return list;
        if (node.Kind == "Button") list.Add(node);
        foreach (var child in node.Children) list.AddRange(CollectButtons(child));
        return list;
    }

    private static void PrintWidget(TalkDSLWidget node, int depth)
    {
        var indent = new string(' ', depth * 2);
        if (node.Kind == "Flyout")
            Console.WriteLine(indent + TalkDSLFlyoutBindings.Describe(node));
        var props = node.Props.Where(kv => kv.Key != "onTap" && kv.Key != "onChange")
            .Select(kv => $"{kv.Key}={TalkDSLRuntime.FormatValue(kv.Value)}");
        var propText = string.Join(", ", props);
        Console.WriteLine($"{indent}{node.Kind}({propText})");
        foreach (var child in node.Children) PrintWidget(child, depth + 1);
    }
}
