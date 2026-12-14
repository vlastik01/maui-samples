// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class TabbedPageSVGIconsLogicTests
{
    [OptionalSiblingAppFact("TabbedPageSVGIcons")]
    public void Root_shows_tab_one_apple_preview()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("Tab 1", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("TABBEDPAGE · SVG ICON", dump, StringComparison.Ordinal);
        Assert.Contains("Tab 1", dump, StringComparison.Ordinal);
        Assert.Contains("apple.png", dump, StringComparison.Ordinal);
        Assert.Contains("Resources/Images/apple.svg", dump, StringComparison.Ordinal);
        Assert.Contains("IconImageSource=\"apple.png\"", dump, StringComparison.Ordinal);
        Assert.Contains("SelectedTabColor", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageSVGIcons")]
    public void Select_android_updates_preview()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Tab 2"
        });
        Assert.Equal("Tab 2", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Tab 2", dump, StringComparison.Ordinal);
        Assert.Contains("android.png", dump, StringComparison.Ordinal);
        Assert.Contains("Resources/Images/android.svg", dump, StringComparison.Ordinal);
        Assert.Contains("IconImageSource=\"android.png\"", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("apple.svg", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageSVGIcons")]
    public void Three_svg_tabs_present_in_bar()
    {
        var (interp, app, model) = Boot();
        var dump = Dump(View(interp, app, model));
        Assert.Contains("apple.png", dump, StringComparison.Ordinal);
        Assert.Contains("android.png", dump, StringComparison.Ordinal);
        Assert.Contains("windows.png", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Tab 3"
        });
        dump = Dump(View(interp, app, model));
        Assert.Contains("windows.png", dump, StringComparison.Ordinal);
        Assert.Contains("Resources/Images/windows.svg", dump, StringComparison.Ordinal);
        Assert.Contains("IconImageSource=\"windows.png\"", dump, StringComparison.Ordinal);
    }

    private static string Tab(Dictionary<object, object?> model)
        => Dict(model, "tab")?.ToString() ?? "";

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("TabbedPageSVGIcons");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("TabbedPageSVGIconsApp new");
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
