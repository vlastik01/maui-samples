namespace Weather;

public partial class MainPage : ContentPage
{
    RestService _restService;

    public MainPage()
    {
        InitializeComponent();
        _restService = new RestService();
    }

    async void OnGetWeatherButtonClicked(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(Constants.OpenWeatherMapAPIKey) || Constants.OpenWeatherMapAPIKey == "YOUR_API_KEY")
        {
            await DisplayAlertAsync("API Key Missing", "Please set your OpenWeatherMap API key in Constants.OpenWeatherMapAPIKey.", "OK");
            return;
        }
        if (!string.IsNullOrWhiteSpace(_cityEntry.Text))
        {
            string requestUri = GenerateRequestUri(Constants.OpenWeatherMapEndpoint);
            var (weatherData, error) = await _restService.GetWeatherData(requestUri);
            if (weatherData is null)
            {
                emptyLabel.Text = error ?? "Could not load weather for that city.";
                BindingContext = null;
                return;
            }

            emptyLabel.Text = "Search for a city to see its current weather.";
            BindingContext = weatherData;
        }
    }

    // Show the weather when there's data, and a hint until then.
    protected override void OnBindingContextChanged()
    {
        base.OnBindingContextChanged();
        emptyState.IsVisible = BindingContext is null;
        weatherView.IsVisible = BindingContext is not null;
    }

    string GenerateRequestUri(string endpoint)
    {
        string requestUri = endpoint;
        requestUri += $"?q={Uri.EscapeDataString(_cityEntry.Text)}";
        requestUri += "&units=imperial"; // or units=metric
        requestUri += $"&appid={Constants.OpenWeatherMapAPIKey}"; // changed to lowercase 'appid'
        return requestUri;
    }
}
