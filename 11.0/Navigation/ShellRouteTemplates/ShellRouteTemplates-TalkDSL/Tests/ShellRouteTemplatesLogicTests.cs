// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ShellRouteTemplatesLogicTests
{
    [OptionalSiblingAppFact("ShellRouteTemplates")]
    public void Matrix_lists_required_and_catch_all()
    {
        var (interp, app, model) = Boot();
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Trip route lab", dump, StringComparison.Ordinal);
        Assert.Contains("trip/{tripId}", dump, StringComparison.Ordinal);
        Assert.Contains("files/{*path}", dump, StringComparison.Ordinal);
        Assert.Contains("//routes/trip/SEA-204?caseId=required", dump, StringComparison.Ordinal);
        Assert.Contains("Absolute navigation only", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ShellRouteTemplates")]
    public void Run_required_shows_queryproperty_pass()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("runExample"),
            [new StSymbol("value")] = "required"
        });
        Assert.Equal("SEA-204", Dict(model, "actualValue")?.ToString());
        Assert.Equal("required", Dict(model, "caseId")?.ToString());

        var dump = Dump(View(interp, app, model));
        Assert.Contains("QueryProperty result", dump, StringComparison.Ordinal);
        Assert.Contains("PASS", dump, StringComparison.Ordinal);
        Assert.Contains("SEA-204", dump, StringComparison.Ordinal);
        Assert.Contains("QueryProperty: tripId", dump, StringComparison.Ordinal);
        Assert.Contains("Back to route matrix", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ShellRouteTemplates")]
    public void Run_optional_absent_and_catch_all_and_back()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("runExample"),
            [new StSymbol("value")] = "optional-absent"
        });
        Assert.Equal("(not supplied)", Dict(model, "actualValue")?.ToString());
        var dump = Dump(View(interp, app, model));
        Assert.Contains("IQueryAttributable result", dump, StringComparison.Ordinal);
        Assert.Contains("PASS", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("backToMatrix"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Trip route lab", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("runExample"),
            [new StSymbol("value")] = "catch-all"
        });
        Assert.Equal("trips/SEA-204/receipt.pdf", Dict(model, "actualValue")?.ToString());
        dump = Dump(View(interp, app, model));
        Assert.Contains("trips/SEA-204/receipt.pdf", dump, StringComparison.Ordinal);
        Assert.Contains("PASS", dump, StringComparison.Ordinal);
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ShellRouteTemplates");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ShellRouteTemplatesApp new");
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
