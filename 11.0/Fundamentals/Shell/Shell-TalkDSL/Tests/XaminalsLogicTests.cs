// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class XaminalsLogicTests
{
    [OptionalSiblingAppFact("Shell")]
    public void Cats_shell_shows_list_search_and_bottom_tabs()
    {
        var (interp, app, model) = Boot();
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Flyout", dump, StringComparison.Ordinal);
        Assert.Contains("Hamburger", dump, StringComparison.Ordinal);
        Assert.Contains("Cats", dump, StringComparison.Ordinal);
        Assert.Contains("Search cats", dump, StringComparison.Ordinal);
        Assert.Contains("Curious, independent and endlessly photogenic", dump, StringComparison.Ordinal);
        Assert.Contains("Abyssinian", dump, StringComparison.Ordinal);
        Assert.Contains("Ethiopia", dump, StringComparison.Ordinal);
        Assert.Contains("cat.png", dump, StringComparison.Ordinal);
        Assert.Contains("Domestic", dump, StringComparison.Ordinal);
        Assert.Contains("Monkeys", dump, StringComparison.Ordinal);
        Assert.Contains("Elephants", dump, StringComparison.Ordinal);
        Assert.Contains("Bears", dump, StringComparison.Ordinal);
        Assert.Contains("Dogs", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("[Unsupported MAUI control", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("TODO migration gap", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("Shell")]
    public void Flyout_about_and_help_and_detail_navigation()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("toggleFlyout"));
        Assert.True(Dict(model, "isFlyoutOpen") as bool? ?? false);
        var open = Dump(View(interp, app, model));
        Assert.Contains("A .NET MAUI Shell sample", open, StringComparison.Ordinal);
        Assert.Contains("house_with_garden.png", open, StringComparison.Ordinal);
        Assert.Contains("Help", open, StringComparison.Ordinal);
        Assert.Contains("Xaminals", open, StringComparison.Ordinal);

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectFlyoutItem"),
            [new StSymbol("value")] = "About"
        });
        Assert.False(Dict(model, "isFlyoutOpen") as bool? ?? true);
        var about = Dump(View(interp, app, model));
        Assert.Contains("Learn more about Shell", about, StringComparison.Ordinal);
        Assert.Contains("WHAT THIS SAMPLE SHOWS", about, StringComparison.Ordinal);
        Assert.Contains("dotnet_bot.png", about, StringComparison.Ordinal);
        Assert.DoesNotContain("Search cats", about, StringComparison.Ordinal);

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectBottomTab"),
            [new StSymbol("value")] = "Monkeys"
        });
        var monkeys = Dump(View(interp, app, model));
        Assert.Contains("Baboon", monkeys, StringComparison.Ordinal);
        Assert.Contains("Search monkeys", monkeys, StringComparison.Ordinal);

        var baboon = ((System.Collections.IList)Dict(model, "monkeys")!)[0];
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectAnimal"),
            [new StSymbol("value")] = baboon
        });
        var detail = Dump(View(interp, app, model));
        Assert.Contains("Monkey Details", detail, StringComparison.Ordinal);
        Assert.Contains("Baboon", detail, StringComparison.Ordinal);
        Assert.Contains("ABOUT", detail, StringComparison.Ordinal);
        Assert.Contains("globe.png", detail, StringComparison.Ordinal);
        Assert.Contains("back.png", detail, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("back"));
        var back = Dump(View(interp, app, model));
        Assert.Contains("Search monkeys", back, StringComparison.Ordinal);
        Assert.DoesNotContain("Monkey Details", back, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("Shell")]
    public void Search_filters_the_current_list()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("setSearchQuery"),
            [new StSymbol("value")] = "sphynx"
        });
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Sphynx", dump, StringComparison.Ordinal);
        Assert.Contains("Abyssinian", dump, StringComparison.Ordinal);
        Assert.Contains("Search cats", dump, StringComparison.Ordinal);
    }

    private static (SmalltalkInterpreter Interp, object App, Dictionary<object, object?> Model) Boot()
    {
        var root = SiblingAppCheckout.App("Shell");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("XaminalsApp new")!;
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));
        return (interp, app, model);
    }

    private static StWidgetNode View(SmalltalkInterpreter interp, object app, Dictionary<object, object?> model)
        => Assert.IsType<StWidgetNode>(interp.SendMessage(app, "view:dispatch:", model, null));

    private static Dictionary<object, object?> Send(SmalltalkInterpreter interp, object app, Dictionary<object, object?> model, object msg)
    {
        var result = interp.SendMessage(app, "update:model:", msg, model);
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
        var parts = new List<string> { node.Kind };
        foreach (var kv in node.Props)
            parts.Add(kv.Key + "=" + kv.Value);
        foreach (var child in node.Children)
            parts.Add(Dump(child));
        return string.Join("\n", parts);
    }
}
