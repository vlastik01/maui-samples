// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ShellMixedSampleLogicTests
{
    [OptionalSiblingAppFact("ShellMixedSample")]
    public void Root_is_flyout_one_without_tab_bar()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("Flyout One", Flyout(model));
        Assert.Equal("One", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Flyout", dump, StringComparison.Ordinal);
        Assert.Contains("Hamburger", dump, StringComparison.Ordinal);
        Assert.Contains("Shell mixed navigation", dump, StringComparison.Ordinal);
        Assert.Contains("Page One", dump, StringComparison.Ordinal);
        Assert.Contains("Flyout One · One", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("tab_one.png", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ShellMixedSample")]
    public void Flyout_two_shows_tabs_and_keeps_separate_counts()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countFlyoutOne")));

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectFlyoutItem"),
            [new StSymbol("value")] = "Flyout Two"
        });
        Assert.Equal("Flyout Two", Flyout(model));
        Assert.Equal("Tab 1", Tab(model));
        Assert.False(Dict(model, "isFlyoutOpen") as bool? ?? false);

        var dump = Dump(View(interp, app, model));
        Assert.Contains("Flyout Two · Tab 1", dump, StringComparison.Ordinal);
        Assert.Contains("tab_one.png", dump, StringComparison.Ordinal);
        Assert.Contains("Tab 4", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countFlyoutTwoTab1")));
        Assert.Equal(1, ToInt(Dict(model, "countFlyoutOne")));

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Tab 2"
        });
        dump = Dump(View(interp, app, model));
        Assert.Contains("Flyout Two · Tab 2", dump, StringComparison.Ordinal);
        Assert.Contains("Page Two", dump, StringComparison.Ordinal);
        Assert.Contains("TwoPage", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ShellMixedSample")]
    public void Toggle_flyout_opens_and_close_clears()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("toggleFlyout"));
        Assert.True(Dict(model, "isFlyoutOpen") as bool? ?? false);
        model = Send(interp, app, model, new StSymbol("closeFlyout"));
        Assert.False(Dict(model, "isFlyoutOpen") as bool? ?? false);
    }

    private static string Flyout(Dictionary<object, object?> model)
        => Dict(model, "flyout")?.ToString() ?? "";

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
        var root = SiblingAppCheckout.App("ShellMixedSample");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ShellMixedSampleApp new");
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
