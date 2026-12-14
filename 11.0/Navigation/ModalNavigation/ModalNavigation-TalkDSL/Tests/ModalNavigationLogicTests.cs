// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ModalNavigationLogicTests
{
    [OptionalSiblingAppFact("ModalNavigation")]
    public void Contacts_list_shows_five_people()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("list", Page(model));
        var tree = View(interp, app, model);
        var dump = Dump(tree);
        Assert.Contains("Jane Doe", dump, StringComparison.Ordinal);
        Assert.Contains("Steve Smith", dump, StringComparison.Ordinal);
        Assert.Contains("Developer", dump, StringComparison.Ordinal);
        Assert.Contains("PUSHMODALASYNC", dump, StringComparison.Ordinal);
        Assert.Contains("DockPanel", dump, StringComparison.Ordinal);
        Assert.Contains("dock=#left", dump, StringComparison.Ordinal);
        Assert.Contains("dock=#right", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ModalNavigation")]
    public void Tap_contact_opens_modal_and_dismiss_returns()
    {
        var (interp, app, model) = Boot();
        var contacts = Assert.IsType<List<object?>>(Dict(model, "contacts"));
        var jane = Assert.IsType<Dictionary<object, object?>>(contacts[0]);
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("openContact"),
            [new StSymbol("value")] = jane
        });
        Assert.Equal("detail", Page(model));
        Assert.Equal("push", Transition(model));
        Assert.Equal("Jane Doe", Dict(model, "name")?.ToString());
        Assert.Equal("30", Dict(model, "age")?.ToString());
        var detail = Dump(View(interp, app, model));
        // MAUI keeps the list under the sliding modal (Overlay stackBase:).
        Assert.Contains("Overlay", detail, StringComparison.Ordinal);
        Assert.Contains("PUSHMODALASYNC", detail, StringComparison.Ordinal);
        Assert.Contains("POPMODALASYNC", detail, StringComparison.Ordinal);
        Assert.Contains("Dismiss", detail, StringComparison.Ordinal);
        Assert.Contains("Developer", detail, StringComparison.Ordinal);
        Assert.Contains("animationKey", detail, StringComparison.OrdinalIgnoreCase);

        model = Send(interp, app, model, new StSymbol("dismissButtonClicked"));
        // Slide-down keeps #page on detail until #modalPopFinished.
        Assert.Equal("detail", Page(model));
        Assert.Equal("pop", Transition(model));
        model = Send(interp, app, model, new StSymbol("modalPopFinished"));
        Assert.Equal("list", Page(model));
        Assert.Equal("none", Transition(model));
        Assert.Contains("Jane Doe", Dump(View(interp, app, model)), StringComparison.Ordinal);
    }

    private static string Transition(Dictionary<object, object?> model)
    {
        var t = Dict(model, "modalTransition");
        return t is StSymbol s ? s.Name : t?.ToString() ?? "";
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ModalNavigation");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ModalNavigationApp new");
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

    private static string Page(Dictionary<object, object?> model)
    {
        var page = Dict(model, "page");
        return page is StSymbol s ? s.Name : page?.ToString() ?? "";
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
