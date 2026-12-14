// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class PassingDataLogicTests
{
    [OptionalSiblingAppFact("PassingData")]
    public void Main_shows_constructor_date_and_schedule_icon()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("main", Top(model));
        var date = Dict(model, "date")?.ToString() ?? "";
        Assert.False(string.IsNullOrWhiteSpace(date));
        Assert.Contains("Z", date, StringComparison.Ordinal);
        var dump = Dump(View(interp, app, model));
        Assert.Contains("PASS DATA", dump, StringComparison.Ordinal);
        Assert.Contains("Main Page", dump, StringComparison.Ordinal);
        Assert.Contains(date, dump, StringComparison.Ordinal);
        Assert.Contains("MaterialIcons", dump, StringComparison.Ordinal);
        Assert.Contains("animationKey", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("PassingData")]
    public void Next_page_pushes_contact_and_previous_pops()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("navigateButtonClicked"));
        Assert.Equal("second", Top(model));
        Assert.Equal("Jane Doe", Dict(model, "name")?.ToString());
        Assert.Equal("JD", Dict(model, "initials")?.ToString());
        Assert.Equal("push", Transition(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("BINDINGCONTEXT", dump, StringComparison.Ordinal);
        Assert.Contains("Jane Doe", dump, StringComparison.Ordinal);
        Assert.Contains("Developer", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("navigateButtonClicked"));
        Assert.Equal("main", Top(model));
        Assert.Equal("pop", Transition(model));
    }

    private static string Transition(Dictionary<object, object?> model)
    {
        var t = Dict(model, "navTransition");
        return t is StSymbol s ? s.Name : t?.ToString() ?? "";
    }

    private static string Top(Dictionary<object, object?> model)
    {
        var stack = Assert.IsType<List<object?>>(Dict(model, "stack"));
        Assert.NotEmpty(stack);
        var top = stack[^1];
        return top is StSymbol s ? s.Name : top?.ToString() ?? "";
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("PassingData");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("PassingDataApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));
        return (interp, app, model);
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
