// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class NavigationPageTitleViewLogicTests
{
    [OptionalSiblingAppFact("NavigationPageTitleView")]
    public void Menu_lists_three_demos()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("menu", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Title views", dump, StringComparison.Ordinal);
        Assert.Contains("Cross-Platform TitleView", dump, StringComparison.Ordinal);
        Assert.Contains("iOS Extended TitleView", dump, StringComparison.Ordinal);
        Assert.Contains("Android Extended TitleView", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("NavigationPageTitleView")]
    public void Cycle_title_view_updates_name_and_chrome()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("openTitleView"));
        Assert.Equal("titleView", Route(model));
        Assert.Equal(0, ToInt(Dict(model, "titleViewIndex")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Cross-platform TitleView", dump, StringComparison.Ordinal);
        Assert.Contains("Slider", dump, StringComparison.Ordinal);
        Assert.Contains("Set in XAML", dump, StringComparison.Ordinal);
        Assert.Contains("Cycle TitleView", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("cycleTitleView"));
        Assert.Equal(1, ToInt(Dict(model, "titleViewIndex")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("SearchBar", dump, StringComparison.Ordinal);
        Assert.Contains("View 1 of 15", dump, StringComparison.Ordinal);

        for (var i = 0; i < 14; i++)
            model = Send(interp, app, model, new StSymbol("cycleTitleView"));
        Assert.Equal(15, ToInt(Dict(model, "titleViewIndex")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("TimePicker", dump, StringComparison.Ordinal);
        Assert.Contains("View 15 of 15", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("cycleTitleView"));
        Assert.Equal(1, ToInt(Dict(model, "titleViewIndex")));
    }

    [OptionalSiblingAppFact("NavigationPageTitleView")]
    public void Ios_and_android_extended_return_to_menu()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("openIosExtended"));
        Assert.Equal("iosExtended", Route(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Extended navigation bar", dump, StringComparison.Ordinal);
        Assert.Contains("PrefersLargeTitles", dump, StringComparison.Ordinal);
        Assert.Contains("My Page Title", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("returnMenu"));
        Assert.Equal("menu", Route(model));

        model = Send(interp, app, model, new StSymbol("openAndroidExtended"));
        Assert.Equal("androidExtended", Route(model));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Extended TitleView", dump, StringComparison.Ordinal);
        Assert.Contains("My TitleView", dump, StringComparison.Ordinal);
        Assert.Contains("70 units high", dump, StringComparison.Ordinal);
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
        var root = SiblingAppCheckout.App("NavigationPageTitleView");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("NavigationPageTitleViewApp new");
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
