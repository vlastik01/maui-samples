#nullable enable
using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace TalkDSL.Generated;

// =========================================================================
// TalkDSL C# NativeAOT Runtime
// =========================================================================

public class TalkDSLObject
{
    public virtual object? Yourself() => this;
}

public abstract class TalkDSLMVUApp : TalkDSLObject
{
    public virtual object? Init() => TalkDSLRuntime.Dict();
    public virtual object? UpdateModel(object? msg, object? model) => model;
    public virtual object? ViewDispatch(object? model, object? dispatch) => new TalkDSLWidget("VerticalStack");
    public virtual object? Subscriptions(object? model) => TalkDSLSub.None;
}

public readonly record struct TalkDSLSymbol(string Name)
{
    public override string ToString() => $"#{Name}";
}

public sealed class TalkDSLWidget
{
    public string Kind { get; }
    public Dictionary<string, object?> Props { get; } = new(StringComparer.Ordinal);
    public List<TalkDSLWidget> Children { get; } = new();

    public TalkDSLWidget(string kind) => Kind = kind;

    public object? GetProp(string key)
    {
        if (Props.TryGetValue(key, out var exact)) return exact;
        foreach (var kv in Props)
        {
            if (string.Equals(kv.Key, key, StringComparison.OrdinalIgnoreCase))
                return kv.Value;
        }
        return null;
    }

    public string StringProp(string key, string fallback = "")
        => GetProp(key) is { } v ? TalkDSLRuntime.AsString(v) : fallback;

    public double DoubleProp(string key, double fallback = 0.0)
        => GetProp(key) is { } v ? TalkDSLRuntime.Double(v) : fallback;

    public bool TryGetDoubleProp(string key, out double value)
    {
        var raw = GetProp(key);
        if (raw is null)
        {
            value = 0.0;
            return false;
        }

        // Multi-value strings ("40,0,0,40") are not scalars — callers use ParseDesktopCornerRadius.
        if (raw is string s)
        {
            var t = s.Trim().Trim('\'', '"');
            if (t.IndexOfAny([',', ' ']) >= 0)
            {
                value = 0.0;
                return false;
            }
        }

        value = TalkDSLRuntime.Double(raw);
        return true;
    }

    public bool BoolProp(string key) => TalkDSLRuntime.Bool(GetProp(key));

    public override string ToString() => $"a {Kind}(children: {Children.Count})";
}

public static class TalkDSLRuntime
{
    public static object? WidgetProp(object? target, string key, object? value)
    {
        if (target is TalkDSLWidget w)
        {
            w.Props[key] = value;
            return w;
        }
        return target;
    }

    public static object? WidgetFlag(object? target, string flag)
    {
        if (target is TalkDSLWidget w)
        {
            w.Props[flag] = true;
            return w;
        }
        return target;
    }

    public static object? WidgetAdd(object? target, object? child)
    {
        if (target is TalkDSLWidget w && child is TalkDSLWidget c)
        {
            w.Children.Add(c);
            return w;
        }
        return target;
    }

    public static object? WidgetSetChild(object? target, int index, object? child)
    {
        if (target is TalkDSLWidget w && child is TalkDSLWidget c)
        {
            while (w.Children.Count <= index)
                w.Children.Add(new TalkDSLWidget(""));
            w.Children[index] = c;
            return w;
        }
        return target;
    }

    public static Dictionary<string, object?> Dict(params (object? Key, object? Value)[] pairs)
    {
        var result = new Dictionary<string, object?>(StringComparer.Ordinal);
        foreach (var (k, v) in pairs)
            result[KeyString(k)] = v;
        return result;
    }

    public static string KeyString(object? key) => key switch
    {
        TalkDSLSymbol sym => sym.Name,
        string s => s,
        _ => AsString(key)
    };

    public static object? At(object? collection, object? key)
    {
        if (collection is IDictionary<string, object?> sdict)
            return sdict.TryGetValue(KeyString(key), out var val) ? val : null;
        if (collection is System.Collections.IDictionary dict)
        {
            var k = KeyString(key);
            return dict.Contains(k) ? dict[k] : null;
        }
        if (collection is IList<object?> list)
        {
            var idx = Int(key) - 1;
            if (idx >= 0 && idx < list.Count) return list[idx];
        }
        return null;
    }

    public static Dictionary<string, object?> AtPutImmutable(object? collection, object? key, object? value)
    {
        var copy = new Dictionary<string, object?>(StringComparer.Ordinal);
        if (collection is IDictionary<string, object?> sdict)
        {
            foreach (var kv in sdict)
                copy[kv.Key] = kv.Value;
        }
        else if (collection is System.Collections.IDictionary dict)
        {
            foreach (System.Collections.DictionaryEntry entry in dict)
                copy[KeyString(entry.Key)] = entry.Value;
        }
        copy[KeyString(key)] = value;
        return copy;
    }

    public static List<object?> AddImmutable(object? collection, object? item)
    {
        var copy = collection is IEnumerable<object?> seq ? new List<object?>(seq) : new List<object?>();
        copy.Add(item);
        return copy;
    }

    public static List<object?> RemoveAtImmutable(object? collection, object? index)
    {
        var copy = collection is IEnumerable<object?> seq ? new List<object?>(seq) : new List<object?>();
        var idx = Int(index) - 1;
        if (idx >= 0 && idx < copy.Count) copy.RemoveAt(idx);
        return copy;
    }

    public static int Size(object? collection) => collection switch
    {
        ICollection<object?> list => list.Count,
        IDictionary<string, object?> dict => dict.Count,
        System.Collections.ICollection col => col.Count,
        string s => s.Length,
        _ => 0
    };

    public static int Int(object? value) => value switch
    {
        int i => i,
        long l => (int)l,
        double d => (int)d,
        float f => (int)f,
        decimal m => (int)m,
        string s when int.TryParse(s, System.Globalization.NumberStyles.Integer, System.Globalization.CultureInfo.InvariantCulture, out var parsed) => parsed,
        _ => 0
    };

    public static double Double(object? value) => value switch
    {
        double d => d,
        float f => f,
        int i => i,
        long l => l,
        decimal m => (double)m,
        string s when double.TryParse(s, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out var parsed) => parsed,
        _ => 0.0
    };

    public static bool Bool(object? value) => value is true;

    public static bool Not(object? value) => !Bool(value);

    public static string AsString(object? value) => value switch
    {
        null => "nil",
        string s => s,
        TalkDSLSymbol sym => sym.ToString(),
        int i => i.ToString(System.Globalization.CultureInfo.InvariantCulture),
        long l => l.ToString(System.Globalization.CultureInfo.InvariantCulture),
        double d => d.ToString(System.Globalization.CultureInfo.InvariantCulture),
        bool b => b ? "true" : "false",
        _ => value.ToString() ?? ""
    };

    /// <summary>BugSweeper timer label "m:ss" → next second (capped at 99:59).</summary>
    public static string BugTimerNextSecond(object? value)
    {
        var raw = AsString(value);
        var parts = raw.Split(':');
        var total = 0;
        if (parts.Length == 2 &&
            int.TryParse(parts[0], out var m) &&
            int.TryParse(parts[1], out var s))
            total = m * 60 + s;
        total = Math.Min(total + 1, 99 * 60 + 59);
        return $"{total / 60}:{total % 60:D2}";
    }

    public static string FormatValue(object? value) => value switch
    {
        null => "nil",
        string s => $"'{s}'",
        TalkDSLSymbol sym => sym.ToString(),
        bool b => b ? "true" : "false",
        IDictionary<string, object?> dict => "#{ " + string.Join(". ", dict.Select(kv => $"#{kv.Key} -> {FormatValue(kv.Value)}")) + " }",
        IList<object?> list => "#( " + string.Join(" ", list.Select(FormatValue)) + " )",
        _ => AsString(value)
    };

    public static string Concat(object? lhs, object? rhs) => AsString(lhs) + AsString(rhs);

    public static double? TryParseFloat(object? value)
    {
        var text = AsString(value).Trim();
        return double.TryParse(text, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out var n)
            ? n
            : null;
    }

    /// <summary>ControlGallery SearchBarDemoPage — curated MAUI property name lookup.</summary>
    public static string SearchMauiProperties(object? value)
    {
        var q = AsString(value).Trim();
        if (q.Length == 0) return "No .NET MAUI properties with the name of  were found";
        var catalog = new (string Type, string Prop, string PropType)[]
        {
            ("VisualElement", "Margin", "Thickness"),
            ("View", "Margin", "Thickness"),
            ("BoxView", "Color", "Color"),
            ("CheckBox", "Color", "Color"),
            ("Spinner", "Color", "Color"),
            ("ActivityIndicator", "Color", "Color"),
            ("Label", "TextColor", "Color"),
            ("Button", "TextColor", "Color"),
            ("Entry", "TextColor", "Color"),
            ("Frame", "BorderColor", "Color"),
            ("ProgressBar", "ProgressColor", "Color")
        };
        var hits = catalog.Where(c => c.Prop == q).ToArray();
        if (hits.Length == 0) return $"No .NET MAUI properties with the name of {q} were found";
        var sb = new StringBuilder("The ");
        for (int i = 0; i < hits.Length; i++)
        {
            sb.Append($"{hits[i].Type} type defines a property named {q} of type {hits[i].PropType}");
            if (i + 1 < hits.Length) sb.Append("; and the ");
        }
        sb.Append('.');
        return sb.ToString();
    }

    /// <summary>MAUI StringFormat '{0:F1}'.</summary>
    public static string AsFixed1(object? value)
        => Double(value).ToString("F1", System.Globalization.CultureInfo.InvariantCulture);

    /// <summary>MAUI StringFormat '{0:F2}'.</summary>
    public static string AsFixed2(object? value)
        => Double(value).ToString("F2", System.Globalization.CultureInfo.InvariantCulture);

    /// <summary>MAUI StringFormat '{0:P0}' (e.g. 0.5 → "50%").</summary>
    public static string AsPercent0(object? value)
    {
        var pct = (int)Math.Round(Double(value) * 100.0, MidpointRounding.AwayFromZero);
        return pct.ToString(System.Globalization.CultureInfo.InvariantCulture) + "%";
    }

    /// <summary>MAUI GridItemsLayout Span — chunk a list into groups of N.</summary>
    public static List<object?> InGroupsOf(object? items, object? groupSize)
    {
        var n = Math.Max(1, Int(groupSize));
        var list = items is IEnumerable<object?> seq && items is not string
            ? seq.ToList()
            : new List<object?>();
        var groups = new List<object?>();
        for (var i = 0; i < list.Count; i += n)
        {
            var group = new List<object?>();
            for (var j = i; j < list.Count && j < i + n; j++)
                group.Add(list[j]);
            groups.Add(group);
        }
        return groups;
    }

    /// <summary>ControlGallery NamedColor seed (name/hex/rgb/hsl dicts).</summary>
    public static List<object?> MauiNamedColors()
    {
        static Dictionary<object, object?> C(
            string name, string hex,
            double red, double green, double blue,
            double hue, double saturation, double luminosity)
            => new()
            {
                [new TalkDSLSymbol("name")] = name,
                [new TalkDSLSymbol("hex")] = hex,
                [new TalkDSLSymbol("color")] = hex,
                [new TalkDSLSymbol("red")] = red,
                [new TalkDSLSymbol("green")] = green,
                [new TalkDSLSymbol("blue")] = blue,
                [new TalkDSLSymbol("hue")] = hue,
                [new TalkDSLSymbol("saturation")] = saturation,
                [new TalkDSLSymbol("luminosity")] = luminosity,
            };
        return new List<object?>
        {
            C("Aqua", "#00FFFF", 0, 1, 1, 0.5, 1, 0.5),
            C("Black", "#000000", 0, 0, 0, 0, 0, 0),
            C("Blue", "#0000FF", 0, 0, 1, 2.0 / 3.0, 1, 0.5),
            C("Fuchsia", "#FF00FF", 1, 0, 1, 5.0 / 6.0, 1, 0.5),
            C("Gray", "#808080", 0.5, 0.5, 0.5, 0, 0, 0.5),
            C("Green", "#008000", 0, 0.5, 0, 1.0 / 3.0, 1, 0.25),
            C("Lime", "#00FF00", 0, 1, 0, 1.0 / 3.0, 1, 0.5),
            C("Maroon", "#800000", 0.5, 0, 0, 0, 1, 0.25),
            C("Navy", "#000080", 0, 0, 0.5, 2.0 / 3.0, 1, 0.25),
            C("Olive", "#808000", 0.5, 0.5, 0, 1.0 / 6.0, 1, 0.25),
            C("Purple", "#800080", 0.5, 0, 0.5, 5.0 / 6.0, 1, 0.25),
            C("Red", "#FF0000", 1, 0, 0, 0, 1, 0.5),
            C("Silver", "#C0C0C0", 0.75, 0.75, 0.75, 0, 0, 0.75),
            C("Teal", "#008080", 0, 0.5, 0.5, 0.5, 1, 0.25),
            C("White", "#FFFFFF", 1, 1, 1, 0, 0, 1),
            C("Yellow", "#FFFF00", 1, 1, 0, 1.0 / 6.0, 1, 0.5),
        };
    }

    /// <summary>ControlGallery TabbedPageDemo ItemsSource (Red/Green/Blue/Yellow).</summary>
    public static List<object?> MauiTabbedNamedColors()
    {
        static Dictionary<object, object?> C(
            string name, string hex,
            double red, double green, double blue,
            double hue, double saturation, double luminosity)
            => new()
            {
                [new TalkDSLSymbol("name")] = name,
                [new TalkDSLSymbol("hex")] = hex,
                [new TalkDSLSymbol("color")] = hex,
                [new TalkDSLSymbol("red")] = red,
                [new TalkDSLSymbol("green")] = green,
                [new TalkDSLSymbol("blue")] = blue,
                [new TalkDSLSymbol("hue")] = hue,
                [new TalkDSLSymbol("saturation")] = saturation,
                [new TalkDSLSymbol("luminosity")] = luminosity,
            };
        return new List<object?>
        {
            C("Red", "#FF0000", 1, 0, 0, 0, 1, 0.5),
            C("Green", "#008000", 0, 0.5, 0, 1.0 / 3.0, 1, 0.25),
            C("Blue", "#0000FF", 0, 0, 1, 2.0 / 3.0, 1, 0.5),
            C("Yellow", "#FFFF00", 1, 1, 0, 1.0 / 6.0, 1, 0.5),
        };
    }

    /// <summary>ControlGallery AnimalData.All seed (name/location/image/details dicts).</summary>
    public static List<object?> MauiAnimals()
    {
        static Dictionary<object, object?> A(string name, string location, string image, string details)
            => new()
            {
                [new TalkDSLSymbol("name")] = name,
                [new TalkDSLSymbol("location")] = location,
                [new TalkDSLSymbol("image")] = image,
                [new TalkDSLSymbol("details")] = details,
            };
        return new List<object?>
        {
            A("Monkey", "Africa, Asia & the Americas", "monkey.png", "There are more than 260 species of monkeys. Old World monkeys live in Africa and Asia, and New World monkeys from southern Mexico to South America."),
            A("Gorilla", "Central Africa", "gorilla.png", "Gorillas are the largest living primates. They live in family groups led by a dominant adult male, known as a silverback."),
            A("Orangutan", "Borneo & Sumatra", "orangutan.png", "Orangutans spend most of their lives in trees, more than any other great ape. Their name comes from Malay words meaning \"person of the forest\"."),
            A("Lion", "Africa & India", "lion.png", "Lions live in social groups called prides. A lion's roar can be heard up to 8 kilometers away."),
            A("Tiger", "Asia", "tiger.png", "Tigers are the largest living cat species. Like fingerprints, no two tigers have the same pattern of stripes."),
            A("Elephant", "Africa & Asia", "elephant.png", "Elephants are the largest living land animals. They use their trunks to breathe, smell, drink, and pick things up."),
            A("Giraffe", "Africa", "giraffe.png", "Giraffes are the tallest living land animals. Despite their long necks, they have seven neck vertebrae, the same number as humans."),
            A("Zebra", "Africa", "zebra.png", "Every zebra has its own pattern of black and white stripes. Zebras live in herds and often graze alongside wildebeest."),
            A("Giant panda", "China", "panda.png", "Giant pandas eat almost nothing but bamboo, and can spend more than 12 hours a day eating it."),
            A("Koala", "Australia", "koala.png", "Koalas feed almost entirely on eucalyptus leaves, and sleep for up to 20 hours a day."),
            A("Polar bear", "The Arctic", "polar_bear.png", "Polar bears have black skin under their thick, translucent fur. They mainly hunt seals from the sea ice."),
            A("Penguin", "Southern Hemisphere", "penguin.png", "Penguins can't fly, but their flippers make them excellent swimmers. Almost all species live in the Southern Hemisphere."),
            A("Kangaroo", "Australia", "kangaroo.png", "Kangaroos are marsupials that carry their young, called joeys, in a pouch. They move by hopping on their powerful hind legs."),
            A("Sloth", "Central & South America", "sloth.png", "Sloths spend most of their lives hanging upside down in trees. They move so slowly that algae can grow in their fur."),
            A("Flamingo", "Africa, Asia, Europe & the Americas", "flamingo.png", "Flamingos get their pink color from pigments in the algae and shrimp they eat. They often rest standing on one leg."),
            A("Red fox", "Northern Hemisphere & Australia", "fox.png", "The red fox has the widest range of any wild carnivore. It lives across Europe, Asia, North America, and North Africa, and was introduced to Australia."),
        };
    }

