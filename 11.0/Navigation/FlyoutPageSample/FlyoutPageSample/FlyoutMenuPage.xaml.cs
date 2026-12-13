namespace FlyoutPageSample;

public partial class FlyoutMenuPage : ContentPage
{
	public FlyoutMenuPage()
	{
		InitializeComponent();
	}

	void OnMenuItemTapped(object sender, EventArgs e)
	{
		if (sender is not BindableObject view || view.BindingContext is not FlyoutPageItem item)
			return;
		if (Parent is not FlyoutPage flyout || item.TargetType is null)
			return;

		collectionView.SelectedItem = item;
		flyout.Detail = new NavigationPage((Page)Activator.CreateInstance(item.TargetType)!);
		if (!((IFlyoutPageController)flyout).ShouldShowSplitMode)
			flyout.IsPresented = false;
	}
}