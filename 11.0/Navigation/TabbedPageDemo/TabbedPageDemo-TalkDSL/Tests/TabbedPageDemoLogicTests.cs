// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class TabbedPageDemoLogicTests
{
    [OptionalSiblingAppFact("TabbedPageDemo")]
    public void Root_shows_chimpanzee_taxonomy_and_tabs()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("Chimpanzee", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("TABBEDPAGE · ITEMTEMPLATE", dump, StringComparison.Ordinal);
        Assert.Contains("Chimpanzee", dump, StringComparison.Ordinal);
        Assert.Contains("monkey_face.png", dump, StringComparison.Ordinal);
        Assert.Contains("monkeyicon.png", dump, StringComparison.Ordinal);
        Assert.Contains("Hominidae", dump, StringComparison.Ordinal);
        Assert.Contains("Homininae", dump, StringComparison.Ordinal);
        Assert.Contains("Panini", dump, StringComparison.Ordinal);
        Assert.Contains("Pan", dump, StringComparison.Ordinal);
        Assert.Contains("Orangutan", dump, StringComparison.Ordinal);
        Assert.Contains("Tamarin", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageDemo")]
    public void Orangutan_hides_tribe_keeps_subfamily()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Orangutan"
        });
        Assert.Equal("Orangutan", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Orangutan", dump, StringComparison.Ordinal);
        Assert.Contains("orangutan.png", dump, StringComparison.Ordinal);
        Assert.Contains("Ponginae", dump, StringComparison.Ordinal);
        Assert.Contains("Pongo", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Panini", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Tribe", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageDemo")]
    public void Tamarin_hides_subfamily_and_tribe()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Tamarin"
        });
        Assert.Equal("Tamarin", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Tamarin", dump, StringComparison.Ordinal);
        Assert.Contains("speak_no_evil_monkey.png", dump, StringComparison.Ordinal);
        Assert.Contains("Callitrichidae", dump, StringComparison.Ordinal);
        Assert.Contains("Saguinus", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Subfamily", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Tribe", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Homininae", dump, StringComparison.Ordinal);
    }

    private static string Tab(Dictionary<object, object?> model)
        => Dict(model, "tab")?.ToString() ?? "";

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("TabbedPageDemo");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("TabbedPageDemoPageApp new");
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
