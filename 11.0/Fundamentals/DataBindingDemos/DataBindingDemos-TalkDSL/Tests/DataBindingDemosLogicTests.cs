// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class DataBindingDemosLogicTests
{
    [OptionalSiblingAppFact("DataBindingDemos")]
    public void Color_selectors_seed_and_slider_drag_rebuilds_the_swatch()
    {
        var root = SiblingAppCheckout.App("DataBindingDemos");
        Assert.True(Directory.Exists(root), root);

        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("DataBindingDemosApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));

        var compiled = Push(interp, app, model, "compiledColorSelector");
        Assert.Equal("Sienna", Dict(compiled, "name")?.ToString());
        Assert.Equal("#A0522D", Dict(compiled, "color")?.ToString());
        Assert.Equal("0.05", interp.SendMessage(Dict(compiled, "hue"), "asFixed2")?.ToString());
        Assert.Equal("0.56", interp.SendMessage(Dict(compiled, "saturation"), "asFixed2")?.ToString());
        Assert.Equal("0.40", interp.SendMessage(Dict(compiled, "luminosity"), "asFixed2")?.ToString());

        var dragged = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "update:model:", new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("setHue"),
            [new StSymbol("value")] = 0.5
        }, compiled));
        Assert.NotEqual("#A0522D", Dict(dragged, "color")?.ToString());
        Assert.False(string.IsNullOrWhiteSpace(Dict(dragged, "name")?.ToString()));

        var simple = Push(interp, app, model, "simpleColorSelector");
        Assert.Equal("MediumTurquoise", Dict(simple, "name")?.ToString());

        var rgb = Push(interp, app, model, "rgbColorSelector");
        Assert.Equal("Gray", Dict(rgb, "name")?.ToString());
        Assert.Equal("#808080", Dict(rgb, "color")?.ToString());
        var redByte = interp.SendMessage(Dict(rgb, "red"), "doubleToIntRatio:", 255);
        Assert.Equal("80", interp.SendMessage(redByte, "asHex2")?.ToString());
    }

    [OptionalSiblingAppFact("DataBindingDemos")]
    public void Binding_pages_seed_and_update_the_live_bindings()
    {
        var root = SiblingAppCheckout.App("DataBindingDemos");
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("DataBindingDemosApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));

        var rotation = Push(interp, app, model, "basicXamlBinding");
        Assert.Equal(0d, Convert.ToDouble(Dict(rotation, "sliderValue")));
        rotation = Update(interp, app, rotation, "setSliderValue", 90);
        Assert.Equal(90d, Convert.ToDouble(Dict(rotation, "sliderValue")));

        var scale = Push(interp, app, model, "alternativeXamlBinding");
        Assert.Equal(1d, Convert.ToDouble(Dict(scale, "sliderValue")));

        var reverse = Push(interp, app, model, "reverseBinding");
        Assert.Equal(1d, Convert.ToDouble(Dict(reverse, "opacity")));
        reverse = Update(interp, app, reverse, "setOpacity", 0.25);
        Assert.Equal(0.25d, Convert.ToDouble(Dict(reverse, "opacity")));

        var switches = Push(interp, app, model, "switchIndicators");
        Assert.Equal(false, Dict(switches, "switch1"));
        switches = Update(interp, app, switches, "setSwitch1", true);
        Assert.Equal(true, Dict(switches, "switch1"));

        var buttons = Push(interp, app, model, "enableButtons");
        Assert.Equal("", Dict(buttons, "entry1")?.ToString());
        buttons = Update(interp, app, buttons, "setEntry1", "Maui");
        Assert.Equal("Maui", Dict(buttons, "entry1")?.ToString());
        Assert.Equal(true, interp.SendMessage(((string)Dict(buttons, "entry1")!).Length, "asIntToBool"));

        var formatting = Push(interp, app, model, "stringFormatting");
        Assert.Equal("3.1416", interp.SendMessage(Dict(formatting, "pi"), "asFixed4")?.ToString());
        Assert.False(string.IsNullOrWhiteSpace(Dict(formatting, "nowDisplay")?.ToString()));
        Assert.Equal("00:00:00", interp.SendMessage(Dict(formatting, "selectedTime"), "asTimeSpanC")?.ToString());

        var colors = Push(interp, app, model, "compiledColorList");
        var catalog = Assert.IsAssignableFrom<System.Collections.IList>(Dict(colors, "items"));
        Assert.True(catalog.Count > 100, catalog.Count.ToString());
        var first = Assert.IsType<Dictionary<object, object?>>(catalog[0]);
        colors = Update(interp, app, colors, "collectionViewSelectionChanged", first);
        Assert.Equal(Dict(first, "color")?.ToString(), Dict(colors, "color")?.ToString());

        var monkeys = Push(interp, app, model, "monkeys");
        var rows = Assert.IsAssignableFrom<System.Collections.IList>(Dict(monkeys, "monkeys"));
        Assert.True(rows.Count > 10, rows.Count.ToString());
        var baboon = Assert.IsType<Dictionary<object, object?>>(rows[0]);
        Assert.Equal("Baboon", Dict(baboon, "name")?.ToString());
        var selected = Update(interp, app, monkeys, "collectionViewSelectionChanged", baboon);
        Assert.Equal("Baboon", Dict(selected, "name")?.ToString());
        var stack = Assert.IsAssignableFrom<System.Collections.IList>(Dict(selected, "stack"));
        var top = stack[^1];
        var topName = top is StSymbol sym ? sym.Name : top?.ToString();
        Assert.Equal("monkeyDetails", topName);
    }

    private static Dictionary<object, object?> Push(
        SmalltalkInterpreter interp, object? app, Dictionary<object, object?> model, string page)
    {
        var result = interp.SendMessage(app, "update:model:", new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol("pushPage"),
            [new StSymbol("value")] = new StSymbol(page)
        }, model);
        if (result is StTransition tr)
            result = tr.Model;
        return Assert.IsType<Dictionary<object, object?>>(result);
    }

    private static Dictionary<object, object?> Update(
        SmalltalkInterpreter interp, object? app, Dictionary<object, object?> model, string type, object? value)
    {
        var result = interp.SendMessage(app, "update:model:", new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol(type),
            [new StSymbol("value")] = value
        }, model);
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
}
