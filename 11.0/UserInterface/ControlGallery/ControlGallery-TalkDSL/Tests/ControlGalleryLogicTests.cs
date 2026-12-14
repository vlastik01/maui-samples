// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ControlGalleryLogicTests
{
    [OptionalSiblingAppFact("ControlGallery")]
    public void Home_lists_controls_and_hero()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("main", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Control Gallery", dump, StringComparison.Ordinal);
        Assert.Contains("46 controls", dump, StringComparison.Ordinal);
        Assert.Contains("dotnet_bot.png", dump, StringComparison.Ordinal);
        Assert.Contains("AbsoluteLayout", dump, StringComparison.Ordinal);
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("WebView", dump, StringComparison.Ordinal);
        Assert.Contains("Layouts", dump, StringComparison.Ordinal);
        Assert.Contains("Input", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Search_and_filter_narrow_the_list()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("setSearch")), ("value", "button")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("ImageButton", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("AbsoluteLayout", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setSearch")), ("value", "")));
        model = Send(interp, app, model, Dict(("type", Sym("selectFilter")), ("value", "Web")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("WebView", dump, StringComparison.Ordinal);
        Assert.Contains("BlazorWebView", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("AbsoluteLayout", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_button_demo_and_pop()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("buttonDemo"))));
        Assert.Equal("buttonDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("INPUT", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("pop"));
        Assert.Equal("main", Top(model));
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Grid_demo_uses_star_tracks_and_spans()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("gridDemo"))));
        Assert.Equal("gridDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        // Page chrome must DockPanel-fill so Grid * rows get leftover height (not StackPanel).
        Assert.Contains("DockPanel ", dump, StringComparison.Ordinal);
        Assert.Contains("fillHeight=", dump, StringComparison.Ordinal);
        Assert.Contains("Grid ", dump, StringComparison.Ordinal);
        Assert.Contains("columnWidths=auto,*,100", dump, StringComparison.Ordinal);
        Assert.Contains("rowHeights=auto,*,100", dump, StringComparison.Ordinal);
        Assert.Contains("rowSpan=2", dump, StringComparison.Ordinal);
        Assert.Contains("columnSpan=2", dump, StringComparison.Ordinal);
        Assert.Contains("Leftover space", dump, StringComparison.Ordinal);
        Assert.Contains("Fixed 100x100", dump, StringComparison.Ordinal);
    }

    private static string Top(Dictionary<object, object?> model)
    {
        var stack = Assert.IsType<List<object?>>(Dict(model, "stack"));
        var top = stack[^1];
        return (top is StSymbol s ? s.Name : top?.ToString() ?? "").TrimStart('#');
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ControlGallery");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ControlGalleryApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));
        return (interp, app!, model);
    }

    private static StWidgetNode View(SmalltalkInterpreter interp, object app, Dictionary<object, object?> model)
        => Assert.IsType<StWidgetNode>(
            interp.SendMessage(app, "view:dispatch:", model, interp.Evaluate("[ :msg | msg ]")));

    private static Dictionary<object, object?> Send(
        SmalltalkInterpreter interp, object? page, Dictionary<object, object?> model, object msg)
    {
        var result = interp.SendMessage(page, "update:model:", msg, model);
        if (result is StTransition tr)
            result = tr.Model;
        return Assert.IsType<Dictionary<object, object?>>(result);
    }

    private static StSymbol Sym(string name) => new(name);

    private static Dictionary<object, object?> Dict(params (string key, object? value)[] pairs)
    {
        var d = new Dictionary<object, object?>();
        foreach (var (k, v) in pairs)
            d[new StSymbol(k)] = v;
        return d;
    }

    private static object? Dict(Dictionary<object, object?> d, string key)
    {
        foreach (var kv in d)
        {
            var k = kv.Key is StSymbol s ? s.Name : kv.Key?.ToString();
            if (string.Equals(k, key, StringComparison.Ordinal))
                return kv.Value;
        }
        return null;
    }

    private static string Dump(StWidgetNode node)
    {
        var sb = new System.Text.StringBuilder();
        Walk(node, sb);
        return sb.ToString();
    }

    private static void Walk(StWidgetNode node, System.Text.StringBuilder sb)
    {
        sb.Append(node.Kind).Append(' ');
        foreach (var kv in node.Props)
            sb.Append(kv.Key).Append('=').Append(kv.Value).Append(' ');
        sb.AppendLine();
        foreach (var child in node.Children)
            Walk(child, sb);
    }
}
