// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ClassHierarchyLogicTests
{
    [OptionalSiblingAppFact("ClassHierarchy")]
    public void Renders_full_maui_controls_hierarchy_with_header_legend_and_indentation()
    {
        var (interp, app, model) = Boot();
        var entries = Assert.IsType<List<object?>>(Dict(model, "entries"));
        Assert.True(entries.Count >= 500, $"Expected full Microsoft.Maui.Controls hierarchy, got {entries.Count} entries.");

        var root = View(interp, app, model);
        Assert.Equal("VerticalStack", root.Kind);
        Assert.Equal(true, root.Props["equalChildren"]);
        Assert.Equal(2, root.Children.Count);

        var dump = Dump(root);
        Assert.Contains(".NET MAUI · REFLECTION", dump, StringComparison.Ordinal);
        Assert.Contains("Class hierarchy", dump, StringComparison.Ordinal);
        Assert.Contains("Abstract or static classes", dump, StringComparison.Ordinal);
        Assert.Contains("Other types", dump, StringComparison.Ordinal);
        Assert.Contains($"{entries.Count} types", dump, StringComparison.Ordinal);
        Assert.Contains("System.Object", dump, StringComparison.Ordinal);
        Assert.Contains("BindableObject", dump, StringComparison.Ordinal);
        Assert.Contains("VisualElement", dump, StringComparison.Ordinal);
        Assert.Contains("View", dump, StringComparison.Ordinal);
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("Label", dump, StringComparison.Ordinal);

        // Verify indentation + abstract highlighting on concrete rows.
        var listSurface = root.Children[1];
        Assert.Equal("Card", listSurface.Kind);
        var scroll = Assert.Single(listSurface.Children);
        Assert.Equal("ScrollView", scroll.Kind);
        var rowsStack = Assert.Single(scroll.Children);
        Assert.Equal(entries.Count, rowsStack.Children.Count);

        var objectRow = rowsStack.Children[0];
        Assert.Equal("System.Object", objectRow.Props["text"]);
        Assert.Equal("0,0,0,0", objectRow.Props["margin"]);
        Assert.Equal("InterRegular", objectRow.Props["fontFamily"]);

        var bindableRow = rowsStack.Children.First(c => Equals(c.Props.GetValueOrDefault("text"), "BindableObject"));
        Assert.Equal("20,0,0,0", bindableRow.Props["margin"]);
        Assert.Equal("InterSemiBold", bindableRow.Props["fontFamily"]);
        Assert.Contains("#512BD4", bindableRow.Props["color"]?.ToString(), StringComparison.Ordinal);

        var elementRow = rowsStack.Children.First(c => Equals(c.Props.GetValueOrDefault("text"), "Element"));
        Assert.Equal("InterSemiBold", elementRow.Props["fontFamily"]);
        Assert.Equal("40,0,0,0", elementRow.Props["margin"]);

        var viewRow = rowsStack.Children.First(c => Equals(c.Props.GetValueOrDefault("text"), "View"));
        Assert.Equal("InterRegular", viewRow.Props["fontFamily"]);
        Assert.NotEqual("0,0,0,0", viewRow.Props["margin"]);

        // Hot-reload resilience: even if Live holds a pre-remigrate model lacking #entries,
        // view:dispatch: must still populate the count and all hierarchy rows.
        var staleModel = new Dictionary<object, object?> { [new StSymbol("title")] = "Migrated MAUI App" };
        var staleRoot = View(interp, app, staleModel);
        var staleDump = Dump(staleRoot);
        Assert.Contains($"{entries.Count} types", staleDump, StringComparison.Ordinal);
        Assert.Contains("System.Object", staleDump, StringComparison.Ordinal);
        Assert.Contains("AccessibilityExtensions", staleDump, StringComparison.Ordinal);
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ClassHierarchy");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ClassHierarchyApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));
        return (interp, app!, model);
    }

    private static StWidgetNode View(SmalltalkInterpreter interp, object app, Dictionary<object, object?> model)
        => Assert.IsType<StWidgetNode>(
            interp.SendMessage(app, "view:dispatch:", model, interp.Evaluate("[ :msg | msg ]")));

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
