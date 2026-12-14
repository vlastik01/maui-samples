// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class WorkingWithPopupsLogicTests
{
    [OptionalSiblingAppFact("WorkingWithPopups")]
    public void Alerts_tab_shows_display_alert_chrome()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("alerts", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("DISPLAYALERTASYNC", dump, StringComparison.Ordinal);
        Assert.Contains("Alert Simple", dump, StringComparison.Ordinal);
        Assert.Contains("ActionSheets", dump, StringComparison.Ordinal);
        Assert.Contains("Prompts", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("WorkingWithPopups")]
    public void Alert_simple_opens_modal_and_ok_updates_result()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("alertSimpleClicked"));
        Assert.Equal("alertSimple", Kind(model));
        var open = Dump(View(interp, app, model));
        Assert.Contains("ModalLayer", open, StringComparison.Ordinal);
        Assert.Contains("You have been alerted", open, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("popupAccept"));
        Assert.Equal("none", Kind(model));
        Assert.Equal("The alert was closed.", Dict(model, "alertResult")?.ToString());
    }

    [OptionalSiblingAppFact("WorkingWithPopups")]
    public void Action_sheet_records_choice()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("selectActionSheets"));
        Assert.Equal("actionSheets", Tab(model));
        model = Send(interp, app, model, new StSymbol("actionSheetSimpleClicked"));
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("popupAction"),
            [new StSymbol("value")] = "Email"
        });
        Assert.Equal("none", Kind(model));
        Assert.Equal("Action: Email", Dict(model, "actionResult")?.ToString());
    }

    private static string Tab(Dictionary<object, object?> model)
    {
        var t = Dict(model, "selectedTab");
        return t is StSymbol s ? s.Name : t?.ToString() ?? "";
    }

    private static string Kind(Dictionary<object, object?> model)
    {
        var t = Dict(model, "popupKind");
        return t is StSymbol s ? s.Name : t?.ToString() ?? "";
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("WorkingWithPopups");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("WorkingWithPopupsApp new");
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
