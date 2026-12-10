TalkDSLProject subclass: #WeatherProject
    instanceVariableNames: ''
    classVariableNames: ''.

WeatherProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'Weather'.
        #entryClass -> #WeatherApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'stat_humidity.png' 'stat_sunrise.png' 'stat_sunset.png' 'stat_wind.png' 'weather_clear_day.png' 'weather_clear_night.png' 'weather_clouds.png' 'weather_few_clouds.png' 'weather_mist.png' 'weather_rain.png' 'weather_scattered_clouds.png' 'weather_shower_rain.png' 'weather_snow.png' 'weather_thunderstorm.png' )
    }
]
