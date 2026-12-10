"Migrated from MAUI FavoritesPage.xaml + FavoritesViewModel"
SmalltalkMVUApp subclass: #FavoritesPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

FavoritesPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    "WeatherService.locations, last to first, which is the order MAUI displays."
    ^ #{
        #query -> ''.
        #favorites -> #(
            #{ #name -> 'Lagos'. #value -> '83°'. #station -> 'USA'. #icon -> 'fluent_weather_partly_cloudy.png' }
            #{ #name -> 'Nairobi'. #value -> '67°'. #station -> 'USA'. #icon -> 'fluent_weather_rain_20_filled.png' }
            #{ #name -> 'San Francisco'. #value -> '69°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Hyderabad'. #value -> '84°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Punta Cana'. #value -> '84°'. #station -> 'USA'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png' }
            #{ #name -> 'Buenos Aires'. #value -> '61°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Madrid'. #value -> '71°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Rio'. #value -> '79°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Johannesburg'. #value -> '62°'. #station -> 'USA'. #icon -> 'fluent_weather_sunny_20_filled.png' }
            #{ #name -> 'Seoul'. #value -> '56°'. #station -> 'USA'. #icon -> 'fluent_weather_cloudy_20_filled.png' }
            #{ #name -> 'Amsterdam'. #value -> '49°'. #station -> 'USA'. #icon -> 'fluent_weather_cloudy_20_filled.png' }
            #{ #name -> 'NYC'. #value -> '63°'. #station -> 'USA'. #icon -> 'fluent_weather_cloudy_20_filled.png' }
            #{ #name -> 'Boston'. #value -> '54°'. #station -> 'USA'. #icon -> 'fluent_weather_cloudy_20_filled.png' }
            #{ #name -> 'St. Louis'. #value -> '74°'. #station -> 'USA'. #icon -> 'fluent_weather_rain_showers_night_20_filled.png' }
            #{ #name -> 'Redmond'. #value -> '62°'. #station -> 'USA'. #icon -> 'fluent_weather_cloudy_20_filled.png' }
        )
    }
]

FavoritesPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #query -> [ model at: #query putImmutable: ((msg at: #value) asString) ].
        #_ -> [ model ]
    }
]

