// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class TabbedPageWithNavigationPageLogicTests
{
    [OptionalSiblingAppFact("TabbedPageWithNavigationPage")]
    public void Root_shows_today_appointments_and_tabs()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("Today", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("TABBEDPAGE · CONTENTPAGE", dump, StringComparison.Ordinal);
        Assert.Contains("Today", dump, StringComparison.Ordinal);
        Assert.Contains("Team stand-up", dump, StringComparison.Ordinal);
        Assert.Contains("today.png", dump, StringComparison.Ordinal);
        Assert.Contains("schedule.png", dump, StringComparison.Ordinal);
        Assert.Contains("settings.png", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageWithNavigationPage")]
    public void Schedule_push_upcoming_then_pop_keeps_tab_bar()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Schedule"
        });
        Assert.Equal("Schedule", Tab(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("This week", dump, StringComparison.Ordinal);
        Assert.Contains("Design review", dump, StringComparison.Ordinal);
        Assert.Contains("Upcoming Appointments", dump, StringComparison.Ordinal);
        Assert.Contains("schedule.png", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("pushUpcoming"));
        Assert.Equal("upcoming", Route(model).TrimStart('#'));
        dump = Dump(View(interp, app, model));
        Assert.Contains("NAVIGATIONPAGE · PUSHASYNC", dump, StringComparison.Ordinal);
        Assert.Contains("Quarterly planning", dump, StringComparison.Ordinal);
        Assert.Contains("Back", dump, StringComparison.Ordinal);
        Assert.Contains("schedule.png", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new StSymbol("popSchedule"));
        Assert.Equal("thisWeek", Route(model).TrimStart('#'));
        dump = Dump(View(interp, app, model));
        Assert.Contains("This week", dump, StringComparison.Ordinal);
        Assert.Contains("Upcoming Appointments", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TabbedPageWithNavigationPage")]
    public void Settings_shows_rows_and_toggles()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("selectTab"),
            [new StSymbol("value")] = "Settings"
        });
        Assert.Equal("Settings", Tab(model));
        Assert.True(Dict(model, "notificationsOn") is true);
        Assert.False(Dict(model, "weekNumbersOn") is true);

        var dump = Dump(View(interp, app, model));
        Assert.Contains("Notifications", dump, StringComparison.Ordinal);
        Assert.Contains("Default reminder", dump, StringComparison.Ordinal);
        Assert.Contains("15 min", dump, StringComparison.Ordinal);
        Assert.Contains("Week starts on", dump, StringComparison.Ordinal);
        Assert.Contains("Show week numbers", dump, StringComparison.Ordinal);
        Assert.Contains("settings.png", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("setWeekNumbers"),
            [new StSymbol("value")] = true
        });
        Assert.True(Dict(model, "weekNumbersOn") is true);
    }

    private static string Tab(Dictionary<object, object?> model)
        => Dict(model, "tab")?.ToString() ?? "";

    private static string Route(Dictionary<object, object?> model)
        => Dict(model, "scheduleRoute")?.ToString() ?? "";

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("TabbedPageWithNavigationPage");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("TabbedPageWithNavigationPageApp new");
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
