// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class BrushesDemosLogicTests
{
    [OptionalSiblingAppFact("BrushesDemos")]
    public void Menu_lists_six_demos()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("menu", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Brushes", dump, StringComparison.Ordinal);
        Assert.Contains("6 demos", dump, StringComparison.Ordinal);
        Assert.Contains("SolidColorBrush", dump, StringComparison.Ordinal);
        Assert.Contains("LinearGradientBrush", dump, StringComparison.Ordinal);
        Assert.Contains("RadialGradientBrush", dump, StringComparison.Ordinal);
        Assert.Contains("CSS gradients", dump, StringComparison.Ordinal);
        Assert.Contains("Update brushes at runtime", dump, StringComparison.Ordinal);
        Assert.Contains("dotnet_bot.png", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("BrushesDemos")]
    public void Solid_and_linear_pages_show_swatches()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("openSolid"));
        Assert.Equal("solid", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("SolidColorBrush", dump, StringComparison.Ordinal);
        Assert.Contains("#4B0082", dump, StringComparison.Ordinal);
        Assert.Contains("Brush.Indigo", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("pop"));
        model = Send(interp, app, model, new StSymbol("openLinear"));
        Assert.Equal("linear", Route(model));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Horizontal", dump, StringComparison.Ordinal);
        Assert.Contains("Diagonal", dump, StringComparison.Ordinal);
        Assert.Contains("Four gradient stops", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("BrushesDemos")]
    public void All_solid_lists_indigo_and_update_ticks()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("openAllSolid"));
        Assert.Equal("allSolid", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Indigo", dump, StringComparison.Ordinal);
        Assert.Contains("#FF4B0082", dump, StringComparison.Ordinal);
        Assert.Contains("AliceBlue", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("pop"));
        model = Send(interp, app, model, new StSymbol("openUpdate"));
        Assert.Equal("update", Route(model));
        Assert.Equal(0, ToInt(Dict(model, "tick")));
        model = Send(interp, app, model, new StSymbol("tickBrushes"));
        Assert.Equal(1, ToInt(Dict(model, "tick")));
        Assert.NotNull(Dict(model, "solidA"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("every second", dump, StringComparison.Ordinal);
        Assert.Contains("Radial gradient", dump, StringComparison.Ordinal);
    }

    private static string Route(Dictionary<object, object?> model)
        => (Dict(model, "route")?.ToString() ?? "").TrimStart('#');

    private static int ToInt(object? v)
        => v switch
        {
            int i => i,
            long l => (int)l,
            _ => Convert.ToInt32(v)
        };

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("BrushesDemos");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("BrushesDemosApp new");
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
