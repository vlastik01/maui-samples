using Newtonsoft.Json;
using System.Diagnostics;

namespace Weather;

public class RestService
{
    HttpClient _client;

    public RestService()
    {
        _client = new HttpClient();
    }

    public async Task<(WeatherData? Data, string? Error)> GetWeatherData(string query)
    {
        try
        {
            var response = await _client.GetAsync(query);
            var content = await response.Content.ReadAsStringAsync();
            if (response.IsSuccessStatusCode)
            {
                return (JsonConvert.DeserializeObject<WeatherData>(content), null);
            }

            var message = content;
            try
            {
                var error = JsonConvert.DeserializeObject<Newtonsoft.Json.Linq.JObject>(content);
                var apiMessage = error?["message"]?.ToString();
                if (!string.IsNullOrWhiteSpace(apiMessage))
                    message = apiMessage;
            }
            catch (JsonException)
            {
            }

            if (string.IsNullOrWhiteSpace(message))
                message = $"Weather request failed ({(int)response.StatusCode}).";

            return (null, message);
        }
        catch (Exception ex)
        {
            Debug.WriteLine("\t\tERROR {0}", ex.Message);
            return (null, ex.Message);
        }
    }
}
