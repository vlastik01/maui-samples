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
        Assert.Contains("backgroundBrushMid=#6E3FF3", dump, StringComparison.Ordinal);
        Assert.Contains("horizontalScrollBarVisibility=#never", dump, StringComparison.Ordinal);
        Assert.Contains("LAYOUTS", dump, StringComparison.Ordinal);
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
    public void Open_checkbox_demo_renders_checkbox_and_toggles_label()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("checkBox"))));
        Assert.Equal("checkBox", Top(model));
        var tree = View(interp, app, model);
        Assert.NotNull(FindKind(tree, "CheckBox"));
        var dump = Dump(tree);
        Assert.Contains("CheckBox is now False", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("CheckBox is now True", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setIsChecked")), ("value", true)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("CheckBox is now True", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("CheckBox is now False", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("setIsChecked")), ("value", false)));
        dump = Dump(View(interp, app, model));
        Assert.Contains("CheckBox is now False", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_date_picker_demo_displays_and_updates_date()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("datePickerDemo"))));
        Assert.Equal("datePickerDemo", Top(model));
        var tree = View(interp, app, model);
        var picker = FindKind(tree, "DatePicker");
        Assert.NotNull(picker);
        Assert.Equal("D", Prop(picker!, "format")?.ToString());
        Assert.False(string.IsNullOrWhiteSpace(Prop(picker!, "value")?.ToString()));

        model = Send(interp, app, model, Dict(("type", Sym("setSelectedDate")), ("value", "2026-12-25")));
        picker = FindKind(View(interp, app, model), "DatePicker");
        Assert.Equal("2026-12-25", Prop(picker!, "value")?.ToString());
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_time_picker_demo_displays_and_updates_time()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("timePickerDemo"))));
        Assert.Equal("timePickerDemo", Top(model));
        var tree = View(interp, app, model);
        var tp = FindKind(tree, "TimePicker");
        Assert.NotNull(tp);
        Assert.Equal("T", Prop(tp!, "format")?.ToString());
        Assert.Equal("12:00:00 AM", Prop(tp!, "value")?.ToString());

        model = Send(interp, app, model, Dict(("type", Sym("setSelectedTime")), ("value", "2:30:00 PM")));
        tp = FindKind(View(interp, app, model), "TimePicker");
        Assert.Equal("2:30:00 PM", Prop(tp!, "value")?.ToString());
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
    public void Open_indicator_view_demo_tracks_position_dots()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("indicatorViewDemo"))));
        Assert.Equal("indicatorViewDemo", Top(model));
        Assert.Equal(0, Convert.ToInt32(Dict(model, "indicatorIndex")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Monkey", dump, StringComparison.Ordinal);
        // MaximumVisible 12 — sixteen animals still cap at 12 dots.
        Assert.True(
            System.Text.RegularExpressions.Regex.Matches(dump, "width=12").Count >= 12,
            "expected IndicatorView dots");

        model = Send(interp, app, model, Dict(("type", Sym("selectCarouselItem")), ("value", "Lion")));
        Assert.Equal("Lion", Dict(model, "selectedItem")?.ToString());
        Assert.Equal(3, Convert.ToInt32(Dict(model, "indicatorIndex"))); // 0=Monkey … 3=Lion

        model = Send(interp, app, model, Dict(("type", Sym("selectIndicator")), ("value", 1)));
        Assert.Equal(1, Convert.ToInt32(Dict(model, "indicatorIndex")));
        // Dot 1 → proportional page (16 cards / 12 dots), not page 1.
        Assert.Equal("Orangutan", Dict(model, "selectedItem")?.ToString());
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_refresh_view_demo_shows_wrap_grid_and_hint_count()
    {
        var (interp, app, model) = Boot();
        var page = interp.Instantiate("RefreshViewDemoPageApp");
        var pageModel = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(page, "init"));
        Assert.Equal(50, Assert.IsType<List<object?>>(Dict(pageModel, "items")).Count);

        var dump = Dump(View(interp, page!, pageModel));
        Assert.Contains("RefreshView", dump, StringComparison.Ordinal);
        Assert.Contains("WrapStack", dump, StringComparison.Ordinal);
        Assert.Contains("Pull down to add items. Number of items: 50", dump, StringComparison.Ordinal);
        Assert.Contains("Item 1", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Refresh items", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("Items after refresh", dump, StringComparison.Ordinal);

        var after = Send(interp, page!, pageModel, Dict(("type", Sym("refresh"))));
        Assert.True(Dict(after, "isRefreshing") is true);

        after = Send(interp, page!, after, Dict(("type", Sym("refreshDone"))));
        Assert.False(Dict(after, "isRefreshing") is true);
        Assert.Equal(100, Assert.IsType<List<object?>>(Dict(after, "items")).Count);
        dump = Dump(View(interp, page!, after));
        Assert.Contains("Number of items: 100", dump, StringComparison.Ordinal);

        // Shell openControl must seed refresh items onto the shared gallery model.
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("refreshViewDemo"))));
        Assert.Equal("refreshViewDemo", Top(model));
        Assert.Equal(50, Assert.IsType<List<object?>>(Dict(model, "items")).Count);
        Assert.Contains("Item 1", Dump(View(interp, app, model)), StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_swipe_view_demo_shows_animals_and_swipe_not_inline_delete()
    {
        var (interp, app, model) = Boot();
        var page = interp.Instantiate("SwipeViewDemoPageApp");
        var pageModel = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(page, "init"));
        var items = Assert.IsType<List<object?>>(Dict(pageModel, "items"));
        Assert.True(items.Count >= 3);

        var dump = Dump(View(interp, page!, pageModel));
        Assert.Contains("SwipeView", dump, StringComparison.Ordinal);
        Assert.Contains("rightItems=", dump, StringComparison.Ordinal);
        Assert.Contains("Monkey", dump, StringComparison.Ordinal);
        Assert.Contains("Swipe an item to the left to delete it.", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("actions shown inline on Live", dump, StringComparison.Ordinal);

        var firstName = Dict(Assert.IsType<Dictionary<object, object?>>(items[0]!), "name")?.ToString() ?? "Monkey";
        var after = Send(interp, page!, pageModel, Dict(("type", Sym("deleteAnimal")), ("value", firstName)));
        var remaining = Assert.IsType<List<object?>>(Dict(after, "items"));
        Assert.Equal(items.Count - 1, remaining.Count);
        Assert.DoesNotContain(firstName, Dump(View(interp, page!, after)), StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("swipeViewDemo"))));
        Assert.Equal("swipeViewDemo", Top(model));
        dump = Dump(View(interp, app, model));
        Assert.Contains("SwipeView", dump, StringComparison.Ordinal);
        Assert.Contains("Monkey", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_collection_view_demo_uses_two_column_grid()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("collectionViewDemo"))));
        Assert.Equal("collectionViewDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Grid ", dump, StringComparison.Ordinal);
        Assert.Contains("columnWidths=*,*", dump, StringComparison.Ordinal);
        Assert.Contains("Monkey", dump, StringComparison.Ordinal);
        Assert.Contains("Gorilla", dump, StringComparison.Ordinal);
        Assert.Contains("monkey.png", dump, StringComparison.OrdinalIgnoreCase);
        // Two animals share one Grid row (column 0 and 1), not a single-column stack.
        Assert.Contains("column=0", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("column=1", dump, StringComparison.OrdinalIgnoreCase);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_carousel_demo_shows_animal_cards()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("carouselViewDemo"))));
        Assert.Equal("carouselViewDemo", Top(model));
        var animals = Assert.IsType<List<object?>>(Dict(model, "animals"));
        Assert.True(animals.Count >= 8, $"expected AnimalData seed, got {animals.Count}");
        var dump = Dump(View(interp, app, model));
        Assert.Contains("ScrollView", dump, StringComparison.Ordinal);
        Assert.Contains("orientation=#horizontal", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("Monkey", dump, StringComparison.Ordinal);
        Assert.Contains("monkey.png", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("Gorilla", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Dict(("type", Sym("selectCarouselItem")), ("value", "Lion")));
        Assert.Equal("Lion", Dict(model, "selectedItem")?.ToString());
        Assert.Contains("Selected Lion", Dict(model, "status")?.ToString() ?? "", StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_progress_bar_demo_advances_on_tick()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("progressBarDemo"))));
        Assert.Equal("progressBarDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("ProgressBar", dump, StringComparison.Ordinal);
        Assert.Contains("progress=0", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("0% complete", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Sym("progressTick"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("progress=0.01", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("1% complete", dump, StringComparison.Ordinal);

        for (var i = 0; i < 50; i++)
            model = Send(interp, app, model, Sym("progressTick"));
        dump = Dump(View(interp, app, model));
        Assert.Contains("51% complete", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_image_demo_shows_campus_source()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("imageDemo"))));
        Assert.Equal("imageDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Image", dump, StringComparison.Ordinal);
        Assert.Contains("campus.jpg", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("height=260", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("aspect=", dump, StringComparison.OrdinalIgnoreCase);
        Assert.Contains("fill", dump, StringComparison.OrdinalIgnoreCase);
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

    [OptionalSiblingAppFact("ControlGallery")]
    public void IndicatorView_carousel_position_and_dots_sync()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("indicatorViewDemo"))));
        Assert.Equal("indicatorViewDemo", Top(model));
        var tree = View(interp, app, model);
        var dump = Dump(tree);
        Assert.Contains("carouselPosition=", dump, StringComparison.Ordinal);
        Assert.Contains("carouselDotCount=12", dump, StringComparison.Ordinal);
        Assert.Contains("onCarouselPosition=", dump, StringComparison.Ordinal);
        Assert.Contains("animationKey=#indicatorCarousel", dump, StringComparison.Ordinal);
        Assert.Contains("pageKey=#indicatorDots0", dump, StringComparison.Ordinal);
        Assert.Equal(0, Convert.ToInt32(Dict(model, "indicatorIndex")));

        // Dot tap → Cmd swipe:to: (host scrubs Offset; scroll then reports #selectIndicator).
        var swipeRaw = interp.SendMessage(
            app, "update:model:",
            Dict(("type", Sym("swipeToIndicator")), ("value", 11)),
            model);
        var swipeTr = Assert.IsType<StTransition>(swipeRaw);
        Assert.Equal(StCmdKind.Swipe, swipeTr.Command.Kind);
        Assert.Equal("indicatorCarousel", swipeTr.Command.Key);
        Assert.Equal(11, Convert.ToInt32(swipeTr.Command.Message));
        Assert.Equal(0, Convert.ToInt32(Dict(Assert.IsType<Dictionary<object, object?>>(swipeTr.Model), "indicatorIndex")));

        // Scroll report path still updates highlight / selection.
        model = Send(interp, app, model, Dict(("type", Sym("selectIndicator")), ("value", 11)));
        Assert.Equal(11, Convert.ToInt32(Dict(model, "indicatorIndex")));
        Assert.Equal("Red fox", Dict(model, "selectedItem")?.ToString());
        tree = View(interp, app, model);
        dump = Dump(tree);
        Assert.Contains("carouselPosition=11", dump, StringComparison.Ordinal);
        Assert.Contains("pageKey=#indicatorDots11", dump, StringComparison.Ordinal);

        // Mid animal → proportional mid-ish dot (not 1:1 with page index).
        model = Send(interp, app, model, Dict(("type", Sym("selectCarouselItem")), ("value", "Elephant")));
        Assert.Equal("Elephant", Dict(model, "selectedItem")?.ToString());
        var dot = Convert.ToInt32(Dict(model, "indicatorIndex"));
        Assert.InRange(dot, 1, 10);
        dump = Dump(View(interp, app, model));
        Assert.Contains($"carouselPosition={dot}", dump, StringComparison.Ordinal);
    }




    [OptionalSiblingAppFact("ControlGallery")]
    public void EntryClass_is_ControlGalleryApp()
    {
        var root = SiblingAppCheckout.App("ControlGallery");
        var ws = new SmalltalkWorkspace(root);
        Assert.NotNull(ws.LastResolvedSpec);
        Assert.Equal("ControlGalleryApp", ws.LastResolvedSpec!.Definition.EntryClass);
        Assert.Contains(ws.Classes, c => c.Name == "ControlGalleryApp");
    }

    [OptionalSiblingAppFact("ControlGallery")]
    public void Open_graphics_view_demo_shows_GraphicsView_not_ActivityIndicator()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, Dict(("type", Sym("openControl")), ("route", Sym("graphicsViewDemo"))));
        Assert.Equal("graphicsViewDemo", Top(model));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("GraphicsView", dump, StringComparison.Ordinal);
        Assert.Contains("SHAPES", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("ActivityIndicator", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("DISPLAY", dump, StringComparison.Ordinal); // ActivityIndicator eyebrow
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
