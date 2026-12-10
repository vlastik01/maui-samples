"Migrated from MAUI MainPage.xaml + AboutPage.xaml (Game of Life)."
SmalltalkMVUApp subclass: #GameOfLifeApp
    instanceVariableNames: ''
    classVariableNames: ''.

GameOfLifeApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #isRunning -> false.
        #boardGeneration -> 0.
        #isAboutOpen -> false.
        #runLabel -> 'Run!'
    }
]

GameOfLifeApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #runButtonClicked -> [
            | running next |
            running := (model at: #isRunning) == true.
            running ifTrue: [
                next := model at: #isRunning putImmutable: false.
                ^ next at: #runLabel putImmutable: 'Run!'
            ].
            next := model at: #isRunning putImmutable: true.
            next at: #runLabel putImmutable: 'Pause'
        ].
        #lifeStopped -> [
            | next |
            next := model at: #isRunning putImmutable: false.
            next at: #runLabel putImmutable: 'Run!'
        ].
        #clearButtonClicked -> [
            | next gen |
            gen := ((model at: #boardGeneration) asString asInteger) + 1.
            next := model at: #boardGeneration putImmutable: gen.
            next := next at: #isRunning putImmutable: false.
            next at: #runLabel putImmutable: 'Run!'
        ].
        #aboutButtonClicked -> [
            model at: #isAboutOpen putImmutable: true
        ].
        #closeAbout -> [
            model at: #isAboutOpen putImmutable: false
        ].
        #openWiki -> [
            model
        ].
        #_ -> [ model ]
    }
]

GameOfLifeApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Overlay new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            equalChildren: true;
            spacing: 14;
            padding: '20,8,20,16';
            add: (HorizontalStack new
                rowWeight: 0;
                spacing: 12;
                alignment: #center;
                add: (Image new source: 'microbe.png'; width: 46; height: 46; yourself);
                add: (VerticalStack new
                    alignment: #center;
                    add: (Label new
                        text: 'CONWAY · 1970';
                        fontSize: 12;
                        fontFamily: 'SpaceMono';
                        color: '{AppThemeBinding Light=#58716A, Dark=#8FAFA6}';
                        yourself);
                    add: (Label new
                        text: 'Game of Life';
                        fontSize: 26;
                        fontFamily: 'SpaceMonoBold';
                        color: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                rowWeight: 1;
                padding: 10;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#D8E6CB, Dark=#0E2723}';
                borderColor: '{AppThemeBinding Light=#B9CFA9, Dark=#1F4A42}';
                borderThickness: 2;
                add: (LifeBoard new
                    boardKey: #life;
                    boardGeneration: (model at: #boardGeneration);
                    isRunning: ((model at: #isRunning) == true);
                    tickMs: 250;
                    liveColor: '{AppThemeBinding Light=#1F8A4C, Dark=#6CF5A6}';
                    deadColor: '{AppThemeBinding Light=#E9F1DF, Dark=#13332D}';
                    onStopped: [ dispatch value: #lifeStopped ];
                    yourself);
                yourself);
            add: (Label new
                rowWeight: 0;
                text: 'Tap cells to bring them to life, then press Run!';
                alignment: #center;
                fontSize: 14;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#58716A, Dark=#8FAFA6}';
                yourself);
            add: (DockPanel new
                rowWeight: 0;
                equalChildren: true;
                spacing: 10;
                add: (Button new
                    text: (model at: #runLabel);
                    padding: '18,0';
                    cornerRadius: 24;
                    height: 48;
                    backgroundColor: '{AppThemeBinding Light=#1F8A4C, Dark=#6CF5A6}';
                    fontSize: 16;
                    fontFamily: 'SpaceMonoBold';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#06231A}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #runButtonClicked ];
                    yourself);
                add: (Button new
                    text: 'Clear';
                    padding: '18,0';
                    cornerRadius: 24;
                    height: 48;
                    backgroundColor: '{AppThemeBinding Light=#E2EADB, Dark=#1A2E2B}';
                    fontSize: 16;
                    fontFamily: 'SpaceMonoBold';
                    foregroundColor: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                    alignment: #stretch;
                    enabled: (((model at: #isRunning) == true) ifTrue: [ false ] ifFalse: [ true ]);
                    onTap: [ dispatch value: #clearButtonClicked ];
                    yourself);
                add: (Button new
                    text: 'About';
                    padding: '18,0';
                    cornerRadius: 24;
                    height: 48;
                    backgroundColor: '{AppThemeBinding Light=#E2EADB, Dark=#1A2E2B}';
                    fontSize: 16;
                    fontFamily: 'SpaceMonoBold';
                    foregroundColor: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #aboutButtonClicked ];
                    yourself);
                yourself);
            yourself);
        add: (ModalLayer new
            visible: ((model at: #isAboutOpen) == true);
            backgroundColor: '#66000000';
            onDismiss: [ dispatch value: #closeAbout ];
            add: (ScrollView new
                alignment: #center;
                width: 420;
                add: (Card new
                    padding: 22;
                    cornerRadius: 24;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#13211F}';
                    add: (VerticalStack new
                        spacing: 18;
                        add: (Image new source: 'microbe.png'; width: 72; height: 72; alignment: #center; yourself);
                        add: (Label new
                            text: 'The Game of Life';
                            alignment: #center;
                            fontSize: 26;
                            fontFamily: 'SpaceMonoBold';
                            color: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                            yourself);
                        add: (VerticalStack new
                            spacing: 12;
                            add: (Label new
                                text: 'This is an implementation of the Game of Life for .NET MAUI. Life is a cellular automaton invented by mathematician John Conway in 1970 and popularized in Scientific American.';
                                fontSize: 15;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                                yourself);
                            add: (Label new
                                text: 'Tap cells to make them "alive". A clustered population of live cells works the best. Then press the Run! button. Rules are applied to the live cells to generate successive populations. A population might grow, or shrink, or stagnate, or disappear.';
                                fontSize: 15;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#16302A, Dark=#E3F5EE}';
                                yourself);
                            add: (Label new
                                text: 'For more information, see the Wikipedia article:';
                                fontSize: 14;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#58716A, Dark=#8FAFA6}';
                                yourself);
                            add: (Label new
                                text: 'https://en.wikipedia.org/wiki/Conway''s_Game_of_Life';
                                fontSize: 15;
                                fontFamily: 'InterSemiBold';
                                color: '#1F8A4C';
                                onTap: [ dispatch value: #openWiki ];
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'OK';
                            padding: '18,0';
                            cornerRadius: 24;
                            height: 48;
                            backgroundColor: '{AppThemeBinding Light=#1F8A4C, Dark=#6CF5A6}';
                            fontSize: 16;
                            fontFamily: 'SpaceMonoBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#06231A}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #closeAbout ];
                            yourself);
                        add: (HorizontalStack new
                            spacing: 8;
                            alignment: #center;
                            add: (Image new source: 'dotnet_bot.png'; height: 24; yourself);
                            add: (Label new
                                text: 'Made with .NET MAUI';
                                fontSize: 14;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#58716A, Dark=#8FAFA6}';
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
