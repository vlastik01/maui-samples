// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class ControlGalleryLogicTests
{
    [OptionalSiblingAppFact("ControlGallery")]
    public void Home_lists_controls_and_hero()
    {
        var (interp, app, model) = Boot();
        Assert.Equal("main", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Control Gallery", dump, StringComparison.Ordinal);
        Assert.Contains("46 controls", dump, StringComparison.Ordinal);
        Assert.Contains("dotnet_bot.png", dump, StringComparison.Ordinal);
        Assert.Contains("AbsoluteLayout", dump, StringComparison.Ordinal);
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("WebView", dump, StringComparison.Ordinal);
        Assert.Contains("Layouts", dump, StringComparison.Ordinal);
        Assert.Contains("Input", dump, StringComparison.Ordinal);
        // List ScrollView needs a finite viewport (DockPanel fillHeight) or Layouts never scroll.
        Assert.Contains("fillHeight=", dump, StringComparison.Ordinal);
        Assert.Contains("ScrollView ", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Search_and_filter_narrow_the_list()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("setSearch")), ("value", "button")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("ImageButton", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("AbsoluteLayout", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setSearch")), ("value", "")));
        model = Send(interp, app, model, Dict(("type", Sym("selectFilter")), ("value", "Web")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("WebView", dump, StringComparison.Ordinal);
        Assert.Contains("BlazorWebView", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("AbsoluteLayout", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_button_demo_and_pop()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("buttonDemo"))));
        Assert.Equal("buttonDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Button", dump, StringComparison.Ordinal);
        Assert.Contains("INPUT", dump, StringComparison.Ordinal);
        Assert.Contains("0 button clicks", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("buttonClicked"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("1 button click", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("1 button clicks", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("buttonClicked"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("2 button clicks", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("pop"));
        Assert.Equal("main", Top(model));
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_radio_button_demo_shows_choice()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("radioButtonDemo"))));
        Assert.Equal("radioButtonDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("RadioButton", dump, StringComparison.Ordinal);
        Assert.Contains("You have chosen:", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("selectColorChoice")), ("value", "Green")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("You have chosen: Green", dump, StringComparison.Ordinal);
        Assert.Contains("isChecked=True", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("selectFruitChoice")), ("value", "Banana")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("You have chosen: Banana", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_picker_demo_lists_colors()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("pickerDemo"))));
        Assert.Equal("pickerDemo", Top(model));
        var tree = View(interp, app, model);
        var dump = Dump(tree);
        Assert.Contains("Picker", dump, StringComparison.Ordinal);
        Assert.Contains("title=Color", dump, StringComparison.Ordinal);
        var picker = FindKind(tree, "Picker");
        Assert.NotNull(picker);
        var items = Assert.IsAssignableFrom<System.Collections.IList>(Prop(picker!, "items"));
        Assert.Equal(16, items.Count);
        Assert.Contains("Aqua", items.Cast<object?>().Select(o => o?.ToString()));
        Assert.Contains("Yellow", items.Cast<object?>().Select(o => o?.ToString()));

        model = Send(interp, app, model, Dict(("type", Sym("selectColor")), ("value", "Red")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("selectedItem=Red", dump, StringComparison.Ordinal);
        Assert.Contains("#FF0000", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_image_button_demo_and_click()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("imageButtonDemo"))));
        Assert.Equal("imageButtonDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("ImageButton", dump, StringComparison.Ordinal);
        Assert.Contains("dotnet_bot.png", dump, StringComparison.Ordinal);
        Assert.Contains("height=160", dump, StringComparison.Ordinal);
        Assert.Contains("0 ImageButton clicks", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("imageButtonClicked"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("1 ImageButton click", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("1 ImageButton clicks", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("imageButtonClicked"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("2 ImageButton clicks", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_slider_demo_and_drag_updates_label()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("sliderDemo"))));
        Assert.Equal("sliderDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Slider", dump, StringComparison.Ordinal);
        Assert.Contains("Slider value is", dump, StringComparison.Ordinal);
        Assert.Contains("0.0", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setValue")), ("value", 42.5)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Slider value is 42.5", dump, StringComparison.Ordinal);
        Assert.Contains("value=42.5", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_stepper_demo_and_step_updates_label()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("stepperDemo"))));
        Assert.Equal("stepperDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Stepper", dump, StringComparison.Ordinal);
        Assert.Contains("Stepper value is", dump, StringComparison.Ordinal);
        Assert.Contains("increment=0.1", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setValue")), ("value", 1.5)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Stepper value is 1.5", dump, StringComparison.Ordinal);
        Assert.Contains("value=1.5", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_switch_demo_and_toggle_updates_label()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("switchDemo"))));
        Assert.Equal("switchDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Switch", dump, StringComparison.Ordinal);
        Assert.Contains("Switch is now False", dump, StringComparison.Ordinal);
        Assert.Contains("isOn=False", dump, StringComparison.OrdinalIgnoreCase);

        model = Send(interp, app, model, Dict(("type", Sym("setIsToggled")), ("value", true)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("Switch is now True", dump, StringComparison.Ordinal);
        Assert.Contains("isOn=True", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_box_view_demo_shows_filled_rectangle()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("boxViewDemo"))));
        Assert.Equal("boxViewDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("BoxView", dump, StringComparison.Ordinal);
        Assert.Contains("#0284C7", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("width=150", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("height=150", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("cornerRadius=24", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_activity_indicator_demo_and_toggle_isRunning()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("activityIndicatorDemo"))));
        Assert.Equal("activityIndicatorDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Spinner", dump, StringComparison.Ordinal);
        Assert.Contains("isRunning=True", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("IsRunning", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setIsRunning")), ("value", false)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("isRunning=False", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_search_bar_demo_and_search_margin()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("searchBarDemo"))));
        Assert.Equal("searchBarDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("SearchBar", dump, StringComparison.Ordinal);
        Assert.Contains("searchBar=", dump, StringComparison.Ordinal);
        Assert.Contains("Results appear here. Try searching for Color or Margin.", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setSearchQuery")), ("value", "Margin")));
        model = Send(interp, app, model, Sym("search"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("type defines a property named Margin", dump, StringComparison.Ordinal);
        Assert.Contains("Thickness", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setSearchQuery")), ("value", "NoSuchProp")));
        model = Send(interp, app, model, Sym("search"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("No .NET MAUI properties with the name of NoSuchProp were found", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Grid_demo_uses_star_tracks_and_spans()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("gridDemo"))));
        Assert.Equal("gridDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        // Page chrome must DockPanel-fill so Grid * rows get leftover height (not StackPanel).
        Assert.Contains("DockPanel ", dump, StringComparison.Ordinal);
        Assert.Contains("fillHeight=", dump, StringComparison.Ordinal);
        Assert.Contains("Grid ", dump, StringComparison.Ordinal);
        Assert.Contains("columnWidths=auto,*,100", dump, StringComparison.Ordinal);
        Assert.Contains("rowHeights=auto,*,100", dump, StringComparison.Ordinal);
        Assert.Contains("rowSpan=2", dump, StringComparison.Ordinal);
        Assert.Contains("columnSpan=2", dump, StringComparison.Ordinal);
        Assert.Contains("Leftover space", dump, StringComparison.Ordinal);
        Assert.Contains("Fixed 100x100", dump, StringComparison.Ordinal);
    }

    private static string Top(Dictionary<object, object?> model)
    {
        var stack = Assert.IsType<List<object?>>(Dict(model, "stack"));
        var top = stack[^1];
        return (top is StSymbol s ? s.Name : top?.ToString() ?? "").TrimStart('#');
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("ControlGallery");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("ControlGalleryApp new");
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

    private static StSymbol Sym(string name) => new(name);

    private static Dictionary<object, object?> Dict(params (string key, object? value)[] pairs)
    {
        var d = new Dictionary<object, object?>();
        foreach (var (k, v) in pairs)
            d[new StSymbol(k)] = v;
        return d;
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

    private static StWidgetNode? FindKind(StWidgetNode node, string kind)
    {
        if (string.Equals(node.Kind, kind, StringComparison.OrdinalIgnoreCase))
            return node;
        foreach (var child in node.Children)
        {
            var hit = FindKind(child, kind);
            if (hit is not null)
                return hit;
        }
        return null;
    }

    private static object? Prop(StWidgetNode node, string key)
    {
        foreach (var kv in node.Props)
        {
            if (string.Equals(kv.Key, key, StringComparison.OrdinalIgnoreCase))
                return kv.Value;
        }
        return null;
    }
}