    public static string AsCurrency(object? value)
        => Double(value).ToString("C", System.Globalization.CultureInfo.GetCultureInfo("en-US"));

    public static string HeadingDateString(object? value)
        => DateTime.Now.ToString("dddd, MMM d", System.Globalization.CultureInfo.GetCultureInfo("en-US"));

    public static string TodayDateString(object? value)
        => DateTime.Today.ToString("yyyy-MM-dd", System.Globalization.CultureInfo.InvariantCulture);

    public static string NowUniversalSortableString(object? value)
        => DateTime.Now.ToString("u", System.Globalization.CultureInfo.InvariantCulture);

    public static string LocalShortTime(object? value)
        => DateTime.Now.ToString("t");

    public static string JsonEscape(object? value)
    {
        var text = AsString(value);
        var sb = new StringBuilder(text.Length + 8);
        foreach (var c in text)
        {
            switch (c)
            {
                case '\\': sb.Append("\\\\"); break;
                case '"': sb.Append("\\\""); break;
                case '\n': sb.Append("\\n"); break;
                case '\r': sb.Append("\\r"); break;
                case '\t': sb.Append("\\t"); break;
                default: sb.Append(c); break;
            }
        }
        return sb.ToString();
    }

    public static int IndexOf(object? collection, object? needle)
    {
        var list = CoerceList(collection);
        var want = AsString(needle);
        for (var i = 0; i < list.Count; i++)
        {
            var item = list[i];
            if (Equals(item, needle) || string.Equals(AsString(item), want, StringComparison.Ordinal))
                return i + 1;
        }
        return 0;
    }

    public static int IndexOfSubstring(object? haystack, object? needle)
    {
        var at = AsString(haystack).IndexOf(AsString(needle), StringComparison.Ordinal);
        return at < 0 ? 0 : at + 1;
    }

    public static string JsonField(object? json, object? field)
    {
        var text = AsString(json);
        var marker = "\"" + AsString(field) + "\":\"";
        var i = text.IndexOf(marker, StringComparison.Ordinal);
        if (i < 0) return "";
        i += marker.Length;
        var sb = new StringBuilder();
        while (i < text.Length)
        {
            var c = text[i++];
            if (c == '\\' && i < text.Length)
            {
                var n = text[i++];
                sb.Append(n switch
                {
                    'n' => '\n',
                    'r' => '\r',
                    't' => '\t',
                    '"' => '"',
                    '\\' => '\\',
                    _ => n
                });
                continue;
            }
            if (c == '"') break;
            sb.Append(c);
        }
        return sb.ToString();
    }

    public static string MauiDefaultDevicePlatform()
        => OperatingSystem.IsWindows() ? "WinUI"
            : OperatingSystem.IsMacOS() ? "MacCatalyst"
            : OperatingSystem.IsIOS() ? "iOS"
            : "Android";

    public static int DoubleToIntRatio(object? value, object? ratio)
        => (int)Math.Round(Double(value) * Double(ratio));

    public static object Add(object? lhs, object? rhs)
    {
        if (lhs is int a && rhs is int b) return a + b;
        return Double(lhs) + Double(rhs);
    }

    public static object Sub(object? lhs, object? rhs)
    {
        if (lhs is int a && rhs is int b) return a - b;
        return Double(lhs) - Double(rhs);
    }

    public static object Mul(object? lhs, object? rhs)
    {
        if (lhs is int a && rhs is int b) return a * b;
        return Double(lhs) * Double(rhs);
    }

    public static object Div(object? lhs, object? rhs)
    {
        var r = Double(rhs);
        if (r == 0.0) return 0.0;
        return Double(lhs) / r;
    }

    public static object IntDiv(object? lhs, object? rhs)
    {
        var r = Double(rhs);
        if (r == 0.0) return 0;
        if (lhs is int a && rhs is int b) return a / b;
        return (int)Math.Floor(Double(lhs) / r);
    }

    public static object Mod(object? lhs, object? rhs)
    {
        var r = Double(rhs);
        if (r == 0.0) return 0;
        if (lhs is int a && rhs is int b) return a % b;
        return Double(lhs) % r;
    }

    public static object? IfNil(object? value, object? nilBlock)
        => value is null ? CallBlock(nilBlock) : value;

    public static object? IfNotNil(object? value, object? notNilBlock)
        => value is null ? null : CallBlock(notNilBlock, value);

    public static object? IfNilIfNotNil(object? value, object? nilBlock, object? notNilBlock)
        => value is null ? CallBlock(nilBlock) : CallBlock(notNilBlock, value);

    public static bool Eq(object? lhs, object? rhs)
    {
        if (lhs is null && rhs is null) return true;
        if (lhs is null || rhs is null) return false;
        if (ReferenceEquals(lhs, rhs)) return true;
        if (lhs is TalkDSLOption oa && rhs is TalkDSLOption ob)
            return oa.IsSome == ob.IsSome && (!oa.IsSome || Eq(oa.Value, ob.Value));
        if (lhs is TalkDSLResult ra && rhs is TalkDSLResult rb)
            return ra.IsOk == rb.IsOk && (ra.IsOk ? Eq(ra.Value, rb.Value) : Eq(ra.Error, rb.Error));
        if (lhs is TalkDSLSymbol sa && rhs is TalkDSLSymbol sb) return sa == sb;
        if (lhs is string a && rhs is string b) return string.Equals(a, b, StringComparison.Ordinal);
        if (lhs is int ia && rhs is int ib) return ia == ib;
        if (lhs is double da && rhs is double db) return da == db;
        if (lhs is (int or long or double or float or decimal) && rhs is (int or long or double or float or decimal))
            return Double(lhs) == Double(rhs);
        if (lhs is bool ba && rhs is bool bb) return ba == bb;
        return string.Equals(AsString(lhs), AsString(rhs), StringComparison.Ordinal);
    }

    public static bool Lt(object? lhs, object? rhs) => Double(lhs) < Double(rhs);
    public static bool Gt(object? lhs, object? rhs) => Double(lhs) > Double(rhs);
    public static bool Le(object? lhs, object? rhs) => Double(lhs) <= Double(rhs);
    public static bool Ge(object? lhs, object? rhs) => Double(lhs) >= Double(rhs);

    public static object? CallBlock(object? block) => block switch
    {
        TalkDSLOption opt => opt.IsSome ? opt.Value : null,
        TalkDSLResult res => res.IsOk ? res.Value : null,
        Func<object?> fn0 => fn0(),
        Func<object?, object?> fn1 => fn1(null),
        Action act0 => InvokeAction(act0),
        _ => block
    };

    public static object? CallBlock(object? block, object? arg) => block switch
    {
        Func<object?, object?> fn1 => fn1(arg),
        Func<object?> fn0 => fn0(),
        Action<object?> act1 => InvokeAction(() => act1(arg)),
        _ => block
    };

    public static object? CallBlock(object? block, object? arg1, object? arg2) => block switch
    {
        Func<object?, object?, object?> fn2 => fn2(arg1, arg2),
        Func<object?, object?> fn1 => fn1(arg1),
        Func<object?> fn0 => fn0(),
        _ => block
    };

    private static object? InvokeAction(Action action)
    {
        action();
        return null;
    }

    public static object? Match(object? subject, params (object? Pattern, object? Branch)[] cases)
    {
        if (subject is TalkDSLOption opt)
        {
            var tag = opt.IsSome ? "some" : "none";
            foreach (var (pattern, branch) in cases)
            {
                if (pattern is TalkDSLSymbol sym && sym.Name == tag)
                    return opt.IsSome ? CallBlock(branch, opt.Value) : CallBlock(branch);
            }
        }
        else if (subject is TalkDSLResult res)
        {
            var tag = res.IsOk ? "ok" : "error";
            foreach (var (pattern, branch) in cases)
            {
                if (pattern is TalkDSLSymbol sym && sym.Name == tag)
                    return res.IsOk ? CallBlock(branch, res.Value) : CallBlock(branch, res.Error);
            }
        }
        object? wildcard = null;
        foreach (var (pattern, branch) in cases)
        {
            if (pattern is TalkDSLSymbol sym && sym.Name == "_")
            {
                wildcard = branch;
                continue;
            }
            if (Eq(subject, pattern))
                return CallBlock(branch, subject);
        }
        return wildcard is not null ? CallBlock(wildcard, subject) : null;
    }

    public static TalkDSLOption CoerceOption(object? val) => val switch
    {
        TalkDSLOption o => o,
        null => TalkDSLOption.None,
        _ => TalkDSLOption.Some(val)
    };

    public static TalkDSLResult CoerceResult(object? val) => val switch
    {
        TalkDSLResult r => r,
        _ => TalkDSLResult.Ok(val)
    };

    public static List<object?> CoerceList(object? val) => val switch
    {
        List<object?> list => new List<object?>(list),
        IEnumerable<object?> seq when val is not string => seq.ToList(),
        null => new List<object?>(),
        _ => new List<object?> { val }
    };

    public static object? MonadBind(object? builder, object? m, object? fn)
        => builder is ComputationBuilder b ? b.BindDo(m, fn) : CallBlock(fn, m);
    public static object? MonadReturn(object? builder, object? value)
        => builder is ComputationBuilder b ? b.Return(value) : value;
    public static object? MonadReturnFrom(object? builder, object? m)
        => builder is ComputationBuilder b ? b.ReturnFrom(m) : m;
    public static object? MonadZero(object? builder)
        => builder is ComputationBuilder b ? b.Zero() : null;
    public static object? MonadYield(object? builder, object? value)
        => builder is ComputationBuilder b ? b.Yield(value) : value;
    public static object? MonadYieldFrom(object? builder, object? m)
        => builder is ComputationBuilder b ? b.YieldFrom(m) : m;
    public static object? MonadCombine(object? builder, object? first, object? secondBlock)
        => builder is ComputationBuilder b ? b.CombineWith(first, secondBlock) : CallBlock(secondBlock);
    public static object? MonadFor(object? builder, object? collection, object? bodyBlock)
        => builder is ComputationBuilder b ? b.ForDo(collection, bodyBlock) : null;
    public static object? MonadMerge(object? builder, object? first, object? second, object? fn)
        => builder is ComputationBuilder b ? b.MergeWithDo(first, second, fn) : CallBlock(fn, first, second);

    public static bool IsSome(object? x) => x is TalkDSLOption o && o.IsSome;
    public static bool IsNone(object? x) => x is TalkDSLOption o ? !o.IsSome : x is null;
    public static bool IsOk(object? x) => x is TalkDSLResult r && r.IsOk;
    public static bool IsError(object? x) => x is TalkDSLResult r && !r.IsOk;
    public static object? ErrorValue(object? x) => x is TalkDSLResult r ? r.Error : null;

    public static object? DefaultValue(object? x, object? fallback) => x switch
    {
        TalkDSLOption o => o.IsSome ? o.Value : fallback,
        TalkDSLResult r => r.IsOk ? r.Value : fallback,
        _ => x ?? fallback
    };

    public static object? DefaultWith(object? x, object? fn) => x switch
    {
        TalkDSLOption o => o.IsSome ? o.Value : CallBlock(fn),
        TalkDSLResult r => r.IsOk ? r.Value : CallBlock(fn, r.Error),
        _ => x ?? CallBlock(fn)
    };

    public static object? Map(object? x, object? fn) => x switch
    {
        TalkDSLOption o => o.IsSome ? TalkDSLOption.Some(CallBlock(fn, o.Value)) : TalkDSLOption.None,
        TalkDSLResult r => r.IsOk ? TalkDSLResult.Ok(CallBlock(fn, r.Value)) : r,
        IEnumerable<object?> seq when x is not string => seq.Select(item => CallBlock(fn, item)).ToList(),
        _ => x
    };

    public static object? MapError(object? x, object? fn)
        => x is TalkDSLResult r && !r.IsOk ? TalkDSLResult.Fail(CallBlock(fn, r.Error)) : x;

    public static object? Bind(object? x, object? fn) => x switch
    {
        TalkDSLOption o => o.IsSome ? CoerceOption(CallBlock(fn, o.Value)) : TalkDSLOption.None,
        TalkDSLResult r => r.IsOk ? CoerceResult(CallBlock(fn, r.Value)) : r,
        IEnumerable<object?> seq when x is not string => FlatMap(seq, fn),
        _ => x
    };

    public static object? Filter(object? x, object? fn) => x switch
    {
        TalkDSLOption o => o.IsSome && Bool(CallBlock(fn, o.Value)) ? o : TalkDSLOption.None,
        IEnumerable<object?> seq when x is not string => seq.Where(item => Bool(CallBlock(fn, item))).ToList(),
        _ => x
    };

    public static object? MatchSomeNone(object? x, object? someFn, object? noneFn)
    {
        var o = CoerceOption(x);
        return o.IsSome ? CallBlock(someFn, o.Value) : CallBlock(noneFn);
    }

    public static object? MatchOkError(object? x, object? okFn, object? errFn)
    {
        var r = CoerceResult(x);
        return r.IsOk ? CallBlock(okFn, r.Value) : CallBlock(errFn, r.Error);
    }

    public static List<object?> Collect(object? x, object? fn)
        => CoerceList(x).Select(item => CallBlock(fn, item)).ToList();

    public static List<object?> Select(object? x, object? fn)
        => CoerceList(x).Where(item => Bool(CallBlock(fn, item))).ToList();

    public static object? InjectInto(object? x, object? initial, object? fn)
    {
        var acc = initial;
        foreach (var item in CoerceList(x))
            acc = CallBlock(fn, acc, item);
        return acc;
    }

    public static List<object?> FlatMap(object? x, object? fn)
    {
        var acc = new List<object?>();
        foreach (var item in CoerceList(x))
        {
            var mapped = CallBlock(fn, item);
            if (mapped is IEnumerable<object?> seq && mapped is not string) acc.AddRange(seq);
            else if (mapped is not null) acc.Add(mapped);
        }
        return acc;
    }

    public static List<object?> ListConcat(object? first, object? second)
    {
        var acc = CoerceList(first);
        if (second is IEnumerable<object?> seq && second is not string) acc.AddRange(seq);
        else if (second is not null) acc.Add(second);
        return acc;
    }

    public static TalkDSLTransition WithCmd(object? model, object? cmd)
        => new(model, cmd as TalkDSLCmd ?? TalkDSLCmd.None);

    public static object? TaskThen(object? task, object? fn)
        => task is TalkDSLTask t ? t.Then(fn) : TalkDSLTask.Resolved(task).Then(fn);

    public static object? TaskCatch(object? task, object? fn)
        => task is TalkDSLTask t ? t.Catch(fn) : TalkDSLTask.Resolved(task);

    public static object? TaskFinally(object? task, object? fn)
        => task is TalkDSLTask t ? t.Finally(fn) : TalkDSLTask.Resolved(task).Finally(fn);

