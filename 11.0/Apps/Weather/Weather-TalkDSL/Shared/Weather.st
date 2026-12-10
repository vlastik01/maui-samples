"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #WeatherApp
    instanceVariableNames: ''
    classVariableNames: ''.

WeatherApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #weather0Icon -> ''.
        #title -> ''.
        #mainTemperature -> ''.
        #weather0Visibility -> ''.
        #windSpeed -> ''.
        #mainHumidity -> ''.
        #sysSunrise -> ''.
        #sysSunset -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WeatherApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

WeatherApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                padding: '20,12,20,8';
                spacing: 18;
                add: (Label new text: 'Weather'; fontSize: 30; color: '#1C1C1E'; yourself);
                add: (Card new
                    padding: '18,4,4,4';
                    cornerRadius: 28;
                    backgroundColor: '{AppThemeBinding Light=#B8FFFFFF, Dark=#17FFFFFF}';
                    borderColor: '{AppThemeBinding Light=#E6FFFFFF, Dark=#26FFFFFF}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (TextField new
                                text: 'Seattle';
                                backgroundColor: #transparent;
                                alignment: #center;
                                placeholder: 'Enter city name';
                                fontSize: 17;
                                foregroundColor: '{AppThemeBinding Light=#0E2A4A, Dark=#F3F6FF}';
                                yourself);
                            add: (Button new
                                text: 'Get Weather';
                                padding: '18,0';
                                cornerRadius: 24;
                                height: 48;
                                backgroundColor: '{AppThemeBinding Light=#0E2A4A, Dark=#FFD27A}';
                                fontSize: 15;
                                fontFamily: 'InterBold';
                                foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#0A1430}';
                                alignment: #stretch;
                                onTap: [ dispatch value: #getWeatherButtonClicked ];
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (VerticalStack new
                    padding: '0,40,0,0';
                    spacing: 12;
                    add: (Image new source: 'weather_few_clouds.png'; width: 140; height: 140; yourself);
                    add: (Label new text: 'Search for a city to see its current weather.'; alignment: #center; fontSize: 18; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 18;
                    opacity: 0;
                    add: (VerticalStack new
                        add: (Image new source: (model at: #weather0Icon) asString; width: 140; height: 140; yourself);
                        add: (Label new text: (model at: #title) asString; alignment: #center; fontSize: 28; color: '#1C1C1E'; yourself);
                        add: (Label new text: ((model at: #mainTemperature) asString, '°'); alignment: #center; fontSize: 96; color: '#1C1C1E'; yourself);
                        add: (Label new text: (model at: #weather0Visibility) asString; alignment: #center; fontSize: 18; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 12;
                            add: (Card new
                                padding: '16,14';
                                cornerRadius: 20;
                                backgroundColor: '{AppThemeBinding Light=#B8FFFFFF, Dark=#17FFFFFF}';
                                borderColor: '{AppThemeBinding Light=#E6FFFFFF, Dark=#26FFFFFF}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 12;
                                        add: (Image new source: 'stat_wind.png'; width: 32; height: 32; yourself);
                                        add: (Label new text: 'Wind Speed'; fontSize: 13; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                                        yourself);
                                    add: (Label new text: ((model at: #windSpeed) asString, ' mph'); fontSize: 20; color: '#1C1C1E'; yourself);
                                    yourself);
                                yourself);
                            add: (Card new
                                padding: '16,14';
                                cornerRadius: 20;
                                backgroundColor: '{AppThemeBinding Light=#B8FFFFFF, Dark=#17FFFFFF}';
                                borderColor: '{AppThemeBinding Light=#E6FFFFFF, Dark=#26FFFFFF}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 12;
                                        add: (Image new source: 'stat_humidity.png'; width: 32; height: 32; yourself);
                                        add: (Label new text: 'Humidity'; fontSize: 13; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                                        yourself);
                                    add: (Label new text: ((model at: #mainHumidity) asString, '%'); fontSize: 20; color: '#1C1C1E'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        padding: '16,14';
                        cornerRadius: 20;
                        backgroundColor: '{AppThemeBinding Light=#B8FFFFFF, Dark=#17FFFFFF}';
                        borderColor: '{AppThemeBinding Light=#E6FFFFFF, Dark=#26FFFFFF}';
                        borderThickness: 1;
                        add: (VerticalStack new
                            spacing: 12;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 12;
                                add: (Image new source: 'stat_sunrise.png'; width: 32; height: 32; yourself);
                                add: (Label new text: 'Sunrise'; alignment: #center; fontSize: 13; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                                add: (Label new text: (model at: #sysSunrise) asString; alignment: #center; fontSize: 20; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 12;
                                add: (Image new source: 'stat_sunset.png'; width: 32; height: 32; yourself);
                                add: (Label new text: 'Sunset'; alignment: #center; fontSize: 13; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
                                add: (Label new text: (model at: #sysSunset) asString; alignment: #center; fontSize: 20; color: '#1C1C1E'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        add: (HorizontalStack new
            padding: '20,8,20,16';
            spacing: 8;
            alignment: #center;
            rowWeight: 0;
            add: (Image new source: 'dotnet_bot.png'; height: 24; yourself);
            add: (Label new text: 'Made with .NET MAUI · Data from OpenWeatherMap'; alignment: #center; fontSize: 13; color: '{AppThemeBinding Light=#4D6787, Dark=#A9B6D8}'; yourself);
            yourself);
        yourself
]
