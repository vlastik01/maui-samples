// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class LocalizationDemoLogicTests
{
    [OptionalSiblingAppFact("Localization")]
    public void Notes_page_uses_resx_strings_and_settings_toggles_rtl()
    {
        var root = SiblingAppCheckout.App("Localization");
        Assert.True(Directory.Exists(root), root);

        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("LocalizationDemoApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));

        var view = Assert.IsType<StWidgetNode>(interp.SendMessage(app, "view:dispatch:", model, null));
        var dump = Dump(view);
        Assert.Contains("Notes", dump, StringComparison.Ordinal);
        Assert.Contains("e.g. Get Milk", dump, StringComparison.Ordinal);
        Assert.Contains("Add Note", dump, StringComparison.Ordinal);
        Assert.Contains("pressedBackgroundColor", dump, StringComparison.Ordinal);
        Assert.Contains("3E1DB0", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("flag.png", dump, StringComparison.Ordinal);
        var flagAt = dump.IndexOf("flag.png", StringComparison.Ordinal);
        Assert.True(flagAt >= 0);
        var flagSlice = dump.Substring(Math.Max(0, flagAt - 220), Math.Min(260, dump.Length - Math.Max(0, flagAt - 220)));
        Assert.Contains("padding=0", flagSlice, StringComparison.Ordinal);
        Assert.Contains("cornerRadius=8", flagSlice, StringComparison.Ordinal);
        Assert.DoesNotContain("{x:Static", dump, StringComparison.Ordinal);
        Assert.Contains(System.Globalization.CultureInfo.CurrentUICulture.NativeName.ToUpperInvariant(), dump, StringComparison.Ordinal);
        Assert.Contains("noteText", dump, StringComparison.Ordinal);

        var typed = Update(interp, app, model, "setNoteText", "Get Milk");
        var added = Update(interp, app, typed, "addNote", null);
        var notes = Assert.IsAssignableFrom<System.Collections.IList>(Dict(added, "notes"));
        Assert.Contains("Get Milk", notes.Cast<object?>().Select(x => x?.ToString()));
        Assert.Equal("", Dict(added, "noteText")?.ToString());
        var addedView = Assert.IsType<StWidgetNode>(interp.SendMessage(app, "view:dispatch:", added, null));
        Assert.Contains("Get Milk", Dump(addedView), StringComparison.Ordinal);

        var pushed = Update(interp, app, model, "pushPage", new StSymbol("settings"));
        var stack = Assert.IsAssignableFrom<System.Collections.IList>(Dict(pushed, "stack"));
        var top = stack[^1];
        var topName = top is StSymbol sym ? sym.Name : top?.ToString();
        Assert.Equal("settings", topName);

        var rtl = Update(interp, app, pushed, "setRtlFlow", true);
        Assert.Equal(true, Dict(rtl, "rtlFlow"));
        var settings = Assert.IsType<StWidgetNode>(interp.SendMessage(app, "view:dispatch:", rtl, null));
        Assert.Contains("Right to left", Dump(settings), StringComparison.Ordinal);
        Assert.Contains("rtl", Dump(settings), StringComparison.OrdinalIgnoreCase);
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