    public static object? TaskCancel(object? task)
    {
        if (task is TalkDSLTask t) t.Cancel();
        return task;
    }

    public static object? TaskAwait(object? task)
        => task is TalkDSLTask t ? t.Await() : task;

    public static TalkDSLCmd TaskToCmd(object? task, object? key, object? onSuccess, object? onError)
    {
        var t = task as TalkDSLTask ?? TalkDSLTask.Resolved(task);
        var keyStr = key is null ? null : KeyString(key);
        return TalkDSLCmd.FromTask(t, keyStr, onSuccess, onError);
    }
}

public sealed class TalkDSLTaskException : Exception
{
    public object? ErrorValue { get; }
    public TalkDSLTaskException(object? errorValue)
        : base(errorValue is null ? "Task failed" : TalkDSLRuntime.AsString(errorValue))
        => ErrorValue = errorValue;
}

public sealed class TalkDSLTask
{
    public Task<object?> InnerTask { get; }
    public CancellationTokenSource Cts { get; }

    internal TalkDSLTask(Task<object?> innerTask, CancellationTokenSource cts)
    {
        InnerTask = innerTask;
        Cts = cts;
    }

    public static TalkDSLTask Resolved(object? value)
        => new(Task.FromResult(value), new CancellationTokenSource());

    public static TalkDSLTask Rejected(object? error)
        => new(Task.FromException<object?>(new TalkDSLTaskException(error)), new CancellationTokenSource());

    public static TalkDSLTask Delay(object? ms)
    {
        var cts = new CancellationTokenSource();
        var delayMs = Math.Max(0, TalkDSLRuntime.Int(ms));
        return new TalkDSLTask(RunDelayAsync(delayMs, cts.Token), cts);
    }

    private static async Task<object?> RunDelayAsync(int delayMs, CancellationToken ct)
    {
        await Task.Delay(delayMs, ct).ConfigureAwait(false);
        return null;
    }

    public static TalkDSLTask Run(object? block)
    {
        var cts = new CancellationTokenSource();
        var ct = cts.Token;
        var task = Task.Run<object?>(() =>
        {
            ct.ThrowIfCancellationRequested();
            return TalkDSLRuntime.CallBlock(block);
        }, ct);
        return new TalkDSLTask(task, cts);
    }

    public static TalkDSLTask All(object? items)
    {
        var cts = new CancellationTokenSource();
        var list = TalkDSLRuntime.CoerceList(items);
        var tasks = list.Select(it => it is TalkDSLTask t ? t.InnerTask : Task.FromResult(it)).ToArray();
        return new TalkDSLTask(RunAllAsync(tasks, cts.Token), cts);
    }

    private static async Task<object?> RunAllAsync(Task<object?>[] tasks, CancellationToken ct)
    {
        var results = await Task.WhenAll(tasks).WaitAsync(ct).ConfigureAwait(false);
        return results.ToList<object?>();
    }

    public TalkDSLTask Then(object? block)
    {
        var childCts = CancellationTokenSource.CreateLinkedTokenSource(Cts.Token);
        return new TalkDSLTask(RunThenAsync(InnerTask, block, childCts.Token), childCts);
    }

    private static async Task<object?> RunThenAsync(Task<object?> antecedent, object? block, CancellationToken ct)
    {
        var val = await antecedent.WaitAsync(ct).ConfigureAwait(false);
        ct.ThrowIfCancellationRequested();
        var next = TalkDSLRuntime.CallBlock(block, val);
        if (next is TalkDSLTask nested)
            return await nested.InnerTask.WaitAsync(ct).ConfigureAwait(false);
        return next;
    }

    public TalkDSLTask Catch(object? errorBlock)
    {
        var childCts = CancellationTokenSource.CreateLinkedTokenSource(Cts.Token);
        return new TalkDSLTask(RunCatchAsync(InnerTask, errorBlock, childCts.Token), childCts);
    }

    private static async Task<object?> RunCatchAsync(Task<object?> antecedent, object? errorBlock, CancellationToken ct)
    {
        try
        {
            return await antecedent.WaitAsync(ct).ConfigureAwait(false);
        }
        catch (OperationCanceledException)
        {
            throw;
        }
        catch (Exception ex)
        {
            ct.ThrowIfCancellationRequested();
            var next = TalkDSLRuntime.CallBlock(errorBlock, UnwrapError(ex));
            if (next is TalkDSLTask nested)
                return await nested.InnerTask.WaitAsync(ct).ConfigureAwait(false);
            return next;
        }
    }

    public TalkDSLTask Finally(object? cleanupBlock)
    {
        var childCts = CancellationTokenSource.CreateLinkedTokenSource(Cts.Token);
        return new TalkDSLTask(RunFinallyAsync(InnerTask, cleanupBlock, childCts.Token), childCts);
    }

    private static async Task<object?> RunFinallyAsync(Task<object?> antecedent, object? cleanupBlock, CancellationToken ct)
    {
        try
        {
            return await antecedent.WaitAsync(ct).ConfigureAwait(false);
        }
        finally
        {
            _ = TalkDSLRuntime.CallBlock(cleanupBlock);
        }
    }

    public void Cancel()
    {
        try { Cts.Cancel(); } catch (ObjectDisposedException) { }
    }

    public object? Await()
    {
        try { return InnerTask.GetAwaiter().GetResult(); }
        catch (TalkDSLTaskException ex) { throw new InvalidOperationException(ex.Message, ex); }
    }

    public static object? UnwrapError(Exception ex)
    {
        var cur = ex is AggregateException agg && agg.InnerExceptions.Count == 1 ? agg.InnerExceptions[0] : ex;
        return cur is TalkDSLTaskException ste ? (ste.ErrorValue ?? ste.Message) : cur.Message;
    }

    public override string ToString() => InnerTask.Status switch
    {
        TaskStatus.RanToCompletion => "a Task(resolved)",
        TaskStatus.Faulted => "a Task(rejected)",
        TaskStatus.Canceled => "a Task(cancelled)",
        _ => "a Task(pending)"
    };
}

public static class TalkDSLHttp
{
    private static readonly HttpClient SharedClient = new()
    {
        Timeout = TimeSpan.FromSeconds(15)
    };

    public static TalkDSLTask Get(object? urlObj)
    {
        var url = TalkDSLRuntime.AsString(urlObj);
        var cts = new CancellationTokenSource();
        return new TalkDSLTask(RunGetAsync(url, cts.Token), cts);
    }

    public static TalkDSLTask Post(object? urlObj, object? headers, object? bodyObj)
    {
        var url = TalkDSLRuntime.AsString(urlObj);
        var body = TalkDSLRuntime.AsString(bodyObj);
        var cts = new CancellationTokenSource();
        return new TalkDSLTask(RunPostAsync(url, headers, body, cts.Token), cts);
    }

    public static TalkDSLTask GetBytes(object? urlObj)
    {
        var url = TalkDSLRuntime.AsString(urlObj);
        var cts = new CancellationTokenSource();
        return new TalkDSLTask(RunGetBytesAsync(url, cts.Token), cts);
    }

    private static readonly HttpClient PostClient = new()
    {
        Timeout = TimeSpan.FromSeconds(90)
    };

    private static async Task<object?> RunPostAsync(string url, object? headers, string body, CancellationToken ct)
    {
        using var request = new HttpRequestMessage(HttpMethod.Post, url)
        {
            Content = new StringContent(body, System.Text.Encoding.UTF8, "application/json")
        };
        if (headers is System.Collections.IDictionary dict)
        {
            foreach (System.Collections.DictionaryEntry entry in dict)
            {
                var name = entry.Key?.ToString() ?? "";
                if (name.StartsWith('#')) name = name[1..];
                if (name.Length == 0 || name.Equals("Content-Type", StringComparison.OrdinalIgnoreCase))
                    continue;
                request.Headers.TryAddWithoutValidation(name, entry.Value?.ToString() ?? "");
            }
        }
        using var resp = await PostClient.SendAsync(request, ct).ConfigureAwait(false);
        var text = await resp.Content.ReadAsStringAsync(ct).ConfigureAwait(false);
        if (!resp.IsSuccessStatusCode)
            throw new TalkDSLTaskException($"HTTP {(int)resp.StatusCode} {text}");
        return text;
    }

    private static async Task<object?> RunGetAsync(string url, CancellationToken ct)
    {
        using var resp = await SharedClient.GetAsync(url, ct).ConfigureAwait(false);
        if (!resp.IsSuccessStatusCode)
            throw new TalkDSLTaskException($"HTTP {(int)resp.StatusCode} {resp.ReasonPhrase} ({url})");
        return await resp.Content.ReadAsStringAsync(ct).ConfigureAwait(false);
    }

    private static async Task<object?> RunGetBytesAsync(string url, CancellationToken ct)
    {
        using var resp = await SharedClient.GetAsync(url, ct).ConfigureAwait(false);
        if (!resp.IsSuccessStatusCode)
            throw new TalkDSLTaskException($"HTTP {(int)resp.StatusCode} {resp.ReasonPhrase} ({url})");
        var bytes = await resp.Content.ReadAsByteArrayAsync(ct).ConfigureAwait(false);
        return Convert.ToBase64String(bytes);
    }
}

public enum TalkDSLCmdKind { None, OfMsg, Delay, Batch, Cancel, RunTask, RunBlock, Animate, Swipe }

public sealed class TalkDSLCmd
{
    public static readonly TalkDSLCmd None = new(TalkDSLCmdKind.None);

    public TalkDSLCmdKind Kind { get; }
    public object? Message { get; }
    public int DelayMs { get; }
    public string? Key { get; }
    public IReadOnlyList<TalkDSLCmd> Commands { get; }
    public TalkDSLTask? Task { get; }
    public object? WorkBlock { get; }
    public object? OnSuccess { get; }
    public object? OnError { get; }

    private TalkDSLCmd(
        TalkDSLCmdKind kind,
        object? message = null,
        int delayMs = 0,
        string? key = null,
        IReadOnlyList<TalkDSLCmd>? commands = null,
        TalkDSLTask? task = null,
        object? workBlock = null,
        object? onSuccess = null,
        object? onError = null)
    {
        Kind = kind;
        Message = message;
        DelayMs = delayMs;
        Key = key;
        Commands = commands ?? Array.Empty<TalkDSLCmd>();
        Task = task;
        WorkBlock = workBlock;
        OnSuccess = onSuccess;
        OnError = onError;
    }

    public static TalkDSLCmd OfMsg(object? msg) => new(TalkDSLCmdKind.OfMsg, message: msg);

    public static TalkDSLCmd Delay(object? ms, object? msg, object? key = null)
        => new(TalkDSLCmdKind.Delay, message: msg, delayMs: Math.Max(0, TalkDSLRuntime.Int(ms)), key: key is null ? null : TalkDSLRuntime.KeyString(key));

    public static TalkDSLCmd Batch(object? items)
    {
        var list = TalkDSLRuntime.CoerceList(items).OfType<TalkDSLCmd>().Where(c => c.Kind != TalkDSLCmdKind.None).ToList();
        return list.Count == 0 ? None : new TalkDSLCmd(TalkDSLCmdKind.Batch, commands: list);
    }

    public static TalkDSLCmd Cancel(object? key)
        => new(TalkDSLCmdKind.Cancel, key: TalkDSLRuntime.KeyString(key));

    /// <summary>Host chrome animation by key (Live Avalonia); no-op on hosts without AnimateKeyHandler.</summary>
    public static TalkDSLCmd Animate(object? animationKey)
        => new(TalkDSLCmdKind.Animate, key: TalkDSLRuntime.KeyString(animationKey));

    /// <summary>Host chrome: swipe keyed carousel to Position (same path as a finger swipe).</summary>
    public static TalkDSLCmd Swipe(object? animationKey, object? position)
        => new(TalkDSLCmdKind.Swipe, key: TalkDSLRuntime.KeyString(animationKey), message: position);

    public static TalkDSLCmd FromTask(TalkDSLTask task, string? key, object? onSuccess, object? onError)
        => new(TalkDSLCmdKind.RunTask, key: key, task: task, onSuccess: onSuccess, onError: onError);

    public static TalkDSLCmd Run(object? workBlock, object? onSuccess, object? onError, object? key = null)
        => new(TalkDSLCmdKind.RunBlock, key: key is null ? null : TalkDSLRuntime.KeyString(key), workBlock: workBlock, onSuccess: onSuccess, onError: onError);

    public override string ToString() => Kind switch
    {
        TalkDSLCmdKind.None => "Cmd none",
        TalkDSLCmdKind.OfMsg => $"Cmd ofMsg: {TalkDSLRuntime.FormatValue(Message)}",
        TalkDSLCmdKind.Delay => $"Cmd delay: {DelayMs}",
        TalkDSLCmdKind.Batch => $"Cmd batch: ({Commands.Count})",
        TalkDSLCmdKind.Cancel => $"Cmd cancel: #{Key}",
        TalkDSLCmdKind.RunTask => Key is null ? "Cmd task" : $"Cmd task(#{Key})",
        TalkDSLCmdKind.RunBlock => Key is null ? "Cmd run" : $"Cmd run(#{Key})",
        TalkDSLCmdKind.Animate => $"Cmd animate: #{Key}",
        TalkDSLCmdKind.Swipe => $"Cmd swipe: #{Key} to: {TalkDSLRuntime.FormatValue(Message)}",
        _ => "Cmd"
    };
}

public enum TalkDSLSubKind { None, Batch, Every }

public sealed class TalkDSLSub
{
    public static readonly TalkDSLSub None = new(TalkDSLSubKind.None);

    public TalkDSLSubKind Kind { get; }
    public string Key { get; }
    public int IntervalMs { get; }
    public object? Message { get; }
    public IReadOnlyList<TalkDSLSub> Subscriptions { get; }

    private TalkDSLSub(
        TalkDSLSubKind kind,
        string key = "",
        int intervalMs = 0,
        object? message = null,
        IReadOnlyList<TalkDSLSub>? subscriptions = null)
    {
        Kind = kind;
        Key = key;
        IntervalMs = intervalMs;
        Message = message;
        Subscriptions = subscriptions ?? Array.Empty<TalkDSLSub>();
    }

    public static TalkDSLSub Every(object? key, object? ms, object? msg)
    {
        var k = TalkDSLRuntime.KeyString(key);
        if (string.IsNullOrWhiteSpace(k)) k = "__sub_every";
        return new TalkDSLSub(TalkDSLSubKind.Every, key: k, intervalMs: Math.Max(10, TalkDSLRuntime.Int(ms)), message: msg);
    }

    public static TalkDSLSub Batch(object? items)
    {
        var list = TalkDSLRuntime.CoerceList(items).OfType<TalkDSLSub>().Where(s => s.Kind != TalkDSLSubKind.None).ToList();
        return list.Count == 0 ? None : new TalkDSLSub(TalkDSLSubKind.Batch, subscriptions: list);
    }

    public Dictionary<string, TalkDSLSub> FlattenByKey()
    {
        var acc = new Dictionary<string, TalkDSLSub>(StringComparer.Ordinal);
        Collect(this, acc);
        return acc;
    }

    private static void Collect(TalkDSLSub sub, Dictionary<string, TalkDSLSub> acc)
    {
        switch (sub.Kind)
        {
            case TalkDSLSubKind.Every:
                acc[sub.Key] = sub;
                break;
            case TalkDSLSubKind.Batch:
                foreach (var child in sub.Subscriptions)
                    Collect(child, acc);
                break;
        }
    }

    public override string ToString() => Kind switch
    {
        TalkDSLSubKind.None => "Sub none",
        TalkDSLSubKind.Batch => $"Sub batch: ({Subscriptions.Count})",
        TalkDSLSubKind.Every => $"Sub key: #{Key} every: {IntervalMs} dispatch: {TalkDSLRuntime.FormatValue(Message)}",
        _ => "Sub"
    };
}

public sealed record TalkDSLTransition(object? Model, TalkDSLCmd Cmd)
{
    public static (object? Model, TalkDSLCmd Cmd) Unwrap(object? value)
        => value is TalkDSLTransition t ? (t.Model, t.Cmd) : (value, TalkDSLCmd.None);
}

