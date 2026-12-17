// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class DataTemplatesLogicTests
{
    [OptionalSiblingAppFact("DataTemplates")]
    public void Push_seeds_each_demo_list_from_the_destination_page()
    {
        var root = SiblingAppCheckout.App("DataTemplates");
        Assert.True(Directory.Exists(root), root);

        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("DataTemplatesApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));

        var names = Push(interp, app, model, "withoutDataTemplate");
        Assert.Equal(new[] { "Steve", "John", "Tom", "Lucas", "Tariq", "Jane" }, StringItems(names));

        var people = Push(interp, app, model, "withDataTemplate");
        var steve = Assert.IsType<Dictionary<object, object?>>(Items(people)[0]);
        Assert.Equal("Steve", Dict(steve, "name")?.ToString());
        Assert.Equal("21", Dict(steve, "age")?.ToString());

        var selector = Push(interp, app, model, "withDataTemplateSelector");
        var kath = Assert.IsType<Dictionary<object, object?>>(Items(selector)[0]);
        Assert.Equal("Kath", Dict(kath, "name")?.ToString());
        Assert.Equal("1985", Dict(kath, "dateOfBirthYear")?.ToString());
        Assert.Equal("11/20/1985", Dict(kath, "dateOfBirth")?.ToString());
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

    private static List<object?> Items(Dictionary<object, object?> model)
        => Assert.IsType<List<object?>>(Dict(model, "items"));

    private static string[] StringItems(Dictionary<object, object?> model)
        => Items(model).Select(x => x?.ToString() ?? "").ToArray();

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
