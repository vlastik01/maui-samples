// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ShellFlyoutSampleLogicTests
{
    [OptionalSiblingAppFact("ShellFlyoutSample")]
    public void Root_is_flyout_with_four_items_and_page_one()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("One", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Flyout", dump, StringComparison.Ordinal);
        Assert.Contains("Hamburger", dump, StringComparison.Ordinal);
        Assert.Contains("Shell flyout", dump, StringComparison.Ordinal);
        Assert.Contains("Page One", dump, StringComparison.Ordinal);
        Assert.Contains("FlyoutItem", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);
        Assert.Contains("Shell · Flyout", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ShellFlyoutSample")]
    public void Select_two_updates_hierarchy_and_keeps_separate_counts()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countOne")));

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectMenuItem"),
            [new StSymbol("value")] = "Two"
        });
        Assert.Equal("Two", Route(model));
        Assert.False(Dict(model, "isFlyoutOpen") as bool? ?? false);

        var dump = Dump(View(interp, app, model));
        Assert.Contains("Page Two", dump, StringComparison.Ordinal);
        Assert.Contains("TwoPage", dump, StringComparison.Ordinal);
        Assert.Contains("Click me", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("counterClicked"));
        Assert.Equal(1, ToInt(Dict(model, "countTwo")));
        Assert.Equal(1, ToInt(Dict(model, "countOne")));
    }

    [OptionalSiblingAppFact("ShellFlyoutSample")]
    public void Toggle_flyout_opens_and_close_clears()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("toggleFlyout"));
        Assert.True(Dict(model, "isFlyoutOpen") as bool? ?? false);
        model = Send(interp, app, model, new StSymbol("closeFlyout"));
        Assert.False(Dict(model, "isFlyoutOpen") as bool? ?? false);
    }

    private static string Route(Dictionary<object, object?> model)
        => Dict(model, "route")?.ToString() ?? "";

    private static int ToInt(object? v)
        => v switch
        {
            int i => i,
            long l => (int)l,
            _ => Convert.ToInt32(v)
        };

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ShellFlyoutSample");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ShellFlyoutSampleApp new");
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