public sealed class TalkDSLCmdRunner : IDisposable
{
    private sealed record ActiveSubEntry(int IntervalMs, string MessageSignature, CancellationTokenSource Cts);

    private readonly Action<object?> _dispatch;
    private readonly CancellationTokenSource _lifetimeCts = new();
    private readonly ConcurrentDictionary<string, CancellationTokenSource> _active = new(StringComparer.Ordinal);
    private readonly Dictionary<string, ActiveSubEntry> _activeSubs = new(StringComparer.Ordinal);
    private readonly object _subLock = new();
    private int _inFlight;
    private volatile bool _disposed;

    public TalkDSLCmdRunner(Action<object?> dispatch) => _dispatch = dispatch;

    /// <summary>Optional host hook for <see cref="TalkDSLCmdKind.Animate"/> (Live Avalonia / desktop chrome).</summary>
    public Action<string>? AnimateKeyHandler { get; set; }

    /// <summary>Optional host hook for <see cref="TalkDSLCmdKind.Swipe"/> — (animationKey, position).</summary>
    public Action<string, int>? SwipeHandler { get; set; }

    public int InFlightCount => Volatile.Read(ref _inFlight);

    public int ActiveSubscriptionCount
    {
        get
        {
            lock (_subLock)
                return _activeSubs.Count;
        }
    }

    public event Action? StateChanged;

    public void Execute(TalkDSLCmd cmd)
    {
        if (_disposed || cmd.Kind == TalkDSLCmdKind.None) return;

        switch (cmd.Kind)
        {
            case TalkDSLCmdKind.OfMsg:
                _dispatch(cmd.Message);
                break;

            case TalkDSLCmdKind.Batch:
                foreach (var child in cmd.Commands)
                    Execute(child);
                break;

            case TalkDSLCmdKind.Animate:
                // Desktop/native hosts may wire AnimateKeyHandler; default is a safe no-op.
                if (!string.IsNullOrEmpty(cmd.Key))
                    AnimateKeyHandler?.Invoke(cmd.Key);
                break;

            case TalkDSLCmdKind.Swipe:
                if (!string.IsNullOrEmpty(cmd.Key) && SwipeHandler is not null)
                    SwipeHandler.Invoke(cmd.Key, TalkDSLRuntime.Int(cmd.Message));
                break;

            case TalkDSLCmdKind.Cancel:
                if (!string.IsNullOrEmpty(cmd.Key) && _active.TryRemove(cmd.Key, out var existing))
                {
                    try { existing.Cancel(); } catch (ObjectDisposedException) { }
                    try { existing.Dispose(); } catch (ObjectDisposedException) { }
                    StateChanged?.Invoke();
                }
                break;

            case TalkDSLCmdKind.Delay:
            {
                var cts = Register(cmd.Key, out var trackKey);
                var ct = cts.Token;
                Interlocked.Increment(ref _inFlight);
                StateChanged?.Invoke();
                _ = Task.Run(async () =>
                {
                    try
                    {
                        await Task.Delay(cmd.DelayMs, ct).ConfigureAwait(false);
                        if (!ct.IsCancellationRequested && !_disposed)
                            _dispatch(cmd.Message);
                    }
                    catch (OperationCanceledException) { }
                    finally
                    {
                        Interlocked.Decrement(ref _inFlight);
                        Release(trackKey, cts);
                    }
                }, ct);
                break;
            }

            case TalkDSLCmdKind.RunBlock when cmd.WorkBlock is not null:
            {
                var cts = Register(cmd.Key, out var trackKey);
                var ct = cts.Token;
                Interlocked.Increment(ref _inFlight);
                StateChanged?.Invoke();
                _ = Task.Run(() =>
                {
                    try
                    {
                        ct.ThrowIfCancellationRequested();
                        var val = TalkDSLRuntime.CallBlock(cmd.WorkBlock);
                        if (!ct.IsCancellationRequested && !_disposed && cmd.OnSuccess is not null)
                        {
                            var msg = TalkDSLRuntime.CallBlock(cmd.OnSuccess, val);
                            if (!ct.IsCancellationRequested && !_disposed && msg is not null)
                                _dispatch(msg);
                        }
                    }
                    catch (OperationCanceledException) { }
                    catch (Exception ex)
                    {
                        if (!ct.IsCancellationRequested && !_disposed && cmd.OnError is not null)
                        {
                            var msg = TalkDSLRuntime.CallBlock(cmd.OnError, TalkDSLTask.UnwrapError(ex));
                            if (!ct.IsCancellationRequested && !_disposed && msg is not null)
                                _dispatch(msg);
                        }
                    }
                    finally
                    {
                        Interlocked.Decrement(ref _inFlight);
                        Release(trackKey, cts);
                    }
                });
                break;
            }

            case TalkDSLCmdKind.RunTask when cmd.Task is not null:
            {
                var task = cmd.Task;
                var cts = Register(cmd.Key, out var trackKey);
                var ct = cts.Token;
                var reg = ct.Register(() => task.Cancel());
                Interlocked.Increment(ref _inFlight);
                StateChanged?.Invoke();
                _ = Task.Run(async () =>
                {
                    try
                    {
                        var val = await task.InnerTask.WaitAsync(ct).ConfigureAwait(false);
                        if (!ct.IsCancellationRequested && !_disposed && cmd.OnSuccess is not null)
                        {
                            var msg = TalkDSLRuntime.CallBlock(cmd.OnSuccess, val);
                            if (!ct.IsCancellationRequested && !_disposed && msg is not null)
                                _dispatch(msg);
                        }
                    }
                    catch (OperationCanceledException) { }
                    catch (Exception ex)
                    {
                        if (!ct.IsCancellationRequested && !_disposed && cmd.OnError is not null)
                        {
                            var msg = TalkDSLRuntime.CallBlock(cmd.OnError, TalkDSLTask.UnwrapError(ex));
                            if (!ct.IsCancellationRequested && !_disposed && msg is not null)
                                _dispatch(msg);
                        }
                    }
                    finally
                    {
                        reg.Dispose();
                        Interlocked.Decrement(ref _inFlight);
                        Release(trackKey, cts);
                    }
                });
                break;
            }
        }
    }

    public void ReconcileSubscriptions(object? rawSub)
    {
        if (_disposed) return;

        var sub = rawSub as TalkDSLSub ?? TalkDSLSub.None;
        var desired = sub.FlattenByKey();
        bool changed = false;

        lock (_subLock)
        {
            if (_disposed) return;

            var toRemove = _activeSubs.Keys.Where(k => !desired.ContainsKey(k)).ToList();
            foreach (var key in toRemove)
            {
                if (_activeSubs.Remove(key, out var removed))
                {
                    try { removed.Cts.Cancel(); } catch (ObjectDisposedException) { }
                    try { removed.Cts.Dispose(); } catch (ObjectDisposedException) { }
                    changed = true;
                }
            }

            foreach (var (key, spec) in desired)
            {
                var sig = TalkDSLRuntime.FormatValue(spec.Message);
                if (_activeSubs.TryGetValue(key, out var existing))
                {
                    if (existing.IntervalMs == spec.IntervalMs && string.Equals(existing.MessageSignature, sig, StringComparison.Ordinal))
                        continue;

                    try { existing.Cts.Cancel(); } catch (ObjectDisposedException) { }
                    try { existing.Cts.Dispose(); } catch (ObjectDisposedException) { }
                    _activeSubs.Remove(key);
                }

                var cts = CancellationTokenSource.CreateLinkedTokenSource(_lifetimeCts.Token);
                _activeSubs[key] = new ActiveSubEntry(spec.IntervalMs, sig, cts);
                StartEverySubscription(spec, cts.Token);
                changed = true;
            }
        }

        if (changed)
            StateChanged?.Invoke();
    }

    private void StartEverySubscription(TalkDSLSub spec, CancellationToken ct)
    {
        _ = Task.Run(async () =>
        {
            using var timer = new PeriodicTimer(TimeSpan.FromMilliseconds(spec.IntervalMs));
            try
            {
                while (await timer.WaitForNextTickAsync(ct).ConfigureAwait(false))
                {
                    if (ct.IsCancellationRequested || _disposed) break;
                    _dispatch(spec.Message);
                }
            }
            catch (OperationCanceledException) { }
        }, ct);
    }

    private CancellationTokenSource Register(string? key, out string trackKey)
    {
        trackKey = string.IsNullOrEmpty(key) ? $"__anon_{Guid.NewGuid():N}" : key;
        var cts = CancellationTokenSource.CreateLinkedTokenSource(_lifetimeCts.Token);
        if (!string.IsNullOrEmpty(key) && _active.TryGetValue(key, out var prev))
        {
            try { prev.Cancel(); } catch (ObjectDisposedException) { }
        }
        _active[trackKey] = cts;
        return cts;
    }

    private void Release(string trackKey, CancellationTokenSource cts)
    {
        if (_active.TryGetValue(trackKey, out var cur) && ReferenceEquals(cur, cts))
            _active.TryRemove(trackKey, out _);
        try { cts.Dispose(); } catch (ObjectDisposedException) { }
        StateChanged?.Invoke();
    }

    public void CancelAll()
    {
        foreach (var kv in _active.ToArray())
        {
            if (_active.TryRemove(kv.Key, out var cts))
            {
                try { cts.Cancel(); } catch (ObjectDisposedException) { }
                try { cts.Dispose(); } catch (ObjectDisposedException) { }
            }
        }
        lock (_subLock)
        {
            foreach (var entry in _activeSubs.Values)
            {
                try { entry.Cts.Cancel(); } catch (ObjectDisposedException) { }
                try { entry.Cts.Dispose(); } catch (ObjectDisposedException) { }
            }
            _activeSubs.Clear();
        }
    }

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        CancelAll();
        try { _lifetimeCts.Cancel(); } catch (ObjectDisposedException) { }
        try { _lifetimeCts.Dispose(); } catch (ObjectDisposedException) { }
    }
}

public sealed class TalkDSLOption
{
    public bool IsSome { get; }
    public object? Value { get; }
    public static readonly TalkDSLOption None = new(false, null);
    private TalkDSLOption(bool isSome, object? value) { IsSome = isSome; Value = value; }
    public static TalkDSLOption Some(object? value) => new(true, value);
    public static TalkDSLOption OfNullable(object? value) => value is null ? None : Some(value);
    public override string ToString() => IsSome ? $"Some({TalkDSLRuntime.AsString(Value)})" : "None";
}

public sealed class TalkDSLResult
{
    public bool IsOk { get; }
    public object? Value { get; }
    public object? Error { get; }
    private TalkDSLResult(bool isOk, object? value, object? error) { IsOk = isOk; Value = value; Error = error; }
    public static TalkDSLResult Ok(object? value) => new(true, value, null);
    public static TalkDSLResult Fail(object? error) => new(false, null, error);
    public override string ToString() => IsOk ? $"Ok({TalkDSLRuntime.AsString(Value)})" : $"Error({TalkDSLRuntime.AsString(Error)})";
}

public class ComputationBuilder
{
    public virtual object? Yourself() => this;
    public virtual object? BindDo(object? m, object? fn) => TalkDSLRuntime.CallBlock(fn, m);
    public virtual object? Return(object? value) => value;
    public virtual object? ReturnFrom(object? m) => m;
    public virtual object? Zero() => null;
    public virtual object? Yield(object? value) => Return(value);
    public virtual object? YieldFrom(object? m) => ReturnFrom(m);
    public virtual object? CombineWith(object? first, object? secondBlock)
        => BindDo(first, (Func<object?, object?>)(_ => TalkDSLRuntime.CallBlock(secondBlock)));
    public virtual object? ForDo(object? collection, object? bodyBlock)
    {
        object? acc = Zero();
        foreach (var item in TalkDSLRuntime.CoerceList(collection))
        {
            var cur = item;
            acc = CombineWith(acc, (Func<object?>)(() => TalkDSLRuntime.CallBlock(bodyBlock, cur)));
        }
        return acc;
    }
    public virtual object? MergeWithDo(object? first, object? second, object? fn)
        => BindDo(first, (Func<object?, object?>)(a => BindDo(second, (Func<object?, object?>)(b => TalkDSLRuntime.CallBlock(fn, a, b)))));
}

public class OptionBuilder : ComputationBuilder
{
    public static readonly OptionBuilder Shared = new();
    public override object? BindDo(object? m, object? fn)
    {
        var opt = TalkDSLRuntime.CoerceOption(m);
        return opt.IsSome ? TalkDSLRuntime.CallBlock(fn, opt.Value) : TalkDSLOption.None;
    }
    public override object? Return(object? value) => TalkDSLOption.Some(value);
    public override object? ReturnFrom(object? m) => TalkDSLRuntime.CoerceOption(m);
    public override object? Zero() => TalkDSLOption.None;
    public override object? CombineWith(object? first, object? secondBlock)
    {
        var opt = TalkDSLRuntime.CoerceOption(first);
        return opt.IsSome ? opt : TalkDSLRuntime.CallBlock(secondBlock);
    }
    public override object? MergeWithDo(object? first, object? second, object? fn)
    {
        var o1 = TalkDSLRuntime.CoerceOption(first);
        var o2 = TalkDSLRuntime.CoerceOption(second);
        return o1.IsSome && o2.IsSome ? TalkDSLRuntime.CallBlock(fn, o1.Value, o2.Value) : TalkDSLOption.None;
    }
}

public class ResultBuilder : ComputationBuilder
{
    public static readonly ResultBuilder Shared = new();
    public override object? BindDo(object? m, object? fn)
    {
        var res = TalkDSLRuntime.CoerceResult(m);
        return res.IsOk ? TalkDSLRuntime.CallBlock(fn, res.Value) : res;
    }
    public override object? Return(object? value) => TalkDSLResult.Ok(value);
    public override object? ReturnFrom(object? m) => TalkDSLRuntime.CoerceResult(m);
    public override object? Zero() => TalkDSLResult.Ok(null);
    public override object? CombineWith(object? first, object? secondBlock)
        => first is TalkDSLResult r && !r.IsOk ? r : TalkDSLRuntime.CallBlock(secondBlock);
    public override object? MergeWithDo(object? first, object? second, object? fn)
    {
        var r1 = TalkDSLRuntime.CoerceResult(first);
        var r2 = TalkDSLRuntime.CoerceResult(second);
        if (!r1.IsOk) return r1;
        if (!r2.IsOk) return r2;
        return TalkDSLRuntime.CallBlock(fn, r1.Value, r2.Value);
    }
}

public class ListBuilder : ComputationBuilder
{
    public static readonly ListBuilder Shared = new();
    public override object? BindDo(object? m, object? fn) => TalkDSLRuntime.FlatMap(m, fn);
    public override object? Return(object? value) => new List<object?> { value };
    public override object? ReturnFrom(object? m) => TalkDSLRuntime.CoerceList(m);
    public override object? Zero() => new List<object?>();
    public override object? Yield(object? value) => new List<object?> { value };
    public override object? YieldFrom(object? m) => TalkDSLRuntime.CoerceList(m);
    public override object? CombineWith(object? first, object? secondBlock)
        => TalkDSLRuntime.ListConcat(first, TalkDSLRuntime.CallBlock(secondBlock));
    public override object? ForDo(object? collection, object? bodyBlock) => TalkDSLRuntime.FlatMap(collection, bodyBlock);
    public override object? MergeWithDo(object? first, object? second, object? fn)
    {
        var acc = new List<object?>();
        var list2 = TalkDSLRuntime.CoerceList(second);
        foreach (var a in TalkDSLRuntime.CoerceList(first))
        {
            foreach (var b in list2)
            {
                var mapped = TalkDSLRuntime.CallBlock(fn, a, b);
                if (mapped is IEnumerable<object?> seq && mapped is not string) acc.AddRange(seq);
                else if (mapped is not null) acc.Add(mapped);
            }
        }
        return acc;
    }
}

public class OfflineSyncEngine
{
    public string EndpointUrl { get; }
    public OfflineSyncEngine(string endpointUrl = "https://api.example.com") => EndpointUrl = endpointUrl;

