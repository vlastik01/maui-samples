// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class LoginNavigationLogicTests
{
    [OptionalSiblingAppFact("LoginNavigation")]
    public void Login_with_Xamarin_password_opens_main()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("setUsername", "Xamarin"));
        model = Send(interp, app, model, DictMsg("setPassword", "password"));
        model = Send(interp, app, model, new StSymbol("login"));
        Assert.Equal("main", TopPage(model));
        var tree = Assert.IsType<StWidgetNode>(
            interp.SendMessage(app, "view:dispatch:", model, interp.Evaluate("[ :msg | msg ]")));
        var dump = Dump(tree);
        Assert.False(
            dump.Contains("USERNAME", StringComparison.Ordinal),
            "Main page still rendered the login form:\n" + dump);
        Assert.Contains("Welcome!", dump, StringComparison.Ordinal);
        Assert.Contains("Logout", dump, StringComparison.Ordinal);
    }

    [OptionalSiblingAppFact("LoginNavigation")]
    public void Wrong_password_stays_on_login()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, DictMsg("setUsername", "Xamarin"));
        model = Send(interp, app, model, DictMsg("setPassword", "nope"));
        model = Send(interp, app, model, new StSymbol("login"));
        Assert.Equal("login", TopPage(model));
        Assert.Equal("Login failed", Dict(model, "message")?.ToString());
    }

    [OptionalSiblingAppFact("LoginNavigation")]
    public void SignUp_with_email_opens_main_and_logout_returns()
    {
        var (interp, app, model) = Boot();
        model = Send(interp, app, model, new StSymbol("pushSignUp"));
        Assert.Equal("signUp", TopPage(model));
        model = Send(interp, app, model, DictMsg("setUsername", "ada"));
        model = Send(interp, app, model, DictMsg("setPassword", "secret"));
        model = Send(interp, app, model, DictMsg("setEmail", "ada@example.com"));
        model = Send(interp, app, model, new StSymbol("signUp"));
        Assert.Equal("main", TopPage(model));
        model = Send(interp, app, model, new StSymbol("logout"));
        Assert.Equal("login", TopPage(model));
    }

    [OptionalSiblingAppFact("LoginNavigation")]
    public void Login_view_matches_maui_look_markers()
    {
        var (interp, app, model) = Boot();
        var tree = Assert.IsType<StWidgetNode>(
            interp.SendMessage(app, "view:dispatch:", model, interp.Evaluate("[ :msg | msg ]")));
        var dump = Dump(tree);
        Assert.Contains("USERNAME", dump, StringComparison.Ordinal);
        Assert.Contains("Demo account: Xamarin / password", dump, StringComparison.Ordinal);
        Assert.Contains("isPassword", dump, StringComparison.Ordinal);
        Assert.Contains("MaterialIcons", dump, StringComparison.Ordinal);
        Assert.Contains("Sign Up", dump, StringComparison.Ordinal);
    }

    private static (SmalltalkInterpreter interp, object app, Dictionary<object, object?> model) Boot()
    {
        var root = SiblingAppCheckout.App("LoginNavigation");
        Assert.True(Directory.Exists(root), root);
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var app = interp.Evaluate("LoginNavigationApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(app, "init"));
        return (interp, app, model);
    }

    private static Dictionary<object, object?> Send(
        SmalltalkInterpreter interp, object? page, Dictionary<object, object?> model, object msg)
    {
        var result = interp.SendMessage(page, "update:model:", msg, model);
        if (result is StTransition tr)
            result = tr.Model;
        return Assert.IsType<Dictionary<object, object?>>(result);
    }

    private static Dictionary<object, object?> DictMsg(string type, string value)
        => new()
        {
            [new StSymbol("type")] = new StSymbol(type),
            [new StSymbol("value")] = value
        };

    private static string TopPage(Dictionary<object, object?> model)
    {
        var stack = Assert.IsType<List<object?>>(Dict(model, "stack"));
        var top = stack[^1];
        return top is StSymbol s ? s.Name : top?.ToString() ?? "";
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
