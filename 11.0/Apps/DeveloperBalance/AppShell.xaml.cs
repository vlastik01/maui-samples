using CommunityToolkit.Maui.Alerts;
using CommunityToolkit.Maui.Core;
using Syncfusion.Maui.Toolkit.SegmentedControl;
using Font = Microsoft.Maui.Font;
namespace DeveloperBalance;

public partial class AppShell : Shell
{
	public AppShell()
	{
		InitializeComponent();
#if ANDROID || WINDOWS
		SemanticProperties.SetDescription(ThemeSegmentedControl, "Theme selection");
#endif
	}

	private void ThemeSegmentedControl_Loaded(object? sender, EventArgs e)
	{
		if (ThemeSegmentedControl.ItemsSource != null)
			return;

		var resources = Application.Current!.Resources;
		var light = new SfSegmentItem { ImageSource = (ImageSource)resources["IconLight"] };
		var dark = new SfSegmentItem { ImageSource = (ImageSource)resources["IconDark"] };
		SemanticProperties.SetDescription(light, "Light mode");
		SemanticProperties.SetDescription(dark, "Dark mode");
		ThemeSegmentedControl.ItemsSource = new[] { light, dark };
		ThemeSegmentedControl.SelectedIndex = Application.Current.RequestedTheme == AppTheme.Light ? 0 : 1;
	}
	public static async Task DisplaySnackbarAsync(string message)
	{
		CancellationTokenSource cancellationTokenSource = new CancellationTokenSource();

		var snackbarOptions = new SnackbarOptions
		{
			BackgroundColor = Color.FromArgb("#FF3300"),
			TextColor = Colors.White,
			ActionButtonTextColor = Colors.Yellow,
			CornerRadius = new CornerRadius(0),
			Font = Font.SystemFontOfSize(18),
			ActionButtonFont = Font.SystemFontOfSize(14)
		};

		var snackbar = Snackbar.Make(message, visualOptions: snackbarOptions);

		await snackbar.Show(cancellationTokenSource.Token);
	}

	public static async Task DisplayToastAsync(string message)
	{
		// Toast is currently not working in MCT on Windows
		if (OperatingSystem.IsWindows())
			return;

		var toast = Toast.Make(message, textSize: 18);

		var cts = new CancellationTokenSource(TimeSpan.FromSeconds(5));
		await toast.Show(cts.Token);
	}

	private void SfSegmentedControl_SelectionChanged(object sender, Syncfusion.Maui.Toolkit.SegmentedControl.SelectionChangedEventArgs e)
    {
		Application.Current!.UserAppTheme = e.NewIndex == 0 ? AppTheme.Light : AppTheme.Dark;
    }
}
