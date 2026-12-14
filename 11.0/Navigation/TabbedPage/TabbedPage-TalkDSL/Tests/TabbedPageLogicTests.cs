// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class TabbedPageLogicTests
{
    [OptionalSiblingAppFact("TabbedPage")]
    public void Root_shows_tab_one_and_tab_bar()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("One", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Tab One", dump, StringComparison.Ordinal);
        Assert.Contains("TABBEDPAGE · NAVIGATIONPAGE", dump, StringComparison.Ordinal);
        Assert.Contains("tab_one.png", dump, StringComparison.Ordinal);
        Assert.Contains("Tab 1 of 4", dump, StringComparison.Ordinal);
        Assert.Contains("Title=\"One\", a tab of AppTabbedPage", dump, StringComparison.Ordinal);
        Assert.Contains("Title=\"One\", this page", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPage")]
    public void Select_three_updates_hierarchy_and_keeps_counts()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countOne")));

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Three"
        });
        Assert.Equal("Three", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Tab Three", dump, StringComparison.Ordinal);
        Assert.Contains("Tab 3 of 4", dump, StringComparison.Ordinal);
        Assert.Contains("Title=\"Three\", a tab of AppTabbedPage", dump, StringComparison.Ordinal);
        Assert.Contains("Title=\"Three\", this page", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countThree")));
        Assert.Equal(1, ToInt(Dict(model, "countOne")));
    }

    [OptionalSiblingAppFact("TabbedPage")]
    public void Four_tabs_present_in_bar()
    {
        var (interp, app, model) = Boot();
        var dump = Dump(View(interp, app, model));
        Assert.Contains("tab_one.png", dump, StringComparison.Ordinal);
        Assert.Contains("tab_two.png", dump, StringComparison.Ordinal);
        Assert.Contains("tab_three.png", dump, StringComparison.Ordinal);
        Assert.Contains("tab_four.png", dump, StringComparison.Ordinal);
        Assert.Contains("TabbedPage", dump, StringComparison.Ordinal);
        Assert.Contains("NavigationPage", dump, StringComparison.Ordinal);
        Assert.Contains("MainPage", dump, StringComparison.Ordinal);
    }

    private static string Tab(Dictionary<object, object?> model)
        => Dict(model, "tab")?.ToString() ?? "";

    private static int ToInt(object? v)
        => v switch
        {
            int i => i,
            long l => (int)l,
            _ => Convert.ToInt32(v)
        };

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("TabbedPage");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("AppTabbedPageApp new");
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
