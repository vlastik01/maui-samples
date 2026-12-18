// Compiled by TalkDSL tests/St2Native.Core.Tests when this checkout is on disk.
using St2Native.Core.Migration.Maui;
using Xunit;

namespace St2Native.Core.Tests;

/// <summary>
/// Fresh migrate of the real MAUI WorkingWithTriggers project (not a minimal fixture) must
/// emit the Live-parity trigger mappings without hand-tuning Shared.
/// </summary>
[Collection("MauiCatalogEnv")]
public class TriggersDemosRemigrateTests
{
    [OptionalSiblingAppFact("TriggersDemos")]
    public void Remigrate_WorkingWithTriggers_emits_property_trigger_and_fade_actions()
    {
        var talkDsl = SiblingAppCheckout.App("TriggersDemos");
        var maui = Path.Combine(Path.GetDirectoryName(talkDsl)!, "WorkingWithTriggers");
        Assert.True(Directory.Exists(maui), maui);
        var outDir = Path.Combine(Path.GetTempPath(), "triggers-remigrate-" + Guid.NewGuid().ToString("N"));
        try
        {
            MauiMigrator.Migrate(maui, outDir);
            var shared = string.Join("\n",
                Directory.EnumerateFiles(Path.Combine(outDir, "Shared"), "*.st").Select(File.ReadAllText));

            // Trigger Property=IsFocused setters → host focus* props.
            Assert.Contains("focusBackgroundColor: '#F59E0B'", shared, StringComparison.Ordinal);
            Assert.Contains("focusForegroundColor:", shared, StringComparison.Ordinal);
            Assert.Contains("focusPlaceholderColor:", shared, StringComparison.Ordinal);

            // EnterActions/ExitActions FadeTriggerAction → colorTo read from FadeTriggerAction.cs.
            Assert.Contains(
                "animateOnFocus: #{ #kind -> #colorTo. #background -> '#FF00FF'. #ms -> 1000. #easing -> #Linear",
                shared, StringComparison.Ordinal);
            Assert.Contains(
                "animateOnBlur: #{ #kind -> #colorTo. #background -> '#FFFFFF'",
                shared, StringComparison.Ordinal);

            // Host owns both triggers — no focus round-trip through the model.
            Assert.DoesNotContain("#focusedKey", shared, StringComparison.Ordinal);
            Assert.DoesNotContain("#blurFocus", shared, StringComparison.Ordinal);
        }
        finally
        {
            try { Directory.Delete(outDir, recursive: true); } catch { }
        }
    }
}