    public string EnqueueRecord(object? entityId, object? payloadJson)
        => $"QUEUED[{TalkDSLRuntime.AsString(entityId)}] -> {EndpointUrl} ({TalkDSLRuntime.AsString(payloadJson)})";
}

// =========================================================================
// Canonical AppIr Primitive Schema Types & Native AOT Bindings
// =========================================================================

[AttributeUsage(AttributeTargets.Method, Inherited = false)]
internal sealed class TalkDslRenderAttribute : Attribute { }

[AttributeUsage(AttributeTargets.Method, Inherited = false)]
internal sealed class TalkDslUpdateAttribute : Attribute { }

[AttributeUsage(AttributeTargets.Method, Inherited = false)]
internal sealed class TalkDslPureAttribute : Attribute { }

[AttributeUsage(AttributeTargets.Method, Inherited = false)]
internal sealed class TalkDslPrimitiveAttribute : Attribute
{
    public bool IsPure { get; set; }
}

public enum AppIrErrorKind
{
    None = 0,
    InvalidArgument = 1,
    NotFound = 2,
    PermissionDenied = 3,
    Cancelled = 4,
    Timeout = 5,
    NetworkError = 6,
    HttpStatusError = 7,
    IoError = 8,
    CryptoError = 9,
    FormatError = 10,
    UnsupportedOperation = 11
}

public readonly record struct AppIrUnit
{
    public static readonly AppIrUnit Value = default;
}

public readonly record struct AppIrOptional<T>(bool HasValue, T? Value)
{
    public static AppIrOptional<T> None => new(false, default);
    public static AppIrOptional<T> Some(T value) => new(true, value);
    public static AppIrOptional<T> OfNullable(T? value) => value is null ? None : Some(value);

    public TResult Match<TResult>(Func<T, TResult> onSome, Func<TResult> onNone)
        => HasValue ? onSome(Value!) : onNone();
}

public readonly record struct AppIrResult<T>(bool IsOk, T? Value, AppIrErrorKind Error, string? ErrorDetail)
{
    public static AppIrResult<T> Ok(T value) => new(true, value, AppIrErrorKind.None, null);
    public static AppIrResult<T> Fail(AppIrErrorKind error, string? detail = null) => new(false, default, error, detail);

    public TResult Match<TResult>(Func<T, TResult> onOk, Func<AppIrErrorKind, string?, TResult> onError)
        => IsOk ? onOk(Value!) : onError(Error, ErrorDetail);

    public TalkDSLResult ToRuntimeResult()
        => IsOk ? TalkDSLResult.Ok(Value) : TalkDSLResult.Fail($"{Error}: {ErrorDetail ?? ""}".TrimEnd(':', ' '));
}

public static class TalkDSLPrimitives
{
    private static readonly HttpClient PrimitiveHttpClient = new() { Timeout = TimeSpan.FromSeconds(30) };

    [TalkDslPrimitive(IsPure = true)]
    public static AppIrResult<double> PricingCalculateTax(double amount, double taxRate)
    {
        if (double.IsNaN(amount) || double.IsInfinity(amount) || double.IsNaN(taxRate) || double.IsInfinity(taxRate))
            return AppIrResult<double>.Fail(AppIrErrorKind.InvalidArgument, "Amount and taxRate must be finite.");
        return AppIrResult<double>.Ok(Math.Round(amount * (1.0 + taxRate), 2));
    }

    [TalkDslPrimitive(IsPure = true)]
    public static AppIrResult<string> CryptoSealSecret(string plainText, string keySeed)
    {
        if (plainText is null || keySeed is null)
            return AppIrResult<string>.Fail(AppIrErrorKind.InvalidArgument, "PlainText and keySeed are required.");
        var digest = System.Security.Cryptography.SHA256.HashData(
            System.Text.Encoding.UTF8.GetBytes(plainText + keySeed));
        return AppIrResult<string>.Ok(Convert.ToBase64String(digest));
    }

    [TalkDslPrimitive(IsPure = false)]
    public static AppIrResult<AppIrOptional<string>> OsEnv(string name)
    {
        if (string.IsNullOrWhiteSpace(name))
            return AppIrResult<AppIrOptional<string>>.Fail(AppIrErrorKind.InvalidArgument, "Variable name is required.");
        var value = Environment.GetEnvironmentVariable(name);
        return AppIrResult<AppIrOptional<string>>.Ok(AppIrOptional<string>.OfNullable(value));
    }

    [TalkDslPrimitive(IsPure = false)]
    public static AppIrResult<string> SyncEnqueueRecord(string entityId, string payloadJson)
    {
        if (string.IsNullOrWhiteSpace(entityId))
            return AppIrResult<string>.Fail(AppIrErrorKind.InvalidArgument, "EntityId is required.");
        return AppIrResult<string>.Ok($"QUEUED[{entityId}] -> local ({payloadJson})");
    }

    [TalkDslPrimitive(IsPure = false)]
    public static AppIrResult<AppIrUnit> TranscriptShow(string message)
    {
        Console.WriteLine(message);
        return AppIrResult<AppIrUnit>.Ok(AppIrUnit.Value);
    }

    [TalkDslPrimitive(IsPure = true)]
    public static AppIrResult<long> ScreenWidth() => AppIrResult<long>.Ok(1024L);
    [TalkDslPrimitive(IsPure = true)]
    public static AppIrResult<long> ScreenHeight() => AppIrResult<long>.Ok(768L);
    [TalkDslPrimitive(IsPure = true)]
    public static AppIrResult<IReadOnlyList<string>> SpeechLocales()
        => AppIrResult<IReadOnlyList<string>>.Ok(new[] { "en-US", "en-GB", "de-DE", "fr-FR", "es-ES", "it-IT", "ja-JP", "zh-CN" });

    [TalkDslPrimitive(IsPure = false)]
    public static async Task<AppIrResult<string>> HttpGetAsync(string url, CancellationToken cancellationToken = default)
    {
        if (string.IsNullOrWhiteSpace(url) || !Uri.TryCreate(url, UriKind.Absolute, out var uri))
            return AppIrResult<string>.Fail(AppIrErrorKind.InvalidArgument, "Invalid URL.");
        try
        {
            using var resp = await PrimitiveHttpClient.GetAsync(uri, cancellationToken).ConfigureAwait(false);
            if (!resp.IsSuccessStatusCode)
                return AppIrResult<string>.Fail(AppIrErrorKind.HttpStatusError, $"HTTP {(int)resp.StatusCode}");
            var text = await resp.Content.ReadAsStringAsync(cancellationToken).ConfigureAwait(false);
            return AppIrResult<string>.Ok(text);
        }
        catch (OperationCanceledException)
        {
            return AppIrResult<string>.Fail(AppIrErrorKind.Cancelled);
        }
        catch (HttpRequestException ex)
        {
            return AppIrResult<string>.Fail(AppIrErrorKind.NetworkError, ex.Message);
        }
    }

    [TalkDslPrimitive(IsPure = false)]
    public static async Task<AppIrResult<byte[]>> HttpGetBytesAsync(string url, CancellationToken cancellationToken = default)
    {
        if (string.IsNullOrWhiteSpace(url) || !Uri.TryCreate(url, UriKind.Absolute, out var uri))
            return AppIrResult<byte[]>.Fail(AppIrErrorKind.InvalidArgument, "Invalid URL.");
        try
        {
            using var resp = await PrimitiveHttpClient.GetAsync(uri, cancellationToken).ConfigureAwait(false);
            if (!resp.IsSuccessStatusCode)
                return AppIrResult<byte[]>.Fail(AppIrErrorKind.HttpStatusError, $"HTTP {(int)resp.StatusCode}");
            var bytes = await resp.Content.ReadAsByteArrayAsync(cancellationToken).ConfigureAwait(false);
            return AppIrResult<byte[]>.Ok(bytes);
        }
        catch (OperationCanceledException)
        {
            return AppIrResult<byte[]>.Fail(AppIrErrorKind.Cancelled);
        }
        catch (HttpRequestException ex)
        {
            return AppIrResult<byte[]>.Fail(AppIrErrorKind.NetworkError, ex.Message);
        }
    }

    [TalkDslPrimitive(IsPure = false)]
    public static async Task<AppIrResult<string>> HttpPostAsync(
        string url,
        IReadOnlyDictionary<string, string> headers,
        string body,
        CancellationToken cancellationToken = default)
    {
        if (string.IsNullOrWhiteSpace(url) || !Uri.TryCreate(url, UriKind.Absolute, out var uri))
            return AppIrResult<string>.Fail(AppIrErrorKind.InvalidArgument, "Invalid URL.");
        try
        {
            using var req = new HttpRequestMessage(HttpMethod.Post, uri);
            var contentType = "application/json";
            foreach (var kv in headers)
            {
                if (string.Equals(kv.Key, "Content-Type", StringComparison.OrdinalIgnoreCase))
                    contentType = kv.Value;
                else
                    req.Headers.TryAddWithoutValidation(kv.Key, kv.Value);
            }
            req.Content = new StringContent(body ?? string.Empty, System.Text.Encoding.UTF8, contentType);
            using var resp = await PrimitiveHttpClient.SendAsync(req, cancellationToken).ConfigureAwait(false);
            if (!resp.IsSuccessStatusCode)
                return AppIrResult<string>.Fail(AppIrErrorKind.HttpStatusError, $"HTTP {(int)resp.StatusCode}");
            var text = await resp.Content.ReadAsStringAsync(cancellationToken).ConfigureAwait(false);
            return AppIrResult<string>.Ok(text);
        }
        catch (OperationCanceledException)
        {
            return AppIrResult<string>.Fail(AppIrErrorKind.Cancelled);
        }
        catch (HttpRequestException ex)
        {
            return AppIrResult<string>.Fail(AppIrErrorKind.NetworkError, ex.Message);
        }
    }
    public static readonly IReadOnlyList<string> RegisteredContracts = new[]
    {
        "io.talkdsl.http.Get",
        "io.talkdsl.http.GetBytes",
        "io.talkdsl.http.Post",
        "io.talkdsl.os.Env",
        "io.talkdsl.io.TranscriptShow",
        "io.talkdsl.io.TranscriptShowCr",
        "io.talkdsl.io.TranscriptCr",
        "io.talkdsl.io.TranscriptClear",
        "io.talkdsl.random.RgbHex",
        "io.talkdsl.random.RandomRgbHex",
        "io.talkdsl.storage.PickFolder",
        "io.talkdsl.storage.PickFolderInitial",
        "io.talkdsl.storage.CountFiles",
        "io.talkdsl.speech.Listen",
        "io.talkdsl.speech.Stop",
        "io.talkdsl.speech.Locales",
        "io.talkdsl.speech.Speak",
        "io.talkdsl.speech.SpeakLocale",
        "io.talkdsl.ui.ScreenWidth",
        "io.talkdsl.ui.ScreenHeight",
        "io.talkdsl.ui.ScreenOrientation",
        "io.talkdsl.ui.ScreenSizeClass",
        "io.talkdsl.pricing.CalculateTax",
        "io.talkdsl.crypto.SealSecret",
        "io.talkdsl.sync.EnqueueRecord",
    };
}

public static class TalkDSLFlyoutBindings
{
    public const double CompactPaneLength = 0;
    public const int FlyoutSlot = 0;
    public const int DetailSlot = 1;

    public static string Describe(TalkDSLWidget node)
    {
        var paneWidth = node.DoubleProp("paneWidth", 250);
        var isOpen = node.BoolProp("isOpen");
        var hasPane = node.Children.Count > FlyoutSlot && node.Children[FlyoutSlot].Kind.Length > 0;
        var hasDetail = node.Children.Count > DetailSlot && node.Children[DetailSlot].Kind.Length > 0;
        return "Avalonia.Controls.SplitView"
            + " OpenPaneLength=" + paneWidth.ToString(System.Globalization.CultureInfo.InvariantCulture)
            + " CompactPaneLength=" + CompactPaneLength.ToString(System.Globalization.CultureInfo.InvariantCulture)
            + " IsPaneOpen=" + isOpen
            + " DisplayMode=" + (isOpen ? "Inline|Overlay" : "detail")
            + " Pane=" + (hasPane ? "Children[0]" : "empty")
            + " Content=" + (hasDetail ? "Children[1]" : "empty");
    }
}

public static class PricingEngineExports
{
    public static double CalculateTax(double amount, double taxRate)
        => Math.Round(amount * (1.0 + taxRate), 2);
}

public static class DotNetVault
{
    public static string SealSecret(string plainText, string keySeed)
        => Convert.ToBase64String(System.Security.Cryptography.SHA256.HashData(
            System.Text.Encoding.UTF8.GetBytes(plainText + keySeed)));
}

public static class LocalSyncQueue
{
    public static string Enqueue(object? entityId, object? payloadJson)
        => $"QUEUED[{TalkDSLRuntime.AsString(entityId)}] -> local ({TalkDSLRuntime.AsString(payloadJson)})";
}
public partial class ClassHierarchyApp : TalkDSLMVUApp
{

    public override object? Init()
    {
        return TalkDSLRuntime.Dict((new TalkDSLSymbol("entries"), this.HierarchyEntries()));
    }

    [TalkDslUpdate]
    public override object? UpdateModel(object? msg, object? model)
    {
        return TalkDSLRuntime.Match(msg, (new TalkDSLSymbol("_"), (Func<object?>)(() => { return model; })));
    }

