// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class TriggersDemosLogicTests
{
    [OptionalSiblingAppFact("TriggersDemos")]
    public void Home_hub_lists_trigger_demos_with_material_glyphs()
    {
        var (interp, app, model) = Boot();
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Property trigger", dump, StringComparison.Ordinal);
        Assert.Contains("Data trigger", dump, StringComparison.Ordinal);
        Assert.Contains("Event trigger", dump, StringComparison.Ordinal);
        Assert.Contains("Multi-trigger", dump, StringComparison.Ordinal);
        Assert.Contains("\ue23a", dump, StringComparison.Ordinal);
        Assert.Contains("\ue6b1", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("text=•", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void Property_trigger_declares_focusBackgroundColor_amber_on_entries()
    {
        // MAUI Trigger Property=IsFocused → host focusBackgroundColor: (no focusedKey MVU).
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("propertyTriggerXaml")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("focusBackgroundColor=#F59E0B", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("focusForegroundColor=#17151F", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("focusPlaceholderColor=#3F3B4D", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("Enter name", dump, StringComparison.Ordinal);
        Assert.Contains("Enter address", dump, StringComparison.Ordinal);
        Assert.Contains("Enter city and state", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void Data_trigger_keeps_save_disabled_until_the_entry_has_text()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("dataTriggerXaml")));
        var empty = Dump(View(interp, app, model));
        Assert.Contains("enabled=False", empty, StringComparison.OrdinalIgnoreCase);
        model = Send(interp, app, model, DictMsg("setEntry", "hello"));
        var filled = Dump(View(interp, app, model));
        Assert.Contains("enabled=True", filled, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void Event_trigger_paints_non_numeric_text_red()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("eventTriggerXaml")));
        model = Send(interp, app, model, DictMsg("onTextChanged", "abc"));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("#FF0000", dump, StringComparison.OrdinalIgnoreCase);
        model = Send(interp, app, model, DictMsg("onTextChanged", "3.14"));
        dump = Dump(View(interp, app, model));
        Assert.DoesNotContain("#FF0000", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void Adaptive_device_and_orientation_pages_read_screen_metrics()
    {
        ScreenMetrics.Set(1024, 768, "landscape", "MacCatalyst");
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("adaptiveTriggerDemo")));
        var adaptive = Dump(View(interp, app, model));
        Assert.Contains("ResponsiveStack", adaptive, StringComparison.Ordinal);
        Assert.Contains("Window width:", adaptive, StringComparison.Ordinal);
        Assert.Contains("(horizontal)", adaptive, StringComparison.Ordinal);

        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("deviceStateTriggerDemo")));
        var device = Dump(View(interp, app, model));
        Assert.Contains("Running on MacCatalyst", device, StringComparison.Ordinal);

        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("orientationStateTriggerDemo")));
        var orient = Dump(View(interp, app, model));
        Assert.Contains("Landscape orientation", orient, StringComparison.Ordinal);
        Assert.Contains("#D6ECF8", orient, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void On_click_page_opens_the_display_alert_sheet()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("onClickEventTriggerXaml")));
        model = Send(interp, app, model, new StSymbol("doThisClick"));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Do this", dump, StringComparison.Ordinal);
        Assert.Contains("alert displays as well as TriggerAction", dump, StringComparison.Ordinal);
        Assert.Contains("Cool", dump, StringComparison.Ordinal);
        Assert.Contains("ModalLayer", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("TriggersDemos")]
    public void Enter_exit_actions_fade_every_entry_to_magenta_and_back_without_focus_messages()
    {
        // FadeTriggerAction EnterActions/ExitActions → animateOnFocus:/animateOnBlur: colorTo (host owns the tween).
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("pushPage", new StSymbol("enterExitActionXaml")));
        var fields = Walk(View(interp, app, model)).Where(n => n.Kind == "TextField").ToList();
        Assert.Equal(3, fields.Count);
        foreach (var field in fields)
        {
            Assert.Equal("#FF00FF", AnimValue(field, "animateOnFocus", "background"));
            Assert.Equal("#FFFFFF", AnimValue(field, "animateOnBlur", "background"));
            Assert.Equal("1000", AnimValue(field, "animateOnFocus", "ms"));
            Assert.False(field.Props.ContainsKey("onFocus"));
            Assert.False(field.Props.ContainsKey("onBlur"));
        }
    }

    private static IEnumerable<StWidgetNode> Walk(StWidgetNode node)
    {
        yield return node;
        foreach (var child in node.Children)
            foreach (var n in Walk(child))
                yield return n;
    }

    private static string? AnimValue(StWidgetNode node, string prop, string key)
    {
        if (!node.Props.TryGetValue(prop, out var raw) || raw is not Dictionary<object, object?> spec)
            return null;
        return spec.FirstOrDefault(kv => kv.Key?.ToString()?.TrimStart('#') == key).Value?.ToString();
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("TriggersDemos");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("WorkingWithTriggersApp new")!;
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

    private static Dictionary<object, object?> DictMsg(string type, object value)
        => new()
        {
            [new StSymbol("type")] = new StSymbol(type),
            [new StSymbol("value")] = value
        };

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
