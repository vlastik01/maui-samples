// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class CreateHandlerDemoLogicTests
{
    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Transport_buttons_follow_video_status()
    {
        var (interp, app, model) = Boot("CustomTransportPageApp");
        Assert.Equal("notReady", Sym(Dict(model, "status")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("text=▶️ Play", dump, StringComparison.Ordinal);
        Assert.Contains("enabled=False", dump, StringComparison.Ordinal);

        // Play while NotReady does nothing (MAUI: neither Playing nor Paused).
        model = Send(interp, app, model, new StSymbol("playPauseButtonClicked"));
        Assert.Equal("", Dict(model, "playState")?.ToString());

        model = Send(interp, app, model, Msg("videoStatus", new StSymbol("paused")));
        model = Send(interp, app, model, new StSymbol("playPauseButtonClicked"));
        Assert.Equal("play", Sym(Dict(model, "playState")));

        model = Send(interp, app, model, Msg("videoStatus", new StSymbol("playing")));
        dump = Dump(View(interp, app, model));
        Assert.Contains("text=⏸ Pause", dump, StringComparison.Ordinal);
        Assert.DoesNotContain("enabled=False", dump, StringComparison.Ordinal);
        model = Send(interp, app, model, new StSymbol("playPauseButtonClicked"));
        Assert.Equal("pause", Sym(Dict(model, "playState")));

        model = Send(interp, app, model, new StSymbol("stopButtonClicked"));
        Assert.Equal("stop", Sym(Dict(model, "playState")));
    }

    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Position_bar_formats_times_and_seeks()
    {
        var (interp, app, model) = Boot("CustomPositionBarPageApp");
        model = Send(interp, app, model, Msg("videoDuration", 3725.0));
        model = Send(interp, app, model, Msg("videoPosition", 65.0));
        Assert.Equal("00:01:05", Dict(model, "position")?.ToString());
        Assert.Equal("01:01:00", Dict(model, "timeToEnd")?.ToString());

        model = Send(interp, app, model, Msg("videoStatus", new StSymbol("playing")));
        var dump = Dump(View(interp, app, model));
        Assert.Contains("Video ", dump, StringComparison.Ordinal);
        Assert.Contains("sliderKey=", dump, StringComparison.Ordinal);
        Assert.Contains("max=3725", dump, StringComparison.Ordinal);
        Assert.Contains("value=65", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Msg("videoSeek", 600.0));
        Assert.Equal(600.0, Convert.ToDouble(Dict(model, "seekTo")));
        Assert.Equal("00:10:00", Dict(model, "position")?.ToString());
    }

    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Library_pick_sets_the_source_and_hides_the_empty_state()
    {
        var (interp, app, model) = Boot("PlayLibraryVideoPageApp");
        var dump = Dump(View(interp, app, model));
        Assert.Contains("pickMedia=", dump, StringComparison.Ordinal);
        Assert.Contains("Pick a video from your library", dump, StringComparison.Ordinal);
        Assert.Contains("visible=True", dump, StringComparison.Ordinal);

        model = Send(interp, app, model, Msg("mediaPicked", "/tmp/clip.mov"));
        Assert.Equal("/tmp/clip.mov", Dict(model, "source")?.ToString());
        dump = Dump(View(interp, app, model));
        Assert.Contains("source=/tmp/clip.mov", dump, StringComparison.Ordinal);
        Assert.Contains("visible=False", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Select_web_video_row_tap_plays_the_resource_url()
    {
        var (interp, app, model) = Boot("SelectWebVideoPageApp");
        var rows = Assert.IsAssignableFrom<System.Collections.IEnumerable>(Dict(model, "items")).Cast<object?>().ToList();
        Assert.Equal(3, rows.Count);
        var bunny = Assert.IsType<Dictionary<object, object?>>(rows[1]);
        model = Send(interp, app, model, Msg("collectionViewSelectionChanged", bunny));
        Assert.Equal("https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4", Dict(model, "source")?.ToString());
    }

    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Bind_to_video_row_tap_copies_the_row_source()
    {
        var (interp, app, model) = Boot("BindToVideoPlayerPageApp");
        var rows = Assert.IsAssignableFrom<System.Collections.IEnumerable>(Dict(model, "items")).Cast<object?>().ToList();
        var sintel = Assert.IsType<Dictionary<object, object?>>(rows[2]);
        model = Send(interp, app, model, Msg("selectVideo", sintel));
        Assert.Equal("https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4", Dict(model, "videoSource")?.ToString());
    }

    [OptionalSiblingAppFact("CreateHandlerDemo")]
    public void Theme_switch_keeps_the_video_status()
    {
        var (interp, app, model) = Boot("CustomTransportPageApp");
        model = Send(interp, app, model, Msg("videoStatus", new StSymbol("playing")));
        model = Send(interp, app, model, Msg("switch_Toggled", true));
        Assert.Equal("playing", Sym(Dict(model, "status")));
        Assert.Equal(true, Dict(model, "isDarkTheme"));
    }

    private static Dictionary<object, object?> Msg(string type, object? value) => new()
    {
        [new StSymbol("type")] = new StSymbol(type),
        [new StSymbol("value")] = value
    };

    private static string Sym(object? v) => v is StSymbol s ? s.Name : v?.ToString()?.TrimStart('#') ?? "";

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot(string cls)
    {
        var root = SiblingAppCheckout.App("CreateHandlerDemo");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate(cls + " new");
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
