// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Interpreter;
using St2Native.Core.Workspace;
using Xunit;

namespace St2Native.Core.Tests;

public class SolitaireEncryptionLogicTests
{
    [OptionalSiblingAppFact("SolitaireEncryption")]
    public void Encrypt_and_decrypt_match_schneier_vectors()
    {
        var root = SiblingAppCheckout.App("SolitaireEncryption");
        var ws = new SmalltalkWorkspace(root);
        ws.Reload();
        var interp = ws.Interpreter;
        var page = interp.Evaluate("SolitairePageApp new");
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(page, "init"));

        model = SetField(interp, page, model, "setMessage", "");
        model = SetField(interp, page, model, "setKey", "");
        var missing = Send(interp, page, model, new StSymbol("encryptClicked"));
        Assert.Equal("You must enter plaintext/ciphertext and the key", Field(missing, "result"));

        Assert.Equal("XYIUQ BMHKK JBEGY", Encrypt(interp, page, "f", "AAAAAAAAAAAAAAA"));
        Assert.Equal("KIRAK SFJAN", Encrypt(interp, page, "cryptonomicon", "SOLITAIRE"));
        Assert.Equal("AAAAA AAAAA AAAAA", Decrypt(interp, page, "f", "XYIUQ BMHKK JBEGY"));
        Assert.Equal("SOLIT AIREX", Decrypt(interp, page, "cryptonomicon", "KIRAK SFJAN"));
    }

    private static string Encrypt(SmalltalkInterpreter interp, object? page, string key, string text)
        => Run(interp, page, "encryptClicked", key, text);

    private static string Decrypt(SmalltalkInterpreter interp, object? page, string key, string text)
        => Run(interp, page, "decryptClicked", key, text);

    private static string Run(SmalltalkInterpreter interp, object? page, string message, string key, string text)
    {
        var model = Assert.IsType<Dictionary<object, object?>>(interp.SendMessage(page, "init"));
        model = SetField(interp, page, model, "setMessage", text);
        model = SetField(interp, page, model, "setKey", key);
        model = Send(interp, page, model, new StSymbol(message));
        return Field(model, "result") ?? "";
    }

    private static Dictionary<object, object?> SetField(
        SmalltalkInterpreter interp, object? page, Dictionary<object, object?> model, string type, string value)
    {
        return Send(interp, page, model, new Dictionary<object, object?>
        {
            [new StSymbol("type")] = new StSymbol(type),
            [new StSymbol("value")] = value
        });
    }

    private static Dictionary<object, object?> Send(
        SmalltalkInterpreter interp, object? page, Dictionary<object, object?> model, object msg)
    {
        var result = interp.SendMessage(page, "update:model:", msg, model);
        if (result is StTransition tr)
            result = tr.Model;
        return Assert.IsType<Dictionary<object, object?>>(result);
    }

    private static string? Field(Dictionary<object, object?> model, string key)
    {
        foreach (var kv in model)
        {
            var name = kv.Key is StSymbol s ? s.Name : kv.Key?.ToString();
            if (string.Equals(name, key, StringComparison.Ordinal))
                return kv.Value?.ToString();
        }
        return null;
    }
}