FavoritesPageApp >> visible: model [
    | query |
    query := ((model at: #query) asString) asLowercase.
    (query isEmpty) ifTrue: [ ^ model at: #favorites ].
    ^ (model at: #favorites) select: [ :loc |
        ((loc at: #name) asLowercase) includesSubstring: query
    ]
]

FavoritesPageApp >> favoriteCard: loc [
    ^ Card new
        padding: 16;
        cornerRadius: 20;
        borderThickness: 0;
        backgroundColor: '#EFEFEF';
        add: (VerticalStack new
            spacing: 2;
            add: (Grid new
                columns: 2;
                columnWidths: '*,36';
                height: 36;
                add: (Spacer new column: 0; yourself);
                add: (Image new source: (loc at: #icon); width: 36; height: 36; column: 1; yourself);
                yourself);
            add: (Label new text: (loc at: #value); fontSize: 24; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
            add: (Label new text: (loc at: #name); fontSize: 14; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
            add: (Label new text: (loc at: #station); fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
            add: (HorizontalStack new
                spacing: 8;
                margin: '0,10,0,0';
                add: (Image new source: 'solid_umbrella.png'; width: 18; height: 18; yourself);
                add: (Label new text: '13%'; fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
                add: (Spacer new width: 8; yourself);
                add: (Image new source: 'solid_humidity.png'; width: 18; height: 18; yourself);
                add: (Label new text: '45%'; fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
                yourself);
            yourself);
        yourself
]

FavoritesPageApp >> cardRow: left and: right [
    | row |
    row := Grid new
        columns: 2;
        columnWidths: '*,*';
        spacing: 8;
        add: ((self favoriteCard: left) column: 0);
        yourself.
    (right == nil) ifFalse: [ row add: ((self favoriteCard: right) column: 1) ].
    ^ row
]

FavoritesPageApp >> cardGrid: items [
    | state hold stack |
    state := items inject: #{ #stack -> (VerticalStack new spacing: 8; yourself). #hold -> nil } into: [ :acc :loc |
        | pending rows |
        pending := acc at: #hold.
        rows := acc at: #stack.
        (pending == nil)
            ifTrue: [ acc at: #hold put: loc ]
            ifFalse: [
                rows add: (self cardRow: pending and: loc).
                acc at: #hold put: nil
            ].
        acc
    ].
    hold := state at: #hold.
    stack := state at: #stack.
    (hold == nil) ifFalse: [ stack add: (self cardRow: hold and: nil) ].
    ^ stack
]

FavoritesPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        backgroundColor: '#CFCFD3';
        add: (VerticalStack new
            spacing: 8;
            backgroundColor: '#CFCFD3';
            padding: '0,0,0,24';
            add: (Grid new
                columns: 2;
                columnWidths: '40,*';
                spacing: 18;
                margin: '16,8,16,4';
                add: (Image new source: 'search_icon.png'; width: 22; height: 22; alignment: #center; column: 0; yourself);
                add: (TextField new
                    column: 1;
                    text: (model at: #query);
                    placeholder: 'Search';
                    placeholderColor: '#8E8E93';
                    fontSize: 18;
                    height: 36;
                    borderThickness: 0;
                    backgroundColor: '#00000000';
                    onChange: [ :text | dispatch value: #{ #type -> #query. #value -> text } ];
                    yourself);
                yourself);
            add: ((self cardGrid: (self visible: model)) margin: 15);
            yourself);
        yourself
]

"Migrated from MAUI HomePage.xaml + HomeViewModel"
SmalltalkMVUApp subclass: #HomePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

HomePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> ''.
        #week -> #(
            #{ #day -> 'Fri'. #icon -> 'fluent_weather_sunny_high_20_filled.png'. #min -> 52. #max -> 77 }
            #{ #day -> 'Sat'. #icon -> 'fluent_weather_partly_cloudy.png'. #min -> 61. #max -> 82 }
            #{ #day -> 'Sun'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #min -> 62. #max -> 77 }
            #{ #day -> 'Mon'. #icon -> 'fluent_weather_thunderstorm_20_filled.png'. #min -> 57. #max -> 80 }
            #{ #day -> 'Tue'. #icon -> 'fluent_weather_thunderstorm_20_filled.png'. #min -> 49. #max -> 61 }
            #{ #day -> 'Wed'. #icon -> 'fluent_weather_partly_cloudy.png'. #min -> 49. #max -> 68 }
            #{ #day -> 'Thu'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #min -> 47. #max -> 67 }
            #{ #day -> 'Fri'. #icon -> 'fluent_weather_sunny_high_20_filled.png'. #min -> 52. #max -> 77 }
            #{ #day -> 'Sat'. #icon -> 'fluent_weather_partly_cloudy.png'. #min -> 61. #max -> 82 }
            #{ #day -> 'Sun'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #min -> 62. #max -> 77 }
            #{ #day -> 'Mon'. #icon -> 'fluent_weather_thunderstorm_20_filled.png'. #min -> 57. #max -> 80 }
            #{ #day -> 'Tue'. #icon -> 'fluent_weather_thunderstorm_20_filled.png'. #min -> 49. #max -> 61 }
            #{ #day -> 'Wed'. #icon -> 'fluent_weather_partly_cloudy.png'. #min -> 49. #max -> 68 }
            #{ #day -> 'Thu'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #min -> 47. #max -> 67 }
        ).
        #hours -> #(
            #{ #hour -> '2 PM'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #temp -> 47 }
            #{ #hour -> '3 PM'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #temp -> 47 }
            #{ #hour -> '4 PM'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #temp -> 48 }
            #{ #hour -> '5 PM'. #icon -> 'fluent_weather_rain_showers_day_20_filled.png'. #temp -> 49 }
            #{ #hour -> '6 PM'. #icon -> 'fluent_weather_cloudy_20_filled.png'. #temp -> 52 }
            #{ #hour -> '7 PM'. #icon -> 'fluent_weather_cloudy_20_filled.png'. #temp -> 53 }
            #{ #hour -> '8 PM'. #icon -> 'fluent_weather_cloudy_20_filled.png'. #temp -> 58 }
            #{ #hour -> '9 PM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 63 }
            #{ #hour -> '10 PM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 64 }
            #{ #hour -> '11 PM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 65 }
            #{ #hour -> '12 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 68 }
            #{ #hour -> '1 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 68 }
            #{ #hour -> '2 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 68 }
            #{ #hour -> '3 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 65 }
            #{ #hour -> '4 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 63 }
            #{ #hour -> '5 AM'. #icon -> 'fluent_weather_sunny_20_filled.png'. #temp -> 60 }
            #{ #hour -> '6 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 58 }
            #{ #hour -> '7 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 54 }
            #{ #hour -> '8 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 53 }
            #{ #hour -> '9 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 52 }
            #{ #hour -> '10 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 50 }
            #{ #hour -> '11 AM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 47 }
            #{ #hour -> '12 PM'. #icon -> 'fluent_weather_moon_16_filled.png'. #temp -> 47 }
        ).
        #metrics -> #(
            #{ #value -> '78%'. #icon -> 'humidity_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '0.2in'. #icon -> 'rain_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '2%'. #icon -> 'umbrella_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '9mph'. #icon -> 'wind_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '78%'. #icon -> 'humidity_icon.png'. #station -> 'City Hall' }
            #{ #value -> '0.2in'. #icon -> 'rain_icon.png'. #station -> 'Rockwood Reservation' }
            #{ #value -> '2%'. #icon -> 'umbrella_icon.png'. #station -> 'County Library' }
        )
    }
]

HomePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #quit -> [
            model at: #status putImmutable: 'Quit closes the MAUI app. Live stays open.'
        ].
        #addLocation -> [
            model at: #status putImmutable: 'addLocation fired'
        ].
        #changeLocation -> [
            model at: #status putImmutable: 'changeLocation fired'
        ].
        #refresh -> [
            model at: #status putImmutable: 'refresh fired'
        ].
        #toggleMode -> [
            | dark next |
            dark := ((model at: #isDarkTheme) == true) not.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

HomePageApp >> currentWidget [
    ^ VerticalStack new
        spacing: 15;
        alignment: #center;
        width: 200;
        add: (Image new source: 'weather_partly_cloudy_day.png'; width: 200; height: 200; alignment: #center; yourself);
        add: (Label new text: '52℉'; fontSize: 26; fontFamily: 'OpenSansSemiBold'; alignment: #center; color: '#212125'; yourself);
        add: (Card new
            padding: '22,4';
            cornerRadius: 60;
            width: 110;
            height: 36;
            borderThickness: 0;
            backgroundColor: '#512BD4';
            alignment: #center;
            add: (Label new text: 'Clear'; fontSize: 16; fontFamily: 'OpenSansRegular'; color: '#FFFFFF'; alignment: #center; yourself);
            yourself);
        yourself
]

HomePageApp >> windWidget [
    ^ VerticalStack new
        spacing: 4;
        alignment: #center;
        width: 200;
        add: (Overlay new
            width: 200;
            height: 200;
            add: (Image new source: 'compass_background.png'; width: 200; height: 200; yourself);
            add: (Image new
                source: 'compass_needle.png';
                width: 200;
                height: 200;
                rotateCycle: #(98 84 140 92 55);
                rotateEvery: 300;
                yourself);
            yourself);
        add: (Label new text: 'Winds'; fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; alignment: #center; yourself);
        add: (Label new text: '14|25'; fontSize: 17; fontFamily: 'OpenSansRegular'; alignment: #center; color: '#212125'; yourself);
        yourself
]

HomePageApp >> hourCard: hour [
    ^ VerticalStack new
        spacing: 2;
        width: 56;
        add: (Label new text: (hour at: #hour); fontSize: 10; fontFamily: 'OpenSansRegular'; alignment: #center; color: '#212125'; yourself);
        add: (Image new source: (hour at: #icon); width: 40; height: 40; alignment: #center; yourself);
        add: (Label new text: ((hour at: #temp) asString , '°'); fontSize: 14; fontFamily: 'OpenSansRegular'; alignment: #center; color: '#212125'; yourself);
        yourself
]

HomePageApp >> dayCard: day [
    | span top bottom |
    span := ((day at: #max) - (day at: #min)) * 3.
    top := (90 - (day at: #max)) * 3.
    bottom := ((day at: #min) - 40) * 3.
    ^ VerticalStack new
        spacing: 0;
        width: 56;
        alignment: #center;
        add: (Label new text: (day at: #day); fontSize: 14; fontFamily: 'OpenSansRegular'; height: 34; alignment: #center; color: '#212125'; yourself);
        add: (Label new text: ((day at: #max) asString , '°'); fontSize: 14; fontFamily: 'OpenSansRegular'; height: 34; alignment: #center; color: '#212125'; yourself);
        add: (Image new source: (day at: #icon); width: 34; height: 34; alignment: #center; yourself);
        add: (Spacer new height: 1; width: 1; margin: ('0,' , top asString , ',0,0'); yourself);
        add: (Label new text: ((day at: #max) asString , '°'); fontSize: 14; fontFamily: 'OpenSansRegular'; height: 20; alignment: #center; color: '#212125'; yourself);
        add: (Card new width: 10; height: span; cornerRadius: 5; padding: 0; borderThickness: 0; backgroundColor: '#3E8EED'; alignment: #center; yourself);
        add: (Label new text: ((day at: #min) asString , '°'); fontSize: 14; fontFamily: 'OpenSansRegular'; height: 20; alignment: #center; color: '#212125'; yourself);
        add: (Spacer new height: 1; width: 1; margin: ('0,0,0,' , bottom asString); yourself);
        add: (HorizontalStack new
            spacing: 4;
            alignment: #center;
            height: 40;
            add: (Image new source: 'sm_solid_umbrella.png'; width: 16; height: 16; yourself);
            add: (Label new text: '13%'; fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
            yourself);
        yourself
]

HomePageApp >> hoursRow: model [
    ^ (model at: #hours) inject: (HorizontalStack new spacing: 12; yourself) into: [ :row :hour |
        row add: (self hourCard: hour)
    ]
]

HomePageApp >> weekRow: model [
    ^ (model at: #week) inject: (HorizontalStack new spacing: 12; yourself) into: [ :row :day |
        row add: (self dayCard: day)
    ]
]

HomePageApp >> metricCard: metric [
    ^ Card new
        width: 150;
        height: 154;
        padding: 15;
        cornerRadius: 8;
        borderThickness: 0;
        backgroundColor: '#EFEFEF';
        add: (Overlay new
            add: (Image new source: (metric at: #icon); width: 45; height: 45; alignment: #end; verticalAlignment: #start; yourself);
            add: (VerticalStack new
                spacing: 0;
                verticalAlignment: #end;
                add: (Label new text: (metric at: #value); fontSize: 24; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
                add: (Label new text: 'From'; fontSize: 14; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
                add: (Label new text: (metric at: #station); fontSize: 12; fontFamily: 'OpenSansRegular'; color: '#212125'; yourself);
                yourself);
            yourself);
        yourself
]

HomePageApp >> metricsPanel: model [
    "MAUI WidgetsPanel: 1px rule, then a 3-across wrap. The wrap must be a grid column so it has a finite width; a horizontal stack measures it as one endless row."
    ^ Grid new
        columns: 2;
        columnWidths: '1,*';
        backgroundColor: '#CFCFD3';
        add: (Card new
            column: 0;
            backgroundColor: '#152C39';
            borderThickness: 0;
            padding: 0;
            yourself);
        add: ((model at: #metrics) inject: (WrapStack new spacing: 8; margin: 15; column: 1; yourself) into: [ :wrap :metric |
            wrap add: (self metricCard: metric)
        ]);
        yourself
]

HomePageApp >> sectionTitle: text [
    ^ Label new
        text: text;
        fontSize: 27;
        fontFamily: 'OpenSansRegular';
        color: '#3E8EED';
        margin: '25,0';
        yourself
]

HomePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "HomePage.xaml OnIdiom: phone is one column and hides the compass row and the metrics panel."
    ^ Grid new
        columns: '{OnIdiom Phone=1, Default=2}';
        columnWidths: '{OnIdiom Phone=''*'', Default=''*,500''}';
        backgroundColor: '#CFCFD3';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (ScrollView new
            column: 0;
            backgroundColor: '#CFCFD3';
            add: (VerticalStack new
                spacing: '{OnIdiom Phone=25, Default=50}';
                padding: '0,50';
                backgroundColor: '#CFCFD3';
                add: (HorizontalStack new
                    visible: '{OnIdiom Phone=False, Default=True}';
                    spacing: 24;
                    alignment: #center;
                    height: 360;
                    add: (self currentWidget);
                    add: (self windWidget);
                    yourself);
                add: (HorizontalStack new
                    visible: '{OnIdiom Phone=True, Default=False}';
                    alignment: #center;
                    add: (self currentWidget);
                    yourself);
                add: (self sectionTitle: 'Next 24 Hours');
                add: (ScrollView new orientation: #horizontal; margin: '{OnIdiom Phone=''15,0'', Default=''25,0''}'; add: (self hoursRow: model); yourself);
                add: (self sectionTitle: 'Daily Forecasts');
                add: (ScrollView new orientation: #horizontal; margin: '{OnIdiom Phone=''15,0'', Default=''25,0''}'; add: (self weekRow: model); yourself);
                yourself);
            yourself);
        add: ((self metricsPanel: model) column: 1; visible: '{OnIdiom Phone=False, Default=True}');
        yourself
]

"Migrated from MAUI MapPage.xaml + MapPageViewModel"
SmalltalkMVUApp subclass: #MapPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MapPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #webSource -> 'https://embed.windy.com'.
        #metrics -> #(
            #{ #value -> '78%'. #icon -> 'humidity_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '0.2in'. #icon -> 'rain_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '2%'. #icon -> 'umbrella_icon.png'. #station -> 'Pond Elementary' }
            #{ #value -> '9mph'. #icon -> 'wind_icon.png'. #station -> 'Pond Elementary' }
        )
    }
]

MapPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

MapPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MapPage.xaml OnIdiom: phone is one column. Desktop keeps a 480dp metrics column."
    ^ Grid new
        columns: '{OnIdiom Phone=1, Default=2}';
        columnWidths: '{OnIdiom Phone=''*'', Default=''*,480''}';
        add: (ScrollView new
            column: 0;
            backgroundColor: '#0B1C26';
            add: (VerticalStack new
                spacing: 8;
                padding: 24;
                add: (Label new text: 'Wind map'; fontSize: 22; color: '#FFFFFF'; yourself);
                add: (Label new text: 'Web content'; fontSize: 12; color: '#8E8E93'; yourself);
                add: (Label new text: (model at: #webSource) asString; fontSize: 16; color: '#72ACF1'; yourself);
                yourself);
            yourself);
        add: ((HomePageApp new metricsPanel: model) column: 1; visible: '{OnIdiom Phone=False, Default=True}');
        yourself
]

"Migrated from MAUI SettingsPage.xaml + SettingsViewModel"
SmalltalkMVUApp subclass: #SettingsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SettingsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #units -> 'imperial'.
        #status -> 'Light theme'.
        #temperature -> '52°'.
        #isImperial -> ''.
        #isMetric -> ''.
        #isHybrid -> ''.
        #theme -> 'Default'.
        #isDarkTheme -> false
    }
]

SettingsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectUnits -> [
            | next |
            next := model.
            next := next at: #status putImmutable: 'TapGestureRecognizer on Grid'.
            next := next at: #units putImmutable: (msg at: #value).
            next
        ].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #selectUnits -> [
            model at: #units putImmutable: ((msg at: #value) asString)
        ].
        #setTheme -> [
            | theme dark next |
            theme := (msg at: #value) asString.
            dark := theme = 'Dark'.
            next := model at: #theme putImmutable: theme.
            next := next at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (theme , ' theme')
        ].
        #_ -> [ model ]
    }
]

SettingsPageApp >> unitRow: title detail: detail key: key model: model dispatch: dispatch [
    ^ VerticalStack new
        spacing: 4;
        padding: '0,8';
        onTap: [ dispatch value: #{ #type -> #selectUnits. #value -> key } ];
        add: (Grid new
            columns: 2;
            columnWidths: '*,28';
            add: (VerticalStack new
                spacing: 0;
                add: (Label new text: title; fontSize: 16; color: '#212125'; yourself);
                add: (Label new text: detail; fontSize: 13; color: '#636366'; yourself);
                yourself);
            add: (Image new
                source: 'checkmark_icon.png';
                width: 18;
                height: 18;
                column: 1;
                alignment: #end;
                visible: (((model at: #units) asString) = key);
                yourself);
            yourself);
        add: (Card new height: 1; cornerRadius: 0; borderThickness: 0; backgroundColor: '#8E8E93'; yourself);
        yourself
]

SettingsPageApp >> themeCard: name fill: fill ink: ink model: model dispatch: dispatch [
    | selected stroke |
    selected := ((model at: #theme) asString) = name.
    stroke := selected ifTrue: [ '#512BD4' ] ifFalse: [ '#8E8E93' ].
    ^ Card new
        width: 100;
        height: 120;
        padding: 8;
        cornerRadius: 6;
        borderThickness: 2;
        borderColor: stroke;
        backgroundColor: '#00000000';
        onTap: [ dispatch value: #{ #type -> #setTheme. #value -> name } ];
        add: (VerticalStack new
            alignment: #center;
            spacing: 8;
            add: (Card new
                width: 36;
                height: 36;
                cornerRadius: 18;
                borderThickness: 0;
                backgroundColor: fill;
                yourself);
            add: (Label new text: name; fontSize: 12; color: ink; alignment: #center; yourself);
            yourself);
        yourself
]

SettingsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        backgroundColor: '#CFCFD3';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Grid new
            columns: 3;
            columnWidths: '75,*,120';
            spacing: 12;
            padding: '16,12';
            height: 100;
            rowWeight: 0;
            add: (Image new
                source: 'https://devblogs.microsoft.com/xamarin/wp-content/uploads/sites/44/2019/03/Screen-Shot-2017-01-03-at-3.35.53-PM-150x150.png';
                width: 75;
                height: 75;
                column: 0;
                aspect: #fill;
                yourself);
            add: (Label new text: 'David Ortinau'; fontSize: 18; color: '#212125'; column: 1; alignment: #center; yourself);
            add: (Button new
                text: 'Sign Out';
                column: 2;
                padding: '14,8';
                cornerRadius: 8;
                fontFamily: 'OpenSansRegular';
                foregroundColor: '#FFFFFF';
                backgroundColor: '#512BD4';
                onTap: [ dispatch value: #signOut ];
                yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            backgroundColor: '#CFCFD3';
            add: (VerticalStack new
                spacing: 8;
                backgroundColor: '#CFCFD3';
                add: (VerticalStack new
                    spacing: 8;
                    alignment: #center;
                    add: (Image new source: 'fluent_weather_moon_16_filled.png'; width: 115; height: 115; alignment: #center; aspectFit; yourself);
                    add: (Label new text: (model at: #temperature) asString; fontSize: 16; alignment: #center; color: '#969696'; yourself);
                    add: (Card new
                        padding: '22,4';
                        cornerRadius: 60;
                        width: 110;
                        height: 36;
                        backgroundColor: '#512BD4';
                        alignment: #center;
                        borderThickness: 0;
                        add: (Label new text: 'Clear'; fontSize: 16; alignment: #center; color: '#FFFFFF'; yourself);
                        yourself);
                    yourself);
                add: (Label new text: 'Units'; fontSize: 24; color: '#3E8EED'; yourself);
                add: (self unitRow: 'Imperial' detail: '°F / mph / miles / inches' key: 'imperial' model: model dispatch: dispatch);
                add: (self unitRow: 'Metric' detail: '°C / kmh / km / millimeters / milibars' key: 'metric' model: model dispatch: dispatch);
                add: (self unitRow: 'Hybrid' detail: '°C / mph / miles / millimeters / millibars' key: 'hybrid' model: model dispatch: dispatch);
                add: (Label new text: 'More'; fontSize: 24; color: '#3E8EED'; yourself);
                add: (Label new text: 'Support'; fontSize: 16; color: '#212125'; onTap: [ dispatch value: #tapped ]; yourself);
                add: (Spacer new height: 1; backgroundColor: '#C6C6C8'; yourself);
                add: (Label new text: 'Theme'; fontSize: 16; color: '#212125'; yourself);
                add: (HorizontalStack new
                    spacing: 12;
                    add: (self themeCard: 'Default' fill: '#C7C7CC' ink: '#212125' model: model dispatch: dispatch);
                    add: (self themeCard: 'Dark' fill: '#1C1C1E' ink: '#FFFFFF' model: model dispatch: dispatch);
                    add: (self themeCard: 'Light' fill: '#FFFFFF' ink: '#212125' model: model dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Desktop shell rail from AppShell.xaml. Locked 68pt icon column, not an overlay flyout."
SmalltalkMVUApp subclass: #WeatherShellApp
    instanceVariableNames: ''
    classVariableNames: ''.

WeatherShellApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #route -> #home.
        #pageModel -> (HomePageApp new init)
    }
]

WeatherShellApp >> pageFor: route [
    (route == #favorites) ifTrue: [ ^ FavoritesPageApp new ].
    (route == #map) ifTrue: [ ^ MapPageApp new ].
    (route == #settings) ifTrue: [ ^ SettingsPageApp new ].
    ^ HomePageApp new
]

WeatherShellApp >> openRoute: route model: model [
    | page |
    ((model at: #route) == route) ifTrue: [ ^ model ].
    page := self pageFor: route.
    ^ (model at: #route putImmutable: route) at: #pageModel putImmutable: (page init)
]

WeatherShellApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType page nextModel |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    (msgType == #home) ifTrue: [ ^ self openRoute: #home model: model ].
    (msgType == #favorites) ifTrue: [ ^ self openRoute: #favorites model: model ].
    (msgType == #map) ifTrue: [ ^ self openRoute: #map model: model ].
    (msgType == #settings) ifTrue: [ ^ self openRoute: #settings model: model ].
    page := self pageFor: (model at: #route).
    nextModel := page update: msg model: (model at: #pageModel).
    ^ model at: #pageModel putImmutable: nextModel
]

WeatherShellApp >> railButton: route icon: icon onIcon: onIcon model: model dispatch: dispatch [
    | src |
    src := ((model at: #route) == route) ifTrue: [ onIcon ] ifFalse: [ icon ].
    ^ Card new
        width: 68;
        height: 68;
        padding: 0;
        cornerRadius: 0;
        borderThickness: 0;
        backgroundColor: '#152C39';
        rowWeight: 0;
        onTap: [ dispatch value: route ];
        add: (Image new source: src; width: 38; height: 38; alignment: #center; yourself);
        yourself
]

WeatherShellApp >> rail: model dispatch: dispatch [
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        width: 68;
        backgroundColor: '#152C39';
        add: (self railButton: #home icon: 'tab_home.png' onIcon: 'tab_home_on.png' model: model dispatch: dispatch);
        add: (self railButton: #favorites icon: 'tab_favorites.png' onIcon: 'tab_favorites_on.png' model: model dispatch: dispatch);
        add: (self railButton: #map icon: 'tab_map.png' onIcon: 'tab_map_on.png' model: model dispatch: dispatch);
        add: (Spacer new rowWeight: 1; yourself);
        add: (self railButton: #settings icon: 'tab_settings.png' onIcon: 'tab_settings_on.png' model: model dispatch: dispatch);
        yourself
]

WeatherShellApp >> titleFor: route [
    (route == #favorites) ifTrue: [ ^ 'Favorites' ].
    (route == #map) ifTrue: [ ^ 'Wind Map' ].
    (route == #settings) ifTrue: [ ^ 'Settings' ].
    ^ 'St. Louis, Missouri USA'
]

WeatherShellApp >> titleBar: model [
    "Shell.NavBarIsVisible is true on the phone and false on desktop."
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#1B3044';
        padding: '16,16,16,12';
        add: (Label new
            text: (self titleFor: (model at: #route));
            fontSize: 22;
            color: '#FFFFFF';
            yourself);
        yourself
]

WeatherShellApp >> phoneTab: route label: label icon: icon onIcon: onIcon model: model dispatch: dispatch [
    | src color |
    src := ((model at: #route) == route) ifTrue: [ onIcon ] ifFalse: [ icon ].
    color := ((model at: #route) == route) ifTrue: [ '#1C1C1E' ] ifFalse: [ '#8E8E93' ].
    ^ VerticalStack new
        spacing: 2;
        alignment: #center;
        padding: '0,8,0,4';
        onTap: [ dispatch value: route ];
        add: (Image new source: src; width: 26; height: 26; alignment: #center; yourself);
        add: (Label new text: label; fontSize: 11; alignment: #center; color: color; yourself);
        yourself
]

WeatherShellApp >> phoneBar: model dispatch: dispatch [
    "AppShell PhoneTabs: light bar, icon plus title, selected item uses the _on asset."
    ^ Grid new
        columns: 4;
        columnWidths: '*,*,*,*';
        height: 64;
        backgroundColor: '#F2F2F7';
        add: ((self phoneTab: #home label: 'Home' icon: 'tab_home.png' onIcon: 'tab_home_on.png' model: model dispatch: dispatch) column: 0);
        add: ((self phoneTab: #favorites label: 'Favorites' icon: 'tab_favorites.png' onIcon: 'tab_favorites_on.png' model: model dispatch: dispatch) column: 1);
        add: ((self phoneTab: #map label: 'Map' icon: 'tab_map.png' onIcon: 'tab_map_on.png' model: model dispatch: dispatch) column: 2);
        add: ((self phoneTab: #settings label: 'Settings' icon: 'tab_settings.png' onIcon: 'tab_settings_on.png' model: model dispatch: dispatch) column: 3);
        yourself
]

WeatherShellApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page |
    page := self pageFor: (model at: #route).
    "AppShell.xaml: phone flyout is Disabled and PhoneTabs is current. Desktop flyout is Locked at 68."
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        add: ((self titleBar: model) visible: '{OnIdiom Phone=True, Default=False}'; rowWeight: 0);
        add: (Grid new
            columns: '{OnIdiom Phone=1, Default=2}';
            columnWidths: '{OnIdiom Phone=''*'', Default=''68,*''}';
            rowWeight: 1;
            add: ((self rail: model dispatch: dispatch) visible: '{OnIdiom Phone=False, Default=True}');
            add: ((page view: (model at: #pageModel) dispatch: dispatch) column: '{OnIdiom Phone=0, Default=1}');
            yourself);
        add: ((self phoneBar: model dispatch: dispatch) visible: '{OnIdiom Phone=True, Default=False}'; rowWeight: 0);
        yourself
]