    [TalkDslRender]
    public override object? ViewDispatch(object? model, object? dispatch)
    {
        object? entries = null;
        object? header = null;
        object? listSurface = null;
        entries = TalkDSLRuntime.IfNil(TalkDSLRuntime.At(model, new TalkDSLSymbol("entries")), (Func<object?>)(() => { return this.HierarchyEntries(); }));
        header = ((Func<object?>)(() => { object? _r1 = new TalkDSLWidget("VerticalStack"); _ = TalkDSLRuntime.WidgetProp(_r1, "rowWeight", 0); _ = TalkDSLRuntime.WidgetProp(_r1, "spacing", 6); _ = TalkDSLRuntime.WidgetAdd(_r1, ((Func<object?>)(() => { object? _r2 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r2, "text", ".NET MAUI · REFLECTION"); _ = TalkDSLRuntime.WidgetProp(_r2, "fontFamily", "InterSemiBold"); _ = TalkDSLRuntime.WidgetProp(_r2, "fontSize", 12); _ = TalkDSLRuntime.WidgetProp(_r2, "characterSpacing", 1.2); _ = TalkDSLRuntime.WidgetProp(_r2, "color", "{AppThemeBinding Light=#512BD4, Dark=#A893FF}"); return _r2; }))()); _ = TalkDSLRuntime.WidgetAdd(_r1, ((Func<object?>)(() => { object? _r3 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r3, "text", "Class hierarchy"); _ = TalkDSLRuntime.WidgetProp(_r3, "fontFamily", "InterBold"); _ = TalkDSLRuntime.WidgetProp(_r3, "fontSize", 28); _ = TalkDSLRuntime.WidgetProp(_r3, "color", "{AppThemeBinding Light=#17151F, Dark=#F4F2FA}"); return _r3; }))()); _ = TalkDSLRuntime.WidgetAdd(_r1, ((Func<object?>)(() => { object? _r4 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r4, "text", "The public top-level types in Microsoft.Maui.Controls, each indented under its base class. Abstract and static classes, which you can't create, are highlighted."); _ = TalkDSLRuntime.WidgetProp(_r4, "fontFamily", "InterRegular"); _ = TalkDSLRuntime.WidgetProp(_r4, "fontSize", 16); _ = TalkDSLRuntime.WidgetProp(_r4, "color", "{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}"); _ = TalkDSLRuntime.WidgetProp(_r4, "wrap", true); return _r4; }))()); _ = TalkDSLRuntime.WidgetAdd(_r1, this.LegendBar(TalkDSLRuntime.Size(entries))); return _r1; }))();
        listSurface = ((Func<object?>)(() => { object? _r5 = new TalkDSLWidget("Card"); _ = TalkDSLRuntime.WidgetProp(_r5, "rowWeight", 1); _ = TalkDSLRuntime.WidgetProp(_r5, "padding", 0); _ = TalkDSLRuntime.WidgetProp(_r5, "cornerRadius", 24); _ = TalkDSLRuntime.WidgetProp(_r5, "borderThickness", 1); _ = TalkDSLRuntime.WidgetProp(_r5, "borderColor", "{AppThemeBinding Light=#E3E0EC, Dark=#353146}"); _ = TalkDSLRuntime.WidgetProp(_r5, "backgroundColor", "{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}"); _ = TalkDSLRuntime.WidgetAdd(_r5, ((Func<object?>)(() => { object? _r6 = new TalkDSLWidget("ScrollView"); _ = TalkDSLRuntime.WidgetAdd(_r6, this.TypeListView(entries)); return _r6; }))()); return _r5; }))();
        return ((Func<object?>)(() => { object? _r7 = new TalkDSLWidget("VerticalStack"); _ = TalkDSLRuntime.WidgetProp(_r7, "equalChildren", true); _ = TalkDSLRuntime.WidgetProp(_r7, "spacing", 16); _ = TalkDSLRuntime.WidgetProp(_r7, "padding", "20,16,20,24"); _ = TalkDSLRuntime.WidgetProp(_r7, "backgroundColor", "{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}"); _ = TalkDSLRuntime.WidgetAdd(_r7, header); _ = TalkDSLRuntime.WidgetAdd(_r7, listSurface); return _r7; }))();
    }

    public virtual object? LegendBar(object? typeCount)
    {
        object? abstractPill = null;
        object? otherPill = null;
        object? countLabel = null;
        abstractPill = ((Func<object?>)(() => { object? _r1 = new TalkDSLWidget("Card"); _ = TalkDSLRuntime.WidgetProp(_r1, "padding", "12,5"); _ = TalkDSLRuntime.WidgetProp(_r1, "cornerRadius", 14); _ = TalkDSLRuntime.WidgetProp(_r1, "borderThickness", 1); _ = TalkDSLRuntime.WidgetProp(_r1, "borderColor", "{AppThemeBinding Light=#E3E0EC, Dark=#353146}"); _ = TalkDSLRuntime.WidgetProp(_r1, "backgroundColor", "{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}"); _ = TalkDSLRuntime.WidgetAdd(_r1, ((Func<object?>)(() => { object? _r2 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r2, "text", "Abstract or static classes"); _ = TalkDSLRuntime.WidgetProp(_r2, "fontFamily", "InterSemiBold"); _ = TalkDSLRuntime.WidgetProp(_r2, "fontSize", 13); _ = TalkDSLRuntime.WidgetProp(_r2, "color", "{AppThemeBinding Light=#512BD4, Dark=#A893FF}"); return _r2; }))()); return _r1; }))();
        otherPill = ((Func<object?>)(() => { object? _r3 = new TalkDSLWidget("Card"); _ = TalkDSLRuntime.WidgetProp(_r3, "padding", "12,5"); _ = TalkDSLRuntime.WidgetProp(_r3, "cornerRadius", 14); _ = TalkDSLRuntime.WidgetProp(_r3, "borderThickness", 1); _ = TalkDSLRuntime.WidgetProp(_r3, "borderColor", "{AppThemeBinding Light=#E3E0EC, Dark=#353146}"); _ = TalkDSLRuntime.WidgetProp(_r3, "backgroundColor", "{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}"); _ = TalkDSLRuntime.WidgetAdd(_r3, ((Func<object?>)(() => { object? _r4 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r4, "text", "Other types"); _ = TalkDSLRuntime.WidgetProp(_r4, "fontFamily", "InterRegular"); _ = TalkDSLRuntime.WidgetProp(_r4, "fontSize", 13); _ = TalkDSLRuntime.WidgetProp(_r4, "color", "{AppThemeBinding Light=#17151F, Dark=#F4F2FA}"); return _r4; }))()); return _r3; }))();
        countLabel = ((Func<object?>)(() => { object? _r5 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r5, "text", TalkDSLRuntime.Concat(TalkDSLRuntime.AsString(typeCount), " types")); _ = TalkDSLRuntime.WidgetProp(_r5, "fontFamily", "InterRegular"); _ = TalkDSLRuntime.WidgetProp(_r5, "fontSize", 13); _ = TalkDSLRuntime.WidgetProp(_r5, "color", "{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}"); _ = TalkDSLRuntime.WidgetProp(_r5, "margin", "4,6,0,4"); return _r5; }))();
        return ((Func<object?>)(() => { object? _r6 = new TalkDSLWidget("WrapStack"); _ = TalkDSLRuntime.WidgetProp(_r6, "spacing", 8); _ = TalkDSLRuntime.WidgetProp(_r6, "margin", "0,6,0,0"); _ = TalkDSLRuntime.WidgetAdd(_r6, abstractPill); _ = TalkDSLRuntime.WidgetAdd(_r6, otherPill); _ = TalkDSLRuntime.WidgetAdd(_r6, countLabel); return _r6; }))();
    }

    public virtual object? TypeListView(object? entries)
    {
        return TalkDSLRuntime.InjectInto(entries, ((Func<object?>)(() => { object? _r1 = new TalkDSLWidget("VerticalStack"); _ = TalkDSLRuntime.WidgetProp(_r1, "padding", "20,16"); _ = TalkDSLRuntime.WidgetProp(_r1, "spacing", 6); return _r1; }))(), (Func<object?, object?, object?>)((object? stack, object? entry) => { return ((Func<object?>)(() => { object? _r2 = stack; _ = TalkDSLRuntime.WidgetAdd(_r2, this.TypeRow(entry)); return _r2; }))(); }));
    }

    public virtual object? TypeRow(object? entry)
    {
        object? name = null;
        object? level = null;
        object? isAbstract = null;
        object? indent = null;
        name = TalkDSLRuntime.AsString(TalkDSLRuntime.At(entry, 1));
        level = TalkDSLRuntime.At(entry, 2);
        isAbstract = TalkDSLRuntime.Eq(TalkDSLRuntime.At(entry, 3), true);
        indent = TalkDSLRuntime.Concat(TalkDSLRuntime.AsString(TalkDSLRuntime.Mul(level, 20)), ",0,0,0");
        return ((Func<object?>)(() => { object? _r1 = new TalkDSLWidget("Label"); _ = TalkDSLRuntime.WidgetProp(_r1, "text", name); _ = TalkDSLRuntime.WidgetProp(_r1, "fontSize", 15); _ = TalkDSLRuntime.WidgetProp(_r1, "margin", indent); _ = TalkDSLRuntime.WidgetProp(_r1, "fontFamily", (TalkDSLRuntime.Bool(isAbstract) ? TalkDSLRuntime.CallBlock((Func<object?>)(() => { return "InterSemiBold"; })) : TalkDSLRuntime.CallBlock((Func<object?>)(() => { return "InterRegular"; })))); _ = TalkDSLRuntime.WidgetProp(_r1, "color", (TalkDSLRuntime.Bool(isAbstract) ? TalkDSLRuntime.CallBlock((Func<object?>)(() => { return "{AppThemeBinding Light=#512BD4, Dark=#A893FF}"; })) : TalkDSLRuntime.CallBlock((Func<object?>)(() => { return "{AppThemeBinding Light=#17151F, Dark=#F4F2FA}"; })))); return _r1; }))();
    }

    public virtual object? HierarchyEntries()
    {
        return new List<object?> { new List<object?> { "System.Object", 0, false }, new List<object?> { "AccessibilityExtensions", 1, true }, new List<object?> { "ActionSheetArguments", 1, false }, new List<object?> { "AlertArguments", 1, false }, new List<object?> { "AndExpandLayoutManager", 1, false }, new List<object?> { "Android", 1, false }, new List<object?> { "Microsoft.Maui.Animations.Animation", 1, false }, new List<object?> { "Animation", 2, false }, new List<object?> { "AnimationExtensions", 1, true }, new List<object?> { "AppHostBuilderExtensions", 1, true }, new List<object?> { "AsyncValueExtensions", 1, true }, new List<object?> { "AsyncValue<T>", 1, false }, new List<object?> { "System.Attribute", 1, true }, new List<object?> { "AcceptEmptyServiceProviderAttribute", 2, false }, new List<object?> { "AllowImplicitXmlnsDeclarationAttribute", 2, false }, new List<object?> { "ContentPropertyAttribute", 2, false }, new List<object?> { "DependencyAttribute", 2, false }, new List<object?> { "ExportEffectAttribute", 2, false }, new List<object?> { "ExportFontAttribute", 2, false }, new List<object?> { "HandlerAttribute", 2, true }, new List<object?> { "PreserveAttribute", 2, false }, new List<object?> { "QueryPropertyAttribute", 2, false }, new List<object?> { "RenderWithAttribute", 2, false }, new List<object?> { "RequireServiceAttribute", 2, false }, new List<object?> { "ResolutionGroupNameAttribute", 2, false }, new List<object?> { "VisualAttribute", 2, false }, new List<object?> { "XamlResourceIdAttribute", 2, false }, new List<object?> { "XmlnsDefinitionAttribute", 2, false }, new List<object?> { "XmlnsPrefixAttribute", 2, false }, new List<object?> { "AutoId", 1, false }, new List<object?> { "AutomationProperties", 1, false }, new List<object?> { "BindableLayout", 1, true }, new List<object?> { "BindableObject", 1, true }, new List<object?> { "BackButtonBehavior", 2, false }, new List<object?> { "Behavior", 2, true }, new List<object?> { "Behavior<T>", 3, true }, new List<object?> { "PlatformBehavior<TView, TPlatformView>", 4, true }, new List<object?> { "PlatformBehavior<TView>", 5, true }, new List<object?> { "ColumnDefinition", 2, false }, new List<object?> { "Element", 2, true }, new List<object?> { "Application", 3, false }, new List<object?> { "AppLinkEntry", 3, false }, new List<object?> { "Brush", 3, true }, new List<object?> { "GradientBrush", 4, true }, new List<object?> { "LinearGradientBrush", 5, false }, new List<object?> { "RadialGradientBrush", 5, false }, new List<object?> { "SolidColorBrush", 4, false }, new List<object?> { "Cell", 3, true }, new List<object?> { "EntryCell", 4, false }, new List<object?> { "SwitchCell", 4, false }, new List<object?> { "TextCell", 4, false }, new List<object?> { "ImageCell", 5, false }, new List<object?> { "ViewCell", 4, false }, new List<object?> { "FlyoutBase", 3, true }, new List<object?> { "MenuFlyout", 4, false }, new List<object?> { "FormattedString", 3, false }, new List<object?> { "GestureElement", 3, false }, new List<object?> { "Span", 4, false }, new List<object?> { "GestureRecognizer", 3, false }, new List<object?> { "DragGestureRecognizer", 4, false }, new List<object?> { "DropGestureRecognizer", 4, false }, new List<object?> { "LongPressGestureRecognizer", 4, false }, new List<object?> { "PanGestureRecognizer", 4, false }, new List<object?> { "PinchGestureRecognizer", 4, false }, new List<object?> { "PointerGestureRecognizer", 4, false }, new List<object?> { "SwipeGestureRecognizer", 4, false }, new List<object?> { "TapGestureRecognizer", 4, false }, new List<object?> { "GradientStop", 3, false }, new List<object?> { "ImageSource", 3, true }, new List<object?> { "FileImageSource", 4, false }, new List<object?> { "FontImageSource", 4, false }, new List<object?> { "StreamImageSource", 4, false }, new List<object?> { "UriImageSource", 4, false }, new List<object?> { "MenuBar", 3, false }, new List<object?> { "Shadow", 3, false }, new List<object?> { "ShellContentQueryParameter", 3, false }, new List<object?> { "StyleableElement", 3, true }, new List<object?> { "BaseMenuItem", 4, true }, new List<object?> { "MenuBarItem", 5, false }, new List<object?> { "MenuItem", 5, false }, new List<object?> { "MenuFlyoutItem", 6, false }, new List<object?> { "MenuFlyoutSeparator", 7, false }, new List<object?> { "MenuFlyoutSubItem", 7, false }, new List<object?> { "SwipeItem", 6, false }, new List<object?> { "ToolbarItem", 6, false }, new List<object?> { "NavigableElement", 4, false }, new List<object?> { "BaseShellItem", 5, false }, new List<object?> { "ShellContent", 6, false }, new List<object?> { "ShellGroupItem", 6, false }, new List<object?> { "ShellItem", 7, false }, new List<object?> { "FlyoutItem", 8, false }, new List<object?> { "TabBar", 8, false }, new List<object?> { "ShellSection", 7, false }, new List<object?> { "Tab", 8, false }, new List<object?> { "VisualElement", 5, false }, new List<object?> { "Page", 6, false }, new List<object?> { "FlyoutPage", 7, false }, new List<object?> { "MultiPage<T>", 7, true }, new List<object?> { "TabbedPage", 8, false }, new List<object?> { "NavigationPage", 7, false }, new List<object?> { "Shell", 7, false }, new List<object?> { "TemplatedPage", 7, false }, new List<object?> { "ContentPage", 8, false }, new List<object?> { "View", 6, false }, new List<object?> { "ActivityIndicator", 7, false }, new List<object?> { "Border", 7, false }, new List<object?> { "BoxView", 7, false }, new List<object?> { "Button", 7, false }, new List<object?> { "CheckBox", 7, false }, new List<object?> { "DatePicker", 7, false }, new List<object?> { "GraphicsView", 7, false }, new List<object?> { "HybridWebView", 7, false }, new List<object?> { "Image", 7, false }, new List<object?> { "ImageButton", 7, false }, new List<object?> { "InputView", 7, false }, new List<object?> { "Editor", 8, false }, new List<object?> { "Entry", 8, false }, new List<object?> { "SearchBar", 8, false }, new List<object?> { "ItemsView", 7, true }, new List<object?> { "CarouselView", 8, false }, new List<object?> { "StructuredItemsView", 8, false }, new List<object?> { "SelectableItemsView", 9, false }, new List<object?> { "GroupableItemsView", 10, false }, new List<object?> { "ReorderableItemsView", 11, false }, new List<object?> { "CollectionView", 12, false }, new List<object?> { "ItemsView<TVisual>", 7, true }, new List<object?> { "ListView", 8, false }, new List<object?> { "Label", 7, false }, new List<object?> { "Layout", 7, true }, new List<object?> { "AbsoluteLayout", 8, false }, new List<object?> { "FlexLayout", 8, false }, new List<object?> { "Grid", 8, false }, new List<object?> { "StackBase", 8, true }, new List<object?> { "HorizontalStackLayout", 9, false }, new List<object?> { "StackLayout", 9, false }, new List<object?> { "VerticalStackLayout", 9, false }, new List<object?> { "Picker", 7, false }, new List<object?> { "ProgressBar", 7, false }, new List<object?> { "Shape", 7, true }, new List<object?> { "Ellipse", 8, false }, new List<object?> { "Line", 8, false }, new List<object?> { "Path", 8, false }, new List<object?> { "Polygon", 8, false }, new List<object?> { "Polyline", 8, false }, new List<object?> { "Rectangle", 8, false }, new List<object?> { "RoundRectangle", 8, false }, new List<object?> { "Slider", 7, false }, new List<object?> { "Stepper", 7, false }, new List<object?> { "Switch", 7, false }, new List<object?> { "TableView", 7, false }, new List<object?> { "TimePicker", 7, false }, new List<object?> { "WebView", 7, false }, new List<object?> { "Window", 5, false }, new List<object?> { "SwipeItems", 3, false }, new List<object?> { "Geometry", 2, true }, new List<object?> { "EllipseGeometry", 3, false }, new List<object?> { "GeometryGroup", 3, false }, new List<object?> { "RoundRectangleGeometry", 4, false }, new List<object?> { "LineGeometry", 3, false }, new List<object?> { "PathGeometry", 3, false }, new List<object?> { "RectangleGeometry", 3, false }, new List<object?> { "ItemsLayout", 2, true }, new List<object?> { "GridItemsLayout", 3, false }, new List<object?> { "LinearItemsLayout", 3, false }, new List<object?> { "KeyboardAccelerator", 2, false }, new List<object?> { "PathFigure", 2, false }, new List<object?> { "PathSegment", 2, true }, new List<object?> { "ArcSegment", 3, false }, new List<object?> { "BezierSegment", 3, false }, new List<object?> { "LineSegment", 3, false }, new List<object?> { "PolyBezierSegment", 3, false }, new List<object?> { "PolyLineSegment", 3, false }, new List<object?> { "PolyQuadraticBezierSegment", 3, false }, new List<object?> { "QuadraticBezierSegment", 3, false }, new List<object?> { "RowDefinition", 2, false }, new List<object?> { "SearchHandler", 2, false }, new List<object?> { "StateTriggerBase", 2, true }, new List<object?> { "AdaptiveTrigger", 3, false }, new List<object?> { "CompareStateTrigger", 3, false }, new List<object?> { "DeviceStateTrigger", 3, false }, new List<object?> { "DisplayRotationStateTrigger", 3, false }, new List<object?> { "OrientationStateTrigger", 3, false }, new List<object?> { "StateTrigger", 3, false }, new List<object?> { "TableSectionBase", 2, true }, new List<object?> { "TableSectionBase<T>", 3, true }, new List<object?> { "TableRoot", 4, false }, new List<object?> { "TableSection", 4, false }, new List<object?> { "TemplatedItemsList<TView, TItem>", 2, false }, new List<object?> { "Transform", 2, false }, new List<object?> { "CompositeTransform", 3, false }, new List<object?> { "MatrixTransform", 3, false }, new List<object?> { "RotateTransform", 3, false }, new List<object?> { "ScaleTransform", 3, false }, new List<object?> { "SkewTransform", 3, false }, new List<object?> { "TransformGroup", 3, false }, new List<object?> { "TranslateTransform", 3, false }, new List<object?> { "TriggerBase", 2, true }, new List<object?> { "DataTrigger", 3, false }, new List<object?> { "EventTrigger", 3, false }, new List<object?> { "MultiTrigger", 3, false }, new List<object?> { "Trigger", 3, false }, new List<object?> { "WebViewSource", 2, true }, new List<object?> { "HtmlWebViewSource", 3, false }, new List<object?> { "UrlWebViewSource", 3, false }, new List<object?> { "BindableObjectExtensions", 1, true }, new List<object?> { "BindableProperty", 1, false }, new List<object?> { "BindablePropertyKey", 1, false }, new List<object?> { "BindingBase", 1, true }, new List<object?> { "AppThemeBinding", 2, false }, new List<object?> { "Binding", 2, false }, new List<object?> { "MultiBinding", 2, false }, new List<object?> { "TemplateBinding", 2, false }, new List<object?> { "TypedBindingBase", 2, true }, new List<object?> { "TypedBinding<TSource, TProperty>", 3, false }, new List<object?> { "BindingDiagnostics", 1, false }, new List<object?> { "BoundsConstraint", 1, false }, new List<object?> { "BrushExtensions", 1, true }, new List<object?> { "ButtonExtensions", 1, true }, new List<object?> { "ButtonStyle", 1, true }, new List<object?> { "CellExtensions", 1, true }, new List<object?> { "ChildGestureRecognizer", 1, false }, new List<object?> { "System.Collections.ObjectModel.Collection<T>", 1, false }, new List<object?> { "System.Collections.ObjectModel.ObservableCollection<T>", 2, false }, new List<object?> { "DoubleCollection", 3, false }, new List<object?> { "GeometryCollection", 3, false }, new List<object?> { "GradientStopCollection", 3, false }, new List<object?> { "PathFigureCollection", 3, false }, new List<object?> { "PathSegmentCollection", 3, false }, new List<object?> { "PointCollection", 3, false }, new List<object?> { "TransformCollection", 3, false }, new List<object?> { "Command", 1, false }, new List<object?> { "Command<T>", 2, false }, new List<object?> { "CompressedLayout", 1, true }, new List<object?> { "Condition", 1, true }, new List<object?> { "BindingCondition", 2, false }, new List<object?> { "PropertyCondition", 2, false }, new List<object?> { "Configuration<TPlatform, TElement>", 1, false }, new List<object?> { "Constraint", 1, false }, new List<object?> { "ConstraintExpression", 1, false }, new List<object?> { "ContentPageEx", 1, true }, new List<object?> { "ControlsColorExtensions", 1, true }, new List<object?> { "DataPackage", 1, false }, new List<object?> { "DataPackagePropertySet", 1, false }, new List<object?> { "DataPackagePropertySetView", 1, false }, new List<object?> { "DataPackageView", 1, false }, new List<object?> { "DataTemplateExtensions", 1, true }, new List<object?> { "DefinitionCollection<T>", 1, false }, new List<object?> { "ColumnDefinitionCollection", 2, false }, new List<object?> { "RowDefinitionCollection", 2, false }, new List<object?> { "System.Delegate", 1, true }, new List<object?> { "System.MulticastDelegate", 2, true }, new List<object?> { "CollectionSynchronizationCallback", 3, false }, new List<object?> { "EvaluateJavaScriptDelegate", 3, false }, new List<object?> { "PropertyChangingEventHandler", 3, false }, new List<object?> { "DependencyResolver", 1, true }, new List<object?> { "DependencyService", 1, true }, new List<object?> { "DesignMode", 1, true }, new List<object?> { "Device", 1, true }, new List<object?> { "DropEventArgs", 1, false }, new List<object?> { "DynamicResource", 1, false }, new List<object?> { "Effect", 1, true }, new List<object?> { "NullEffect", 2, false }, new List<object?> { "PlatformEffect<TContainer, TControl>", 2, true }, new List<object?> { "PlatformEffect", 3, true }, new List<object?> { "RoutingEffect", 2, false }, new List<object?> { "EffectiveVisualExtensions", 1, true }, new List<object?> { "EffectUtilities", 1, true }, new List<object?> { "Microsoft.Maui.Handlers.ElementHandler<T1, T2>", 1, false }, new List<object?> { "CellRenderer", 2, false }, new List<object?> { "EntryCellRenderer", 3, false }, new List<object?> { "SwitchCellRenderer", 3, false }, new List<object?> { "TextCellRenderer", 3, false }, new List<object?> { "ImageCellRenderer", 4, false }, new List<object?> { "ViewCellRenderer", 3, false }, new List<object?> { "ShellContentHandler", 2, false }, new List<object?> { "ShellItemHandler", 2, false }, new List<object?> { "ShellSectionHandler", 2, false }, new List<object?> { "ElementTemplate", 1, false }, new List<object?> { "ControlTemplate", 2, false }, new List<object?> { "DataTemplate", 2, false }, new List<object?> { "DataTemplateSelector", 3, true }, new List<object?> { "EmbeddingExtensions", 1, true }, new List<object?> { "System.EventArgs", 1, false }, new List<object?> { "AppThemeChangedEventArgs", 2, false }, new List<object?> { "BackButtonPressedEventArgs", 2, false }, new List<object?> { "BackgroundingEventArgs", 2, false }, new List<object?> { "BaseSwipeEventArgs", 2, true }, new List<object?> { "SwipeChangingEventArgs", 3, false }, new List<object?> { "SwipeEndedEventArgs", 3, false }, new List<object?> { "SwipeStartedEventArgs", 3, false }, new List<object?> { "BindingBaseErrorEventArgs", 2, false }, new List<object?> { "BindingErrorEventArgs", 3, false }, new List<object?> { "CheckedChangedEventArgs", 2, false }, new List<object?> { "CloseRequestedEventArgs", 2, false }, new List<object?> { "CurrentItemChangedEventArgs", 2, false }, new List<object?> { "DateChangedEventArgs", 2, false }, new List<object?> { "DatePickerClosedEventArgs", 2, false }, new List<object?> { "DatePickerOpenedEventArgs", 2, false }, new List<object?> { "DisplayDensityChangedEventArgs", 2, false }, new List<object?> { "DragEventArgs", 2, false }, new List<object?> { "DragStartingEventArgs", 2, false }, new List<object?> { "DropCompletedEventArgs", 2, false }, new List<object?> { "ElementChangedEventArgs<TElement>", 2, false }, new List<object?> { "VisualElementChangedEventArgs", 3, false }, new List<object?> { "ElementEventArgs", 2, false }, new List<object?> { "EvalRequested", 2, false }, new List<object?> { "EventArg<T>", 2, false }, new List<object?> { "FocusEventArgs", 2, false }, new List<object?> { "FoldEventArgs", 2, false }, new List<object?> { "HotReloadAppliedEventArgs", 2, false }, new List<object?> { "HotReloadErrorEventArgs", 2, false }, new List<object?> { "HotReloadRequestedEventArgs", 2, false }, new List<object?> { "HotReloadSkippedEventArgs", 2, false }, new List<object?> { "HybridWebViewRawMessageReceivedEventArgs", 2, false }, new List<object?> { "ItemsViewScrolledEventArgs", 2, false }, new List<object?> { "ItemTappedEventArgs", 2, false }, new List<object?> { "ItemVisibilityEventArgs", 2, false }, new List<object?> { "LayoutAttributesChangedEventArgs", 2, false }, new List<object?> { "LayoutAttributesChangedEventArgs2", 2, false }, new List<object?> { "ListProxyChangedEventArgs", 2, false }, new List<object?> { "LongPressedEventArgs", 2, false }, new List<object?> { "LongPressingEventArgs", 2, false }, new List<object?> { "ModalEventArgs", 2, true }, new List<object?> { "ModalPoppedEventArgs", 3, false }, new List<object?> { "ModalPoppingEventArgs", 3, false }, new List<object?> { "ModalPushedEventArgs", 3, false }, new List<object?> { "ModalPushingEventArgs", 3, false }, new List<object?> { "NavigatedFromEventArgs", 2, false }, new List<object?> { "NavigatedToEventArgs", 2, false }, new List<object?> { "NavigatingFromEventArgs", 2, false }, new List<object?> { "NavigationEventArgs", 2, false }, new List<object?> { "NavigationRequestedEventArgs", 3, false }, new List<object?> { "PoppedToRootEventArgs", 3, false }, new List<object?> { "OpenRequestedEventArgs", 2, false }, new List<object?> { "PanUpdatedEventArgs", 2, false }, new List<object?> { "PickerClosedEventArgs", 2, false }, new List<object?> { "PickerOpenedEventArgs", 2, false }, new List<object?> { "PinchGestureUpdatedEventArgs", 2, false }, new List<object?> { "PointerEventArgs", 2, false }, new List<object?> { "PositionChangedEventArgs", 2, false }, new List<object?> { "PropertyChangingEventArgs", 2, false }, new List<object?> { "ResourcesChangedEventArgs", 2, false }, new List<object?> { "ScrolledEventArgs", 2, false }, new List<object?> { "ScrollToRequestedEventArgs", 2, false }, new List<object?> { "ScrollToRequestEventArgs", 2, false }, new List<object?> { "SelectedItemChangedEventArgs", 2, false }, new List<object?> { "SelectedPositionChangedEventArgs", 2, false }, new List<object?> { "SelectionChangedEventArgs", 2, false }, new List<object?> { "ShellNavigatedEventArgs", 2, false }, new List<object?> { "ShellNavigatingEventArgs", 2, false }, new List<object?> { "SwipedEventArgs", 2, false }, new List<object?> { "TappedEventArgs", 2, false }, new List<object?> { "TextChangedEventArgs", 2, false }, new List<object?> { "TimeChangedEventArgs", 2, false }, new List<object?> { "TimePickerClosedEventArgs", 2, false }, new List<object?> { "TimePickerOpenedEventArgs", 2, false }, new List<object?> { "ToggledEventArgs", 2, false }, new List<object?> { "TouchEventArgs", 2, false }, new List<object?> { "ValueChangedEventArgs", 2, false }, new List<object?> { "WebNavigationEventArgs", 2, false }, new List<object?> { "WebNavigatedEventArgs", 3, false }, new List<object?> { "WebNavigatingEventArgs", 3, false }, new List<object?> { "WebViewInitializedEventArgs", 2, false }, new List<object?> { "WebViewInitializingEventArgs", 2, false }, new List<object?> { "WebViewProcessTerminatedEventArgs", 2, false }, new List<object?> { "WebViewWebResourceRequestedEventArgs", 2, false }, new List<object?> { "System.Exception", 1, false }, new List<object?> { "GIFDecoderFormatException", 2, false }, new List<object?> { "InvalidNavigationException", 2, false }, new List<object?> { "UnsolvableConstraintsException", 2, false }, new List<object?> { "XamlParseException", 2, false }, new List<object?> { "ExpressionSearch", 1, true }, new List<object?> { "Extensions", 1, true }, new List<object?> { "FocusDirection", 1, true }, new List<object?> { "FontExtensions", 1, true }, new List<object?> { "FontWeight", 1, true }, new List<object?> { "FormattedStringExtensions", 1, true }, new List<object?> { "GeometryHelper", 1, true }, new List<object?> { "GIFBitmap", 1, false }, new List<object?> { "GIFBitmapDecoder", 1, false }, new List<object?> { "GIFColorTable", 1, false }, new List<object?> { "GIFDecoderStreamReader", 1, false }, new List<object?> { "GIFHeader", 1, false }, new List<object?> { "GIFImageParser", 1, true }, new List<object?> { "GridExtensions", 1, true }, new List<object?> { "GTK", 1, false }, new List<object?> { "HandlerChangingEventArgs", 1, false }, new List<object?> { "HandlerProperties", 1, true }, new List<object?> { "HotReloadDiagnostics", 1, true }, new List<object?> { "IElementExtensions", 1, true }, new List<object?> { "IndexPathHelpers", 1, true }, new List<object?> { "iOS", 1, false }, new List<object?> { "KnownColor", 1, true }, new List<object?> { "LabelExtensions", 1, true }, new List<object?> { "Microsoft.Maui.Controls.Compatibility.Layout", 1, false }, new List<object?> { "ContentPresenter", 2, false }, new List<object?> { "Layout<T>", 2, true }, new List<object?> { "RelativeLayout", 3, false }, new List<object?> { "ScrollView", 2, false }, new List<object?> { "TemplatedView", 2, false }, new List<object?> { "ContentView", 3, false }, new List<object?> { "Frame", 4, false }, new List<object?> { "RefreshView", 4, false }, new List<object?> { "SwipeItemView", 4, false }, new List<object?> { "SwipeView", 4, false }, new List<object?> { "IndicatorView", 3, false }, new List<object?> { "RadioButton", 3, false }, new List<object?> { "TitleBar", 3, false }, new List<object?> { "LayoutDirectionExtensions", 1, true }, new List<object?> { "System.Collections.Generic.List<T>", 1, false }, new List<object?> { "MarshalingObservableCollection", 2, false }, new List<object?> { "macOS", 1, false }, new List<object?> { "MatrixExtensions", 1, true }, new List<object?> { "MenuItemCollection", 1, false }, new List<object?> { "NameScope", 1, false }, new List<object?> { "NameScopeExtensions", 1, true }, new List<object?> { "NavigationPageExtensions", 1, true }, new List<object?> { "NavigationProxy", 1, false }, new List<object?> { "System.Collections.Specialized.NotifyCollectionChangedEventArgs", 1, false }, new List<object?> { "NotifyCollectionChangedEventArgsEx", 2, false }, new List<object?> { "NotifyCollectionChangedEventArgsExtensions", 1, true }, new List<object?> { "On", 1, false }, new List<object?> { "OnIdiom<T>", 1, false }, new List<object?> { "OnPlatform<T>", 1, false }, new List<object?> { "PageExtensions", 1, true }, new List<object?> { "ParentChangingEventArgs", 1, false }, new List<object?> { "Performance", 1, false }, new List<object?> { "PlatformConfigurationExtensions", 1, true }, new List<object?> { "PlatformConfigurationRegistry<TElement>", 1, false }, new List<object?> { "PlatformDragEventArgs", 1, false }, new List<object?> { "PlatformDragStartingEventArgs", 1, false }, new List<object?> { "PlatformDropCompletedEventArgs", 1, false }, new List<object?> { "PlatformDropEventArgs", 1, false }, new List<object?> { "PlatformPointerEventArgs", 1, false }, new List<object?> { "PlatformWebViewInitializedEventArgs", 1, false }, new List<object?> { "PlatformWebViewInitializingEventArgs", 1, false }, new List<object?> { "PlatformWebViewProcessTerminatedEventArgs", 1, false }, new List<object?> { "PlatformWebViewWebResourceRequestedEventArgs", 1, false }, new List<object?> { "ProfileDatum", 1, false }, new List<object?> { "ProgressBarStyle", 1, true }, new List<object?> { "PromptArguments", 1, false }, new List<object?> { "PropertyPropagationExtensions", 1, true }, new List<object?> { "RadioButtonGroup", 1, true }, new List<object?> { "Registrar", 1, true }, new List<object?> { "Registrar<TRegistrable>", 1, false }, new List<object?> { "RelativeBindingSource", 1, false }, new List<object?> { "ResourceDictionary", 1, false }, new List<object?> { "ResourceLoader", 1, true }, new List<object?> { "RouteFactory", 1, true }, new List<object?> { "Routing", 1, true }, new List<object?> { "SafeShellTabBarAppearanceTracker", 1, false }, new List<object?> { "ShellTabBarAppearanceTracker", 2, false }, new List<object?> { "ScrollToPositionExtensions", 1, true }, new List<object?> { "ScrollViewExtensions", 1, true }, new List<object?> { "SearchBarExtensions", 1, true }, new List<object?> { "SearchHandlerAppearanceTracker", 1, false }, new List<object?> { "SemanticExtensions", 1, true }, new List<object?> { "SemanticProperties", 1, false }, new List<object?> { "Setter", 1, false }, new List<object?> { "SettersExtensions", 1, true }, new List<object?> { "ShapesExtensions", 1, true }, new List<object?> { "Microsoft.Maui.Handlers.ShapeViewHandler", 1, false }, new List<object?> { "BoxViewHandler", 2, false }, new List<object?> { "LineHandler", 2, false }, new List<object?> { "PathHandler", 2, false }, new List<object?> { "PolygonHandler", 2, false }, new List<object?> { "PolylineHandler", 2, false }, new List<object?> { "RectangleHandler", 2, false }, new List<object?> { "RoundRectangleHandler", 2, false }, new List<object?> { "ShellAppearance", 1, false }, new List<object?> { "ShellItemTransition", 1, false }, new List<object?> { "ShellNavBarAppearanceTracker", 1, false }, new List<object?> { "SafeShellNavBarAppearanceTracker", 2, false }, new List<object?> { "ShellNavigatingDeferral", 1, false }, new List<object?> { "ShellNavigationQueryParameters", 1, false }, new List<object?> { "ShellNavigationState", 1, false }, new List<object?> { "ShellPageRendererTracker", 1, false }, new List<object?> { "ShellTemplatedViewManager", 1, true }, new List<object?> { "SlideFlyoutTransition", 1, false }, new List<object?> { "StackLayoutManager", 1, false }, new List<object?> { "Style", 1, false }, new List<object?> { "StyleSheet", 1, false }, new List<object?> { "SwitchStyle", 1, true }, new List<object?> { "TabbedPageStyle", 1, true }, new List<object?> { "TableModel", 1, true }, new List<object?> { "TemplateExtensions", 1, true }, new List<object?> { "TextExtensions", 1, true }, new List<object?> { "TextTransformUtilites", 1, true }, new List<object?> { "TextTransformUtilities", 1, true }, new List<object?> { "Tizen", 1, false }, new List<object?> { "Toolbar", 1, false }, new List<object?> { "ToolbarItemExtensions", 1, true }, new List<object?> { "ToolTipProperties", 1, false }, new List<object?> { "TriggerAction", 1, true }, new List<object?> { "TriggerAction<T>", 2, true }, new List<object?> { "System.ComponentModel.TypeConverter", 1, false }, new List<object?> { "BindablePropertyConverter", 2, false }, new List<object?> { "BoundsTypeConverter", 2, false }, new List<object?> { "BrushTypeConverter", 2, false }, new List<object?> { "CarouselLayoutTypeConverter", 2, false }, new List<object?> { "ColumnDefinitionCollectionTypeConverter", 2, false }, new List<object?> { "ConstraintTypeConverter", 2, false }, new List<object?> { "DoubleCollectionConverter", 2, false }, new List<object?> { "FileImageSourceConverter", 2, false }, new List<object?> { "FlowDirectionConverter", 2, false }, new List<object?> { "FontAttributesConverter", 2, false }, new List<object?> { "FontSizeConverter", 2, false }, new List<object?> { "GridLengthTypeConverter", 2, false }, new List<object?> { "ImageSourceConverter", 2, false }, new List<object?> { "ItemsLayoutTypeConverter", 2, false }, new List<object?> { "LayoutOptionsConverter", 2, false }, new List<object?> { "ListStringTypeConverter", 2, false }, new List<object?> { "MatrixTypeConverter", 2, false }, new List<object?> { "PathFigureCollectionConverter", 2, false }, new List<object?> { "PathGeometryConverter", 2, false }, new List<object?> { "PointCollectionConverter", 2, false }, new List<object?> { "ReferenceTypeConverter", 2, false }, new List<object?> { "RowDefinitionCollectionTypeConverter", 2, false }, new List<object?> { "ShadowTypeConverter", 2, false }, new List<object?> { "StrokeShapeTypeConverter", 2, false }, new List<object?> { "TextAlignmentConverter", 2, false }, new List<object?> { "TextDecorationConverter", 2, false }, new List<object?> { "TransformTypeConverter", 2, false }, new List<object?> { "TypeTypeConverter", 2, false }, new List<object?> { "UriTypeConverter", 2, false }, new List<object?> { "VisualTypeConverter", 2, false }, new List<object?> { "WebViewSourceTypeConverter", 2, false }, new List<object?> { "UIKit.UICollectionView", 1, false }, new List<object?> { "MauiCollectionView", 2, false }, new List<object?> { "UIKit.UICollectionViewCell", 1, false }, new List<object?> { "ItemsViewCell", 2, true }, new List<object?> { "DefaultCell", 3, true }, new List<object?> { "TemplatedCell", 3, true }, new List<object?> { "CarouselTemplatedCell", 4, false }, new List<object?> { "ItemsViewCell2", 2, true }, new List<object?> { "DefaultCell2", 3, false }, new List<object?> { "TemplatedCell2", 3, false }, new List<object?> { "UIKit.UICollectionViewController", 1, false }, new List<object?> { "ItemsViewController2<TItemsView>", 2, true }, new List<object?> { "CarouselViewController2", 3, false }, new List<object?> { "StructuredItemsViewController2<TItemsView>", 3, false }, new List<object?> { "SelectableItemsViewController2<TItemsView>", 4, false }, new List<object?> { "GroupableItemsViewController2<TItemsView>", 5, false }, new List<object?> { "ReorderableItemsViewController2<TItemsView>", 6, false }, new List<object?> { "ItemsViewController<TItemsView>", 2, true }, new List<object?> { "CarouselViewController", 3, false }, new List<object?> { "StructuredItemsViewController<TItemsView>", 3, false }, new List<object?> { "SelectableItemsViewController<TItemsView>", 4, false }, new List<object?> { "GroupableItemsViewController<TItemsView>", 5, false }, new List<object?> { "ReorderableItemsViewController<TItemsView>", 6, false }, new List<object?> { "ShellSectionRootHeader", 2, false }, new List<object?> { "UIKit.UICollectionViewDelegateFlowLayout", 1, false }, new List<object?> { "ItemsViewDelegator2<TItemsView, TViewController>", 2, false }, new List<object?> { "CarouselViewDelegator2", 3, false }, new List<object?> { "SelectableItemsViewDelegator2<TItemsView, TViewController>", 3, false }, new List<object?> { "GroupableItemsViewDelegator2<TItemsView, TViewController>", 4, false }, new List<object?> { "ReorderableItemsViewDelegator2<TItemsView, TViewController>", 5, false }, new List<object?> { "ItemsViewDelegator<TItemsView, TViewController>", 2, false }, new List<object?> { "CarouselViewDelegator", 3, false }, new List<object?> { "SelectableItemsViewDelegator<TItemsView, TViewController>", 3, false }, new List<object?> { "GroupableItemsViewDelegator<TItemsView, TViewController>", 4, false }, new List<object?> { "ReorderableItemsViewDelegator<TItemsView, TViewController>", 5, false }, new List<object?> { "UIKit.UICollectionViewFlowLayout", 1, false }, new List<object?> { "ItemsViewLayout", 2, true }, new List<object?> { "CarouselViewLayout", 3, false }, new List<object?> { "GridViewLayout", 3, false }, new List<object?> { "ListViewLayout", 3, false }, new List<object?> { "UIKit.UINavigationController", 1, false }, new List<object?> { "NavigationRenderer", 2, false }, new List<object?> { "ShellSectionRenderer", 2, false }, new List<object?> { "UIKit.UIRefreshControl", 1, false }, new List<object?> { "FormsRefreshControl", 2, false }, new List<object?> { "UIKit.UITabBarController", 1, false }, new List<object?> { "ShellItemRenderer", 2, false }, new List<object?> { "TabbedRenderer", 2, false }, new List<object?> { "UIKit.UITableViewCell", 1, false }, new List<object?> { "CellTableViewCell", 2, false }, new List<object?> { "UIContainerCell", 2, false }, new List<object?> { "UIKit.UITableViewController", 1, false }, new List<object?> { "ShellSearchResultsRenderer", 2, false }, new List<object?> { "ShellTableViewController", 2, false }, new List<object?> { "UIKit.UITableViewSource", 1, false }, new List<object?> { "ShellTableViewSource", 2, false }, new List<object?> { "TableViewModelRenderer", 2, false }, new List<object?> { "UnEvenTableViewModelRenderer", 3, false }, new List<object?> { "UIKit.UIView", 1, false }, new List<object?> { "UIContainerView", 2, false }, new List<object?> { "VisualElementRenderer<TElement>", 2, true }, new List<object?> { "FrameRenderer", 3, false }, new List<object?> { "ViewRenderer<TElement, TPlatformView>", 3, true }, new List<object?> { "ListViewRenderer", 4, false }, new List<object?> { "TableViewRenderer", 4, false }, new List<object?> { "ViewRenderer", 4, true }, new List<object?> { "UIKit.UIViewController", 1, false }, new List<object?> { "PhoneFlyoutPageRenderer", 2, false }, new List<object?> { "ShellFlyoutContentRenderer", 2, false }, new List<object?> { "ShellFlyoutRenderer", 2, false }, new List<object?> { "ShellRenderer", 2, false }, new List<object?> { "ShellSectionRootRenderer", 2, false }, new List<object?> { "UIViewExtensions", 1, true }, new List<object?> { "System.ValueType", 1, true }, new List<object?> { "System.Enum", 2, true }, new List<object?> { "AccessKeyPlacement", 3, false }, new List<object?> { "BindingMode", 3, false }, new List<object?> { "BlurEffectStyle", 3, false }, new List<object?> { "ButtonsMask", 3, false }, new List<object?> { "CollapseStyle", 3, false }, new List<object?> { "ConstraintType", 3, false }, new List<object?> { "DataPackageOperation", 3, false }, new List<object?> { "DependencyFetchTarget", 3, false }, new List<object?> { "EditorAutoSizeOption", 3, false }, new List<object?> { "EffectiveFlowDirection", 3, false }, new List<object?> { "FillRule", 3, false }, new List<object?> { "FlyoutDisplayOptions", 3, false }, new List<object?> { "FlyoutHeaderBehavior", 3, false }, new List<object?> { "FlyoutLayoutBehavior", 3, false }, new List<object?> { "FontAttributes", 3, false }, new List<object?> { "GestureState", 3, false }, new List<object?> { "GroupHeaderStyle", 3, false }, new List<object?> { "ImeFlags", 3, false }, new List<object?> { "IndicatorShape", 3, false }, new List<object?> { "InitializationFlags", 3, false }, new List<object?> { "InvalidationTrigger", 3, false }, new List<object?> { "ItemSizingStrategy", 3, false }, new List<object?> { "ItemsLayoutOrientation", 3, false }, new List<object?> { "ItemsUpdatingScrollMode", 3, false }, new List<object?> { "LargeTitleDisplayMode", 3, false }, new List<object?> { "LayoutAlignment", 3, false }, new List<object?> { "LayoutConstraint", 3, false }, new List<object?> { "ListViewCachingStrategy", 3, false }, new List<object?> { "ListViewSelectionMode", 3, false }, new List<object?> { "MeasureFlags", 3, false }, new List<object?> { "MixedContentHandling", 3, false }, new List<object?> { "NamedSize", 3, false }, new List<object?> { "NavigationRequestType", 3, false }, new List<object?> { "NavigationTransitionStyle", 3, false }, new List<object?> { "NavigationType", 3, false }, new List<object?> { "PenLineCap", 3, false }, new List<object?> { "PenLineJoin", 3, false }, new List<object?> { "PresentationMode", 3, false }, new List<object?> { "RelativeBindingSourceMode", 3, false }, new List<object?> { "ScrollMode", 3, false }, new List<object?> { "ScrollToMode", 3, false }, new List<object?> { "ScrollToPosition", 3, false }, new List<object?> { "SearchBoxVisibility", 3, false }, new List<object?> { "SelectionMode", 3, false }, new List<object?> { "SeparatorStyle", 3, false }, new List<object?> { "SeparatorVisibility", 3, false }, new List<object?> { "SetValueFlags", 3, false }, new List<object?> { "ShellNavigationSource", 3, false }, new List<object?> { "SnapPointsAlignment", 3, false }, new List<object?> { "SnapPointsType", 3, false }, new List<object?> { "StackOrientation", 3, false }, new List<object?> { "StatusBarHiddenMode", 3, false }, new List<object?> { "StatusBarTextColorMode", 3, false }, new List<object?> { "Stretch", 3, false }, new List<object?> { "SweepDirection", 3, false }, new List<object?> { "TableIntent", 3, false }, new List<object?> { "TabPosition", 3, false }, new List<object?> { "TabsStyle", 3, false }, new List<object?> { "TargetIdiom", 3, false }, new List<object?> { "ToolbarItemOrder", 3, false }, new List<object?> { "ToolbarPlacement", 3, false }, new List<object?> { "TranslucencyMode", 3, false }, new List<object?> { "UIModalPresentationStyle", 3, false }, new List<object?> { "UISearchBarStyle", 3, false }, new List<object?> { "UIStatusBarAnimation", 3, false }, new List<object?> { "UpdateMode", 3, false }, new List<object?> { "ViewState", 3, false }, new List<object?> { "WebViewExecutionMode", 3, false }, new List<object?> { "WindowSoftInputModeAdjust", 3, false }, new List<object?> { "LayoutOptions", 2, false }, new List<object?> { "Matrix", 2, false }, new List<object?> { "Profile", 2, false }, new List<object?> { "Region", 2, false }, new List<object?> { "ViewExtensions", 1, true }, new List<object?> { "Microsoft.Maui.Handlers.ViewHandler<T1, T2>", 1, false }, new List<object?> { "ItemsViewHandler2<TItemsView>", 2, true }, new List<object?> { "CarouselViewHandler2", 3, false }, new List<object?> { "CollectionViewHandler2", 3, false }, new List<object?> { "ItemsViewHandler<TItemsView>", 2, true }, new List<object?> { "CarouselViewHandler", 3, false }, new List<object?> { "StructuredItemsViewHandler<TItemsView>", 3, false }, new List<object?> { "SelectableItemsViewHandler<TItemsView>", 4, false }, new List<object?> { "GroupableItemsViewHandler<TItemsView>", 5, false }, new List<object?> { "ReorderableItemsViewHandler<TItemsView>", 6, false }, new List<object?> { "CollectionViewHandler", 7, false }, new List<object?> { "ShellHandler", 2, false }, new List<object?> { "VisibilityExtensions", 1, true }, new List<object?> { "VisualMarker", 1, true }, new List<object?> { "VisualState", 1, false }, new List<object?> { "VisualStateGroup", 1, false }, new List<object?> { "VisualStateGroupList", 1, false }, new List<object?> { "VisualStateManager", 1, true }, new List<object?> { "Windows", 1, false }, new List<object?> { "XmlLineInfo", 1, false } };
    }
}

