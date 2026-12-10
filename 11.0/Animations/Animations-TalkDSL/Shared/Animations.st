"Migrated from MAUI CustomAnimationPage.xaml + CustomAnimationPageViewModel"
SmalltalkMVUApp subclass: #CustomAnimationPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CustomAnimationPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #pageBackground -> '#F6F5FA'.
        #animTargetHex -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

CustomAnimationPageApp >> update: msg model: model [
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
        #sampleMsg -> [
    | inner |
    "Unwrap AppShell / Cmd delay envelopes. putImmutable keeps catalog fill non-hollow."
    inner := msg at: #msg.
    (inner == nil) ifTrue: [ ^ model at: #status putImmutable: (model at: #status) ].
    self update: inner model: model
].
        #clickedAsync -> [
            | next hex |
            hex := Random rgbHex.
            next := model at: #animTargetHex putImmutable: hex.
            next := next at: #status putImmutable: 'Coloring…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #pageBg)
                (Cmd delay: 250 key: #colorPage msg: #{ #type -> #sampleMsg. #msg -> #colorPageDone })
            ))
        ].
        #colorPageDone -> [
            | next hex |
            hex := (model at: #animTargetHex) asString.
            (hex = '') ifTrue: [ ^ model at: #status putImmutable: 'Ready' ].
            next := model at: #pageBackground putImmutable: hex.
            next := next at: #animTargetHex putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #_ -> [ model ]
    }
]

CustomAnimationPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: (model at: #pageBackground);
        animationKey: #pageBg;
        animate: ((((model at: #animTargetHex) asString) = '') ifTrue: [ nil ] ifFalse: [ #{ #kind -> #colorTo. #background -> (model at: #animTargetHex). #ms -> 250. #easing -> 'Linear'. #rate -> 16 } ]);
        add: (Card new
            padding: 18;
            cornerRadius: 18;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'Animate · Custom extension'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
                add: (Label new text: 'Custom animation'; fontSize: 28; color: '#1C1C1E'; yourself);
                add: (Label new text: 'ColorTo is an extension method built on Animate. Tap the button to blend the page''s BackgroundColor to a random color.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: #transparent;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                add: (Image new source: 'dotnet_bot.png'; height: 140; alignment: #center; yourself);
                add: (Button new
                    text: 'Change the mood';
                    padding: 20;
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    fontSize: 16;
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #clickedAsync ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EasingEditorPage.xaml + EasingEditorPageViewModel"
SmalltalkMVUApp subclass: #EasingEditorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EasingEditorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #cardCardTitle -> ''.
        #duration -> 2500.
        #rate -> 16.
        #isLooping -> false.
        #showEditor -> false.
        #editorTitle -> ''.
        #editorEasing -> 'Linear'.
        #editorPathData -> ''.
        #editorPathStroke -> '#EC4899'.
        #isPlaying -> false.
        #playEpoch -> 0.
        #resetEpoch -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EasingEditorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setDuration -> [
            model at: #duration putImmutable: (msg at: #value)
        ].
        #setIsLooping -> [
            model at: #isLooping putImmutable: (msg at: #value)
        ].
        #setRate -> [
            model at: #rate putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #playEasing -> [
            | next playing |
            playing := (model at: #isPlaying) == true.
            playing ifTrue: [
                next := model at: #isPlaying putImmutable: false.
                ^ next at: #resetEpoch putImmutable: (((model at: #resetEpoch) asInteger) + 1)
            ].
            next := model at: #isPlaying putImmutable: true.
            next at: #playEpoch putImmutable: (((model at: #playEpoch) asInteger) + 1)
        ].
        #resetEasing -> [
            | next |
            next := model at: #isPlaying putImmutable: false.
            next at: #resetEpoch putImmutable: (((model at: #resetEpoch) asInteger) + 1)
        ].
        #easingPlayDone -> [
            ((model at: #isLooping) == true)
                ifTrue: [ model ]
                ifFalse: [ model at: #isPlaying putImmutable: false ]
        ].
        #_ -> [ model ]
    }
]

EasingEditorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
    userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
    add: (VerticalStack new
        spacing: 16;
        padding: 20;
        add: (Label new text: 'Animation · Easing editor'; fontSize: 12; color: '#7C3AED'; yourself);
        add: (Label new text: (model at: #editorTitle) asString; fontSize: 28; bold; yourself);
        add: (Label new text: 'An Animation with two child animations moves the tile using this easing. Tap play, then try another duration, rate, or looping.'; fontSize: 16; color: '#5B5670'; yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 16;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            strokeThickness: 1;
            add: (VerticalStack new
                spacing: 0;
                add: (Path new
                    data: (model at: #editorPathData) asString;
                    stroke: (model at: #editorPathStroke) asString;
                    strokeThickness: 2.5;
                    width: 280;
                    height: 180;
                    yourself);
                add: (EasingTrack new
                    easing: (model at: #editorEasing) asString;
                    durationMs: (model at: #duration);
                    rateMs: (model at: #rate);
                    isPlaying: ((model at: #isPlaying) == true);
                    isLooping: ((model at: #isLooping) == true);
                    playEpoch: (model at: #playEpoch);
                    resetEpoch: (model at: #resetEpoch);
                    onDone: [ dispatch value: #easingPlayDone ];
                    height: 80;
                    yourself);
                yourself);
            yourself);
        add: (Card new
            padding: 16;
            cornerRadius: 16;
            backgroundColor: '#FFFFFF';
            add: (VerticalStack new
                spacing: 12;
                add: (HorizontalStack new
                    spacing: 16;
                    alignment: #center;
                    add: (Button new text: 'Reset'; onTap: [ dispatch value: #resetEasing ]; backgroundColor: '#5B21B6'; foregroundColor: '#FFFFFF'; cornerRadius: 24; padding: 12; yourself);
                    add: (Button new text: (((model at: #isPlaying) == true) ifTrue: [ 'Pause' ] ifFalse: [ 'Play' ]); onTap: [ dispatch value: #playEasing ]; backgroundColor: '#BE185D'; foregroundColor: '#FFFFFF'; cornerRadius: 24; padding: 12; yourself);
                    yourself);
                add: (Label new text: 'Duration'; yourself);
                add: (Slider new value: (model at: #duration); min: 0; max: 3000; onChange: [ :val | dispatch value: #{ #type -> #setDuration. #value -> val } ]; yourself);
                add: (Label new text: ((model at: #duration) asString , ' ms'); yourself);
                add: (Label new text: 'Rate'; yourself);
                add: (TextField new text: (model at: #rate) asString; onChange: [ :val | dispatch value: #{ #type -> #setRate. #value -> val } ]; yourself);
                add: (HorizontalStack new
                    spacing: 12;
                    add: (Label new text: 'Loop'; yourself);
                    add: (Switch new isOn: (model at: #isLooping); onChange: [ :val | dispatch value: #{ #type -> #setIsLooping. #value -> val } ]; yourself);
                    yourself);
                yourself);
            yourself);
        yourself);
    yourself
]

"Migrated from MAUI EasingsPage.xaml + EasingsPageViewModel"
SmalltalkMVUApp subclass: #EasingsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EasingsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #showEditor -> false.
        #editorTitle -> ''.
        #editorEasing -> 'Linear'.
        #editorPathData -> ''.
        #editorPathStroke -> '#EC4899'.
        #isPlaying -> false.
        #duration -> 2500.
        #rate -> 16.
        #isLooping -> false.
        #playEpoch -> 0.
        #resetEpoch -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EasingsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setDuration -> [
            model at: #duration putImmutable: (msg at: #value)
        ].
        #setIsLooping -> [
            model at: #isLooping putImmutable: (msg at: #value)
        ].
        #setRate -> [
            model at: #rate putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #openEasingEditor -> [
            | next |
            next := model at: #showEditor putImmutable: true.
            next := next at: #editorTitle putImmutable: ((msg at: #title) asString).
            next := next at: #editorEasing putImmutable: ((msg at: #easing) asString).
            next := next at: #editorPathData putImmutable: ((msg at: #pathData) asString).
            next := next at: #editorPathStroke putImmutable: ((msg at: #pathStroke) asString).
            next := next at: #isPlaying putImmutable: false.
            next := next at: #duration putImmutable: 2500.
            next := next at: #rate putImmutable: 16.
            next at: #isLooping putImmutable: false
        ].
        #closeEasingEditor -> [
            | next |
            next := model at: #showEditor putImmutable: false.
            next := next at: #isPlaying putImmutable: false.
            next at: #resetEpoch putImmutable: (((model at: #resetEpoch) asInteger) + 1)
        ].
        #playEasing -> [
            | next playing |
            playing := (model at: #isPlaying) == true.
            playing ifTrue: [
                next := model at: #isPlaying putImmutable: false.
                ^ next at: #resetEpoch putImmutable: (((model at: #resetEpoch) asInteger) + 1)
            ].
            next := model at: #isPlaying putImmutable: true.
            next at: #playEpoch putImmutable: (((model at: #playEpoch) asInteger) + 1)
        ].
        #resetEasing -> [
            | next |
            next := model at: #isPlaying putImmutable: false.
            next at: #resetEpoch putImmutable: (((model at: #resetEpoch) asInteger) + 1)
        ].
        #easingPlayDone -> [
            ((model at: #isLooping) == true)
                ifTrue: [ model ]
                ifFalse: [ model at: #isPlaying putImmutable: false ]
        ].
        #_ -> [ model ]
    }
]

EasingsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ((model at: #showEditor) == true) ifTrue: [
        ScrollView new
            add: (VerticalStack new
                spacing: 16;
                padding: 20;
                            add: (Button new text: '← Easings'; onTap: [ dispatch value: #closeEasingEditor ]; foregroundColor: '#007AFF'; backgroundColor: '#00000000'; yourself);
                add: (Label new text: 'Animation · Easing editor'; fontSize: 12; color: '#7C3AED'; yourself);
                add: (Label new text: (model at: #editorTitle) asString; fontSize: 28; bold; yourself);
                add: (Label new text: 'An Animation with two child animations moves the tile using this easing. Tap play, then try another duration, rate, or looping.'; fontSize: 16; color: '#5B5670'; yourself);
                add: (Card new
                    padding: 0;
                    cornerRadius: 16;
                    backgroundColor: '#FFFFFF';
                    borderColor: '#E3E0EC';
                    strokeThickness: 1;
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Path new
                            data: (model at: #editorPathData) asString;
                            stroke: (model at: #editorPathStroke) asString;
                            strokeThickness: 2.5;
                            width: 280;
                            height: 180;
                            yourself);
                        add: (EasingTrack new
                            easing: (model at: #editorEasing) asString;
                            durationMs: (model at: #duration);
                            rateMs: (model at: #rate);
                            isPlaying: ((model at: #isPlaying) == true);
                            isLooping: ((model at: #isLooping) == true);
                            playEpoch: (model at: #playEpoch);
                            resetEpoch: (model at: #resetEpoch);
                            onDone: [ dispatch value: #easingPlayDone ];
                            height: 80;
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 16;
                    cornerRadius: 16;
                    backgroundColor: '#FFFFFF';
                    add: (VerticalStack new
                        spacing: 12;
                        add: (HorizontalStack new
                            spacing: 16;
                            alignment: #center;
                            add: (Button new text: 'Reset'; onTap: [ dispatch value: #resetEasing ]; backgroundColor: '#5B21B6'; foregroundColor: '#FFFFFF'; cornerRadius: 24; padding: 12; yourself);
                            add: (Button new text: (((model at: #isPlaying) == true) ifTrue: [ 'Pause' ] ifFalse: [ 'Play' ]); onTap: [ dispatch value: #playEasing ]; backgroundColor: '#BE185D'; foregroundColor: '#FFFFFF'; cornerRadius: 24; padding: 12; yourself);
                            yourself);
                        add: (Label new text: 'Duration'; yourself);
                        add: (Slider new value: (model at: #duration); min: 0; max: 3000; onChange: [ :val | dispatch value: #{ #type -> #setDuration. #value -> val } ]; yourself);
                        add: (Label new text: ((model at: #duration) asString , ' ms'); yourself);
                        add: (Label new text: 'Rate'; yourself);
                        add: (TextField new text: (model at: #rate) asString; onChange: [ :val | dispatch value: #{ #type -> #setRate. #value -> val } ]; yourself);
                        add: (HorizontalStack new
                            spacing: 12;
                            add: (Label new text: 'Loop'; yourself);
                            add: (Switch new isOn: (model at: #isLooping); onChange: [ :val | dispatch value: #{ #type -> #setIsLooping. #value -> val } ]; yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself
    ] ifFalse: [
        ScrollView new
                userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                add: (VerticalStack new
                    padding: 16;
                    spacing: 16;
                    add: (VerticalStack new
                        padding: 4;
                        spacing: 6;
                        add: (Label new text: 'Easing'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
                        add: (Label new text: 'Easings'; fontSize: 28; color: '#1C1C1E'; yourself);
                        add: (Label new text: 'Easing functions specify the rate of change of a value over time.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        yourself);
                    add: (Card new
                        padding: 14;
                        cornerRadius: 12;
                        backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 1;
                        add: (VerticalStack new
                            spacing: 8;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 10;
                                add: (Label new text: '👆'; alignment: #center; fontSize: 20; color: '#EC4899'; yourself);
                                add: (Label new text: 'Tap a curve to play it. Double-tap a curve to edit it in the easing editor.'; alignment: #center; fontSize: 14; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Label new text: 'Built-in easings'; padding: 4; fontSize: 13; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (VerticalStack new
                    spacing: 8;
                    add: (WrapStack new
                        spacing: 8;
                        add: (EasingCard new title: 'BounceIn'; easing: #BounceIn; pathData: 'M1 84l.24-.51 1.24-.39 1.24-.26 1.24-.13 1.24-.01 1.24.12 1.24.25 1.24.38 1.24.5L12.4 83l1.24-.97 1.24-.85 1.24-.72 1.24-.6 1.24-.47 1.24-.34 1.24-.21 1.24-.09 1.24.04 1.24.17 1.24.29 1.24.43 1.24.54 1.24.68 1.24.8 1.24.93 1.24 1.06 1.24-1.34 1.24-2.15 1.24-2.03 1.24-1.9 1.24-1.77 1.24-1.65 1.24-1.52 1.24-1.39 1.24-1.26 1.24-1.14 1.24-1.01 1.24-.88 1.24-.76 1.24-.63 1.24-.5 1.24-.38 1.24-.25 1.24-.12 1.24.01 1.24.13 1.24.26 1.24.39 1.24.51 1.24.64 1.24.77 1.24.9 1.24 1.02 1.24 1.15 1.24 1.27 1.24 1.41L71.92 73l1.24 1.66 1.24 1.78 1.24 1.91 1.24 2.04 1.24 2.17 1.24-.23 1.24-4.51 1.24-4.39 1.24-4.25 1.24-4.13 1.24-4 1.24-3.88 1.24-3.75 1.24-3.62 1.24-3.49 1.24-3.37L93 39.7l1.24-3.11 1.24-2.99 1.24-2.85 1.24-2.74 1.24-2.6 1.24-2.48 1.24-2.35 1.24-2.22 1.24-2.1 1.24-1.97 1.24-1.84 1.24-1.71 1.24-1.59 1.24-1.46 1.24-1.34 1.24-1.2 1.24-1.08 1.24-.96 1.24-.82 1.24-.7 1.24-.57 1.24-.45 1.24-.32 1.24-.19'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BounceIn'. #easing -> 'BounceIn'. #pathData -> 'M1 84l.24-.51 1.24-.39 1.24-.26 1.24-.13 1.24-.01 1.24.12 1.24.25 1.24.38 1.24.5L12.4 83l1.24-.97 1.24-.85 1.24-.72 1.24-.6 1.24-.47 1.24-.34 1.24-.21 1.24-.09 1.24.04 1.24.17 1.24.29 1.24.43 1.24.54 1.24.68 1.24.8 1.24.93 1.24 1.06 1.24-1.34 1.24-2.15 1.24-2.03 1.24-1.9 1.24-1.77 1.24-1.65 1.24-1.52 1.24-1.39 1.24-1.26 1.24-1.14 1.24-1.01 1.24-.88 1.24-.76 1.24-.63 1.24-.5 1.24-.38 1.24-.25 1.24-.12 1.24.01 1.24.13 1.24.26 1.24.39 1.24.51 1.24.64 1.24.77 1.24.9 1.24 1.02 1.24 1.15 1.24 1.27 1.24 1.41L71.92 73l1.24 1.66 1.24 1.78 1.24 1.91 1.24 2.04 1.24 2.17 1.24-.23 1.24-4.51 1.24-4.39 1.24-4.25 1.24-4.13 1.24-4 1.24-3.88 1.24-3.75 1.24-3.62 1.24-3.49 1.24-3.37L93 39.7l1.24-3.11 1.24-2.99 1.24-2.85 1.24-2.74 1.24-2.6 1.24-2.48 1.24-2.35 1.24-2.22 1.24-2.1 1.24-1.97 1.24-1.84 1.24-1.71 1.24-1.59 1.24-1.46 1.24-1.34 1.24-1.2 1.24-1.08 1.24-.96 1.24-.82 1.24-.7 1.24-.57 1.24-.45 1.24-.32 1.24-.19'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'BounceOut'; easing: #BounceOut; pathData: 'M1 84l.24-.06 1.24-.19 1.24-.32 1.24-.45 1.24-.57 1.24-.7 1.24-.82 1.24-.96 1.24-1.08 1.24-1.2 1.24-1.34 1.24-1.46 1.24-1.59 1.24-1.71 1.24-1.84 1.24-1.97 1.24-2.1 1.24-2.22 1.24-2.35 1.24-2.48 1.24-2.6 1.24-2.74 1.24-2.85 1.24-2.99L31 44.3l1.24-3.24 1.24-3.37 1.24-3.49 1.24-3.62 1.24-3.75 1.24-3.88 1.24-4 1.24-4.13 1.24-4.25 1.24-4.39 1.24-4.51 1.24-.23 1.24 2.17 1.24 2.04 1.24 1.91 1.24 1.78L52.08 11l1.24 1.53 1.24 1.41 1.24 1.27 1.24 1.15 1.24 1.02 1.24.9 1.24.77 1.24.64 1.24.51 1.24.39 1.24.26 1.24.13 1.24.01 1.24-.12 1.24-.25 1.24-.38 1.24-.5 1.24-.63 1.24-.76 1.24-.88 1.24-1.01 1.24-1.14 1.24-1.26 1.24-1.39 1.24-1.52 1.24-1.65 1.24-1.77 1.24-1.9 1.24-2.03 1.24-2.15L90.52.31l1.24 1.06L93 2.3l1.24.8 1.24.68 1.24.54 1.24.43 1.24.29 1.24.17 1.24.04 1.24-.09 1.24-.21 1.24-.34 1.24-.47 1.24-.6 1.24-.72 1.24-.85L111.6 1l1.24-.95 1.24.5 1.24.38 1.24.25 1.24.12 1.24-.01 1.24-.13 1.24-.26 1.24-.39'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BounceOut'. #easing -> 'BounceOut'. #pathData -> 'M1 84l.24-.06 1.24-.19 1.24-.32 1.24-.45 1.24-.57 1.24-.7 1.24-.82 1.24-.96 1.24-1.08 1.24-1.2 1.24-1.34 1.24-1.46 1.24-1.59 1.24-1.71 1.24-1.84 1.24-1.97 1.24-2.1 1.24-2.22 1.24-2.35 1.24-2.48 1.24-2.6 1.24-2.74 1.24-2.85 1.24-2.99L31 44.3l1.24-3.24 1.24-3.37 1.24-3.49 1.24-3.62 1.24-3.75 1.24-3.88 1.24-4 1.24-4.13 1.24-4.25 1.24-4.39 1.24-4.51 1.24-.23 1.24 2.17 1.24 2.04 1.24 1.91 1.24 1.78L52.08 11l1.24 1.53 1.24 1.41 1.24 1.27 1.24 1.15 1.24 1.02 1.24.9 1.24.77 1.24.64 1.24.51 1.24.39 1.24.26 1.24.13 1.24.01 1.24-.12 1.24-.25 1.24-.38 1.24-.5 1.24-.63 1.24-.76 1.24-.88 1.24-1.01 1.24-1.14 1.24-1.26 1.24-1.39 1.24-1.52 1.24-1.65 1.24-1.77 1.24-1.9 1.24-2.03 1.24-2.15L90.52.31l1.24 1.06L93 2.3l1.24.8 1.24.68 1.24.54 1.24.43 1.24.29 1.24.17 1.24.04 1.24-.09 1.24-.21 1.24-.34 1.24-.47 1.24-.6 1.24-.72 1.24-.85L111.6 1l1.24-.95 1.24.5 1.24.38 1.24.25 1.24.12 1.24-.01 1.24-.13 1.24-.26 1.24-.39'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CubicIn'; easing: #CubicIn; pathData: 'M1 84c39 1 82.75 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CubicIn'. #easing -> 'CubicIn'. #pathData -> 'M1 84c39 1 82.75 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CubicInOut'; easing: #CubicInOut; pathData: 'M1 84C81.25 85 43.75 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CubicInOut'. #easing -> 'CubicInOut'. #pathData -> 'M1 84C81.25 85 43.75 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CubicOut'; easing: #CubicOut; pathData: 'M1 84C41.25 0 85 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CubicOut'. #easing -> 'CubicOut'. #pathData -> 'M1 84C41.25 0 85 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'Linear'; easing: #Linear; pathData: 'M1 83.5L122.5 0.5'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'Linear'. #easing -> 'Linear'. #pathData -> 'M1 83.5L122.5 0.5'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'SinIn'; easing: #SinIn; pathData: 'M1 84c14 1 47.75 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'SinIn'. #easing -> 'SinIn'. #pathData -> 'M1 84c14 1 47.75 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'SinInOut'; easing: #SinInOut; pathData: 'M1 84C46.25 85 78.75 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'SinInOut'. #easing -> 'SinInOut'. #pathData -> 'M1 84C46.25 85 78.75 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'SinOut'; easing: #SinOut; pathData: 'M1 84C76.25 0 110 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'SinOut'. #easing -> 'SinOut'. #pathData -> 'M1 84C76.25 0 110 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'SpringIn'; easing: #SpringIn; pathData: 'M1 84c44 1 81.5 48.6 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'SpringIn'. #easing -> 'SpringIn'. #pathData -> 'M1 84c44 1 81.5 48.6 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'SpringOut'; easing: #SpringOut; pathData: 'M1 84C42.5-47.6 80 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'SpringOut'. #easing -> 'SpringOut'. #pathData -> 'M1 84C42.5-47.6 80 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        yourself);
                    add: (Label new text: 'Custom easings'; padding: 4; fontSize: 13; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (WrapStack new
                        spacing: 8;
                        add: (EasingCard new title: 'BounceInOut'; easing: #BounceInOut; pathData: 'M1 84l.24-.45 1.24-.2 1.24.06 1.24.31 1.24-.22 1.24-.91 1.24-.66 1.24-.4 1.24-.15 1.24.1 1.24.36 1.24.61 1.24.87 1.24-.14 1.24-2.09 1.24-1.84 1.24-1.58 1.24-1.33 1.24-1.07 1.24-.83 1.24-.56 1.24-.31 1.24-.06 1.24.2 1.24.45 1.24.7 1.24.96 1.24 1.21 1.24 1.47 1.24 1.72 1.24 1.98 1.24.96 1.24-4.44 1.24-4.2 1.24-3.93 1.24-3.69 1.24-3.43 1.24-3.17 1.24-2.93 1.24-2.67 1.24-2.41 1.24-2.16 1.24-1.9 1.24-1.66 1.24-1.39 1.24-1.15 1.24-.89 1.24-.63 1.24-.38L62 42l1.24-.13 1.24-.38 1.24-.63 1.24-.89 1.24-1.15 1.24-1.39 1.24-1.66 1.24-1.9 1.24-2.16 1.24-2.42 1.24-2.66 1.24-2.93 1.24-3.17 1.24-3.43 1.24-3.69 1.24-3.93 1.24-4.2L84.32.84l1.24.96 1.24 1.98 1.24 1.72 1.24 1.47 1.24 1.21 1.24.96 1.24.7 1.24.45 1.24.2 1.24-.06 1.24-.31 1.24-.57 1.24-.82 1.24-1.07 1.24-1.33 1.24-1.58 1.24-1.84 1.24-2.09 1.24-.14 1.24.87 1.24.61 1.24.36 1.24.1 1.24-.15 1.24-.4 1.24-.66L117.8.5l1.24-.22 1.24.31 1.24.06 1.24-.2'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BounceInOut'. #easing -> 'BounceInOut'. #pathData -> 'M1 84l.24-.45 1.24-.2 1.24.06 1.24.31 1.24-.22 1.24-.91 1.24-.66 1.24-.4 1.24-.15 1.24.1 1.24.36 1.24.61 1.24.87 1.24-.14 1.24-2.09 1.24-1.84 1.24-1.58 1.24-1.33 1.24-1.07 1.24-.83 1.24-.56 1.24-.31 1.24-.06 1.24.2 1.24.45 1.24.7 1.24.96 1.24 1.21 1.24 1.47 1.24 1.72 1.24 1.98 1.24.96 1.24-4.44 1.24-4.2 1.24-3.93 1.24-3.69 1.24-3.43 1.24-3.17 1.24-2.93 1.24-2.67 1.24-2.41 1.24-2.16 1.24-1.9 1.24-1.66 1.24-1.39 1.24-1.15 1.24-.89 1.24-.63 1.24-.38L62 42l1.24-.13 1.24-.38 1.24-.63 1.24-.89 1.24-1.15 1.24-1.39 1.24-1.66 1.24-1.9 1.24-2.16 1.24-2.42 1.24-2.66 1.24-2.93 1.24-3.17 1.24-3.43 1.24-3.69 1.24-3.93 1.24-4.2L84.32.84l1.24.96 1.24 1.98 1.24 1.72 1.24 1.47 1.24 1.21 1.24.96 1.24.7 1.24.45 1.24.2 1.24-.06 1.24-.31 1.24-.57 1.24-.82 1.24-1.07 1.24-1.33 1.24-1.58 1.24-1.84 1.24-2.09 1.24-.14 1.24.87 1.24.61 1.24.36 1.24.1 1.24-.15 1.24-.4 1.24-.66L117.8.5l1.24-.22 1.24.31 1.24.06 1.24-.2'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuadIn'; easing: #QuadIn; pathData: 'M1 84c12.75 1 61.5 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuadIn'. #easing -> 'QuadIn'. #pathData -> 'M1 84c12.75 1 61.5 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuadOut'; easing: #QuadOut; pathData: 'M1 84C62.5 0 111.25 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuadOut'. #easing -> 'QuadOut'. #pathData -> 'M1 84C62.5 0 111.25 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuadInOut'; easing: #QuadInOut; pathData: 'M1 84C56.25 85 68.75 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuadInOut'. #easing -> 'QuadInOut'. #pathData -> 'M1 84C56.25 85 68.75 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuartIn'; easing: #QuartIn; pathData: 'M1 84c61.5 1 92.75 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuartIn'. #easing -> 'QuartIn'. #pathData -> 'M1 84c61.5 1 92.75 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuartOut'; easing: #QuartOut; pathData: 'M1 84C31.25 0 62.5 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuartOut'. #easing -> 'QuartOut'. #pathData -> 'M1 84C31.25 0 62.5 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuartInOut'; easing: #QuartInOut; pathData: 'M1 84C95 85 30 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuartInOut'. #easing -> 'QuartInOut'. #pathData -> 'M1 84C95 85 30 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ExpoIn'; easing: #ExpoIn; pathData: 'M1 84c86.5 1 104 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ExpoIn'. #easing -> 'ExpoIn'. #pathData -> 'M1 84c86.5 1 104 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ExpoOut'; easing: #ExpoOut; pathData: 'M1 84C20 0 37.5 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ExpoOut'. #easing -> 'ExpoOut'. #pathData -> 'M1 84C20 0 37.5 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ExpoInOut'; easing: #ExpoInOut; pathData: 'M1 84C108.75 85 16.25 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ExpoInOut'. #easing -> 'ExpoInOut'. #pathData -> 'M1 84C108.75 85 16.25 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'BackIn'; easing: #BackIn; pathData: 'M1 84c44 1 81.5 48.6 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BackIn'. #easing -> 'BackIn'. #pathData -> 'M1 84c44 1 81.5 48.6 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'BackOut'; easing: #BackOut; pathData: 'M1 84C42.5-47.6 80 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BackOut'. #easing -> 'BackOut'. #pathData -> 'M1 84C42.5-47.6 80 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'BackInOut'; easing: #BackInOut; pathData: 'M1 84C85 136 40-51 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'BackInOut'. #easing -> 'BackInOut'. #pathData -> 'M1 84C85 136 40-51 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuintIn'; easing: #QuintIn; pathData: 'M1 84c79 1 96.5 1 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuintIn'. #easing -> 'QuintIn'. #pathData -> 'M1 84c79 1 96.5 1 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuintOut'; easing: #QuintOut; pathData: 'M1 84C27.5 0 45 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuintOut'. #easing -> 'QuintOut'. #pathData -> 'M1 84C27.5 0 45 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'QuintInOut'; easing: #QuintInOut; pathData: 'M1 84C103.75 85 21.25 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'QuintInOut'. #easing -> 'QuintInOut'. #pathData -> 'M1 84C103.75 85 21.25 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CircIn'; easing: #CircIn; pathData: 'M1 84c67.75 1 124-37.25 123-83'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CircIn'. #easing -> 'CircIn'. #pathData -> 'M1 84c67.75 1 124-37.25 123-83'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CircOut'; easing: #CircOut; pathData: 'M1 84C0 38.25 56.25 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CircOut'. #easing -> 'CircOut'. #pathData -> 'M1 84C0 38.25 56.25 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'CircInOut'; easing: #CircInOut; pathData: 'M1 84C106.25 85 18.75 0 124 1'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'CircInOut'. #easing -> 'CircInOut'. #pathData -> 'M1 84C106.25 85 18.75 0 124 1'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ElasticIn'; easing: #ElasticIn; pathData: 'M1 84l.24.03 1.24-.02 1.24-.02 1.24-.02 1.24-.03 1.24-.02 1.24-.03 1.24-.02 1.24-.02 1.24-.01 1.24-.01h1.24l1.24.01 1.24.02 1.24.02 1.24.04 1.24.05 1.24.06 1.24.06 1.24.07 1.24.08 1.24.06 1.24.07 1.24.05 1.24.04 1.24.03h1.24l1.24-.03 1.24-.05 1.24-.08 1.24-.11 1.24-.14 1.24-.16 1.24-.19 1.24-.19 1.24-.21 1.24-.19 1.24-.18 1.24-.16 1.24-.11 1.24-.07h1.24l1.24.07 1.24.15 1.24.23 1.24.32 1.24.39 1.24.46 1.24.52 1.24.55 1.24.57 1.24.56 1.24.51 1.24.44 1.24.32 1.24.18 1.24.01 1.24-.2 1.24-.42 1.24-.66 1.24-.88 1.24-1.11 1.24-1.31 1.24-1.46 1.24-1.57 1.24-1.61 1.24-1.58 1.24-1.45 1.24-1.23 1.24-.92 1.24-.51 1.24-.01 1.24.56 1.24 1.19L93 76.58l1.24 2.5 1.24 3.14 1.24 3.69 1.24 4.14 1.24 4.45 1.24 4.56 1.24 4.46 1.24 4.1 1.24 3.48 1.24 2.6 1.24 1.43 1.24.04 1.24-1.59 1.24-3.36 1.24-5.22 1.24-7.09 1.24-8.87 1.24-10.44 1.24-11.73 1.24-12.57 1.24-12.9 1.24-12.6 1.24-11.6 1.24-9.86'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ElasticIn'. #easing -> 'ElasticIn'. #pathData -> 'M1 84l.24.03 1.24-.02 1.24-.02 1.24-.02 1.24-.03 1.24-.02 1.24-.03 1.24-.02 1.24-.02 1.24-.01 1.24-.01h1.24l1.24.01 1.24.02 1.24.02 1.24.04 1.24.05 1.24.06 1.24.06 1.24.07 1.24.08 1.24.06 1.24.07 1.24.05 1.24.04 1.24.03h1.24l1.24-.03 1.24-.05 1.24-.08 1.24-.11 1.24-.14 1.24-.16 1.24-.19 1.24-.19 1.24-.21 1.24-.19 1.24-.18 1.24-.16 1.24-.11 1.24-.07h1.24l1.24.07 1.24.15 1.24.23 1.24.32 1.24.39 1.24.46 1.24.52 1.24.55 1.24.57 1.24.56 1.24.51 1.24.44 1.24.32 1.24.18 1.24.01 1.24-.2 1.24-.42 1.24-.66 1.24-.88 1.24-1.11 1.24-1.31 1.24-1.46 1.24-1.57 1.24-1.61 1.24-1.58 1.24-1.45 1.24-1.23 1.24-.92 1.24-.51 1.24-.01 1.24.56 1.24 1.19L93 76.58l1.24 2.5 1.24 3.14 1.24 3.69 1.24 4.14 1.24 4.45 1.24 4.56 1.24 4.46 1.24 4.1 1.24 3.48 1.24 2.6 1.24 1.43 1.24.04 1.24-1.59 1.24-3.36 1.24-5.22 1.24-7.09 1.24-8.87 1.24-10.44 1.24-11.73 1.24-12.57 1.24-12.9 1.24-12.6 1.24-11.6 1.24-9.86'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ElasticOut'; easing: #ElasticOut; pathData: 'M1 84l.24-7.34 1.24-9.86 1.24-11.6 1.24-12.6L6.2 29.7l1.24-12.57L8.68 5.4 9.92-5.04l1.24-8.87L12.4-21l1.24-5.22 1.24-3.36 1.24-1.59 1.24.04 1.24 1.43 1.24 2.6 1.24 3.48 1.24 4.1 1.24 4.46 1.24 4.56 1.24 4.45 1.24 4.14 1.24 3.69 1.24 3.14L31 7.42l1.24 1.85 1.24 1.19 1.24.56 1.24-.01 1.24-.51 1.24-.92 1.24-1.23 1.24-1.45 1.24-1.58 1.24-1.61 1.24-1.57L45.88.68l1.24-1.31 1.24-1.11 1.24-.89 1.24-.65 1.24-.42 1.24-.2 1.24.01 1.24.18 1.24.32 1.24.44 1.24.51 1.24.56 1.24.57 1.24.55 1.24.52 1.24.46 1.24.39 1.24.32 1.24.23 1.24.15 1.24.07h1.24l1.24-.07 1.24-.11 1.24-.16 1.24-.18 1.24-.19L80.6.46l1.24-.19 1.24-.19 1.24-.16 1.24-.14 1.24-.11 1.24-.08 1.24-.05 1.24-.03h1.24L93-.46l1.24.04 1.24.05 1.24.07 1.24.06 1.24.08 1.24.07 1.24.06 1.24.06 1.24.05 1.24.04 1.24.02 1.24.02 1.24.01h1.24l1.24-.01 1.24-.01 1.24-.02 1.24-.02 1.24-.03 1.24-.02 1.24-.03 1.24-.02 1.24-.02 1.24-.02'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ElasticOut'. #easing -> 'ElasticOut'. #pathData -> 'M1 84l.24-7.34 1.24-9.86 1.24-11.6 1.24-12.6L6.2 29.7l1.24-12.57L8.68 5.4 9.92-5.04l1.24-8.87L12.4-21l1.24-5.22 1.24-3.36 1.24-1.59 1.24.04 1.24 1.43 1.24 2.6 1.24 3.48 1.24 4.1 1.24 4.46 1.24 4.56 1.24 4.45 1.24 4.14 1.24 3.69 1.24 3.14L31 7.42l1.24 1.85 1.24 1.19 1.24.56 1.24-.01 1.24-.51 1.24-.92 1.24-1.23 1.24-1.45 1.24-1.58 1.24-1.61 1.24-1.57L45.88.68l1.24-1.31 1.24-1.11 1.24-.89 1.24-.65 1.24-.42 1.24-.2 1.24.01 1.24.18 1.24.32 1.24.44 1.24.51 1.24.56 1.24.57 1.24.55 1.24.52 1.24.46 1.24.39 1.24.32 1.24.23 1.24.15 1.24.07h1.24l1.24-.07 1.24-.11 1.24-.16 1.24-.18 1.24-.19L80.6.46l1.24-.19 1.24-.19 1.24-.16 1.24-.14 1.24-.11 1.24-.08 1.24-.05 1.24-.03h1.24L93-.46l1.24.04 1.24.05 1.24.07 1.24.06 1.24.08 1.24.07 1.24.06 1.24.06 1.24.05 1.24.04 1.24.02 1.24.02 1.24.01h1.24l1.24-.01 1.24-.01 1.24-.02 1.24-.02 1.24-.03 1.24-.02 1.24-.03 1.24-.02 1.24-.02 1.24-.02'. #pathStroke -> '#EC4899' } ]; yourself);
                        add: (EasingCard new title: 'ElasticInOut'; easing: #ElasticInOut; pathData: 'M1 84l.24-.02 1.24-.02 1.24-.01 1.24-.02 1.24-.01 1.24-.01h1.24l1.24.01 1.24.02 1.24.03 1.24.05 1.24.06 1.24.07 1.24.08 1.24.08 1.24.07 1.24.04 1.24.02 1.24-.03 1.24-.08 1.24-.15 1.24-.21 1.24-.28 1.24-.33 1.24-.37 1.24-.37 1.24-.33 1.24-.26 1.24-.12 1.24.08 1.24.32 1.24.62 1.24.93 1.24 1.25 1.24 1.52 1.24 1.71 1.24 1.78 1.24 1.66 1.24 1.34 1.24.75 1.24-.11 1.24-1.23 1.24-2.57 1.24-4.05 1.24-5.56 1.24-6.92 1.24-7.97 1.24-8.45 1.24-8.16L62 42l1.24-6.85 1.24-8.16 1.24-8.45 1.24-7.97 1.24-6.92 1.24-5.56 1.24-4.05 1.24-2.57 1.24-1.23 1.24-.11 1.24.75 1.24 1.34 1.24 1.66 1.24 1.78 1.24 1.72 1.24 1.51L83.08.14l1.24.93 1.24.62 1.24.32 1.24.08 1.24-.12 1.24-.26 1.24-.33L93 1.01l1.24-.37 1.24-.33 1.24-.28 1.24-.21 1.24-.15 1.24-.08 1.24-.03 1.24.02 1.24.04 1.24.07 1.24.08 1.24.08 1.24.07 1.24.06 1.24.05 1.24.03 1.24.02 1.24.01h1.24l1.24-.01 1.24-.01 1.24-.02 1.24-.01 1.24-.02'; pathStroke: '#EC4899'; width: 140; height: 140; cornerRadius: 16; backgroundColor: '#FFFFFF'; borderColor: '#E3E0EC'; strokeThickness: 1; onDoubleTap: [ dispatch value: #{ #type -> #openEasingEditor. #title -> 'ElasticInOut'. #easing -> 'ElasticInOut'. #pathData -> 'M1 84l.24-.02 1.24-.02 1.24-.01 1.24-.02 1.24-.01 1.24-.01h1.24l1.24.01 1.24.02 1.24.03 1.24.05 1.24.06 1.24.07 1.24.08 1.24.08 1.24.07 1.24.04 1.24.02 1.24-.03 1.24-.08 1.24-.15 1.24-.21 1.24-.28 1.24-.33 1.24-.37 1.24-.37 1.24-.33 1.24-.26 1.24-.12 1.24.08 1.24.32 1.24.62 1.24.93 1.24 1.25 1.24 1.52 1.24 1.71 1.24 1.78 1.24 1.66 1.24 1.34 1.24.75 1.24-.11 1.24-1.23 1.24-2.57 1.24-4.05 1.24-5.56 1.24-6.92 1.24-7.97 1.24-8.45 1.24-8.16L62 42l1.24-6.85 1.24-8.16 1.24-8.45 1.24-7.97 1.24-6.92 1.24-5.56 1.24-4.05 1.24-2.57 1.24-1.23 1.24-.11 1.24.75 1.24 1.34 1.24 1.66 1.24 1.78 1.24 1.72 1.24 1.51L83.08.14l1.24.93 1.24.62 1.24.32 1.24.08 1.24-.12 1.24-.26 1.24-.33L93 1.01l1.24-.37 1.24-.33 1.24-.28 1.24-.21 1.24-.15 1.24-.08 1.24-.03 1.24.02 1.24.04 1.24.07 1.24.08 1.24.08 1.24.07 1.24.06 1.24.05 1.24.03 1.24.02 1.24.01h1.24l1.24-.01 1.24-.01 1.24-.02 1.24-.01 1.24-.02'. #pathStroke -> '#EC4899' } ]; yourself);
                        yourself);
                    yourself);
                    yourself);
                yourself
    ]
]

"Migrated from MAUI FadePage.xaml + FadePageViewModel"
SmalltalkMVUApp subclass: #FadePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

FadePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animPhase -> ''.
        #fadePhase -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

FadePageApp >> update: msg model: model [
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
        #clickedAsync -> [
            | next |
            next := model at: #fadePhase putImmutable: 'out'.
            next := next at: #animPhase putImmutable: 'out'.
            next := next at: #status putImmutable: 'Fading out…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 1000 key: #fadeGhost msg: #{ #type -> #sampleMsg. #msg -> #fadeGhostBack })
            ))
        ].
        #fadeGhostBack -> [
            | next |
            next := model at: #fadePhase putImmutable: 'in'.
            next := next at: #animPhase putImmutable: 'in'.
            next := next at: #status putImmutable: 'Fading in…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 300 key: #fadeGhostDone msg: #{ #type -> #sampleMsg. #msg -> #fadeGhostDone })
            ))
        ].
        #fadeGhostDone -> [
            | next |
            next := model at: #fadePhase putImmutable: ''.
            next := next at: #animPhase putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #sampleMsg -> [
            self update: (msg at: #msg) model: model
        ].
        #_ -> [ model ]
    }
]

FadePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new text: 'FadeToAsync'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (Label new text: 'Fade'; fontSize: 28; color: '#1C1C1E'; yourself);
            add: (Label new text: 'FadeToAsync animates the Opacity of a view. Tap the button: the ghost fades out, waits a second, and fades back in.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                add: (Overlay new
                    width: 260;
                    height: 260;
                    add: (Card new width: 260; height: 260; cornerRadius: 130; borderThickness: 0; backgroundBrushStart: '#59EC4899'; backgroundBrushEnd: '#00EC4899'; fillKind: #radial; alignment: #center; yourself);
                    add: (Image new
                        source: 'ghost.png';
                        height: 160;
                        alignment: #center;
                        animationKey: #botImg;
                        animate: ((((model at: #fadePhase) asString) = 'out') ifTrue: [ #{ #kind -> #fadeTo. #from -> 1. #to -> 0. #ms -> 250 } ] ifFalse: [ (((model at: #fadePhase) asString) = 'in') ifTrue: [ #{ #kind -> #fadeTo. #from -> 0. #to -> 1. #ms -> 250 } ] ifFalse: [ nil ] ]);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Say goodbye';
                    padding: 20;
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    fontSize: 16;
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #clickedAsync ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #AnimationsApp
    instanceVariableNames: ''
    classVariableNames: ''.

AnimationsApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #navigateTo -> ''.
        #drillModel -> nil.
        #animPhase -> ''.
        #fadePhase -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

AnimationsApp >> update: msg model: model [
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
        #openDrill -> [
            | page next name |
            name := (msg at: #value) asString.
            page := self drillClassFor: name.
            next := model at: #status putImmutable: ('Open ' , name).
            next := next at: #navigateTo putImmutable: name.
            (page == nil) ifTrue: [ ^ next at: #drillModel putImmutable: nil ].
            next at: #drillModel putImmutable: (page new init)
        ].
        #closeDrill -> [
            | next |
            next := model at: #navigateTo putImmutable: ''.
            next := next at: #drillModel putImmutable: nil.
            next at: #status putImmutable: 'Demos'
        ].
        #drillMsg -> [
            | dest page res cmd drill next |
            dest := ((model at: #navigateTo) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #navigateTo) asString ].
            (dest size = 0) ifTrue: [ ^ model ].
            page := self drillClassFor: dest.
            (page == nil) ifTrue: [ ^ model ].
            res := page new update: (msg at: #msg) model: (model at: #drillModel).
            cmd := res cmd.
            drill := (cmd == nil) ifTrue: [ res ] ifFalse: [ res model ].
            next := model at: #drillModel putImmutable: drill.
            (cmd == nil) ifTrue: [ ^ next ].
            next withCmd: cmd
        ].
        #sampleMsg -> [
            | nav dest page res cmd drill next inner |
            nav := ((model at: #navigateTo) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #navigateTo) asString ].
            (nav size = 0) ifTrue: [ ^ self update: (msg at: #msg) model: model ].
            inner := msg at: #msg.
            dest := nav.
            page := self drillClassFor: dest.
            (page == nil) ifTrue: [ ^ model ].
            res := page new update: inner model: (model at: #drillModel).
            cmd := res cmd.
            drill := (cmd == nil) ifTrue: [ res ] ifFalse: [ res model ].
            next := model at: #drillModel putImmutable: drill.
            (cmd == nil) ifTrue: [ ^ next ].
            next withCmd: cmd
        ].
        #clickedAsync -> [
            | next |
            next := model at: #fadePhase putImmutable: 'out'.
            next := next at: #animPhase putImmutable: 'out'.
            next := next at: #status putImmutable: 'Fading out…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 1000 key: #fadeGhost msg: #{ #type -> #sampleMsg. #msg -> #fadeGhostBack })
            ))
        ].
        #fadeGhostBack -> [
            | next |
            next := model at: #fadePhase putImmutable: 'in'.
            next := next at: #animPhase putImmutable: 'in'.
            next := next at: #status putImmutable: 'Fading in…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 300 key: #fadeGhostDone msg: #{ #type -> #sampleMsg. #msg -> #fadeGhostDone })
            ))
        ].
        #fadeGhostDone -> [
            | next |
            next := model at: #fadePhase putImmutable: ''.
            next := next at: #animPhase putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #_ -> [ model ]
    }
]

AnimationsApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (((model at: #navigateTo) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #navigateTo) asString ]) size > 0 ifTrue: [
        self drillView: (model at: #navigateTo) asString model: model dispatch: dispatch
    ] ifFalse: [
        ScrollView new
                userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                add: (VerticalStack new
                    padding: 20;
                    spacing: 10;
                    add: (Card new
                        padding: 0;
                        cornerRadius: 28;
                        backgroundBrushStart: '#4521C2';
                        backgroundBrushEnd: '#2563EB';
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        add: (VerticalStack new
                            spacing: 8;
                            add: (VerticalStack new
                                spacing: 4;
                                padding: 22;
                                add: (DockPanel new
                                    equalChildren: true;
                                    spacing: 8;
                                    add: (Card new
                                        padding: 10;
                                        cornerRadius: 10;
                                        backgroundColor: '#26FFFFFF';
                                        alignment: #start;
                                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                        borderThickness: 0;
                                        add: (Label new text: '.NET MAUI ANIMATIONS'; fontSize: 12; color: '#FFFFFF'; yourself);
                                        yourself);
                                    add: (Image new
                                        source: 'dotnet_bot.png';
                                        height: 64;
                                        aspectFit;
                                        animationKey: #botImg;
                                        animate: ((((model at: #fadePhase) asString) = 'out') ifTrue: [ #{ #kind -> #fadeTo. #from -> 1. #to -> 0. #ms -> 250 } ] ifFalse: [ (((model at: #fadePhase) asString) = 'in') ifTrue: [ #{ #kind -> #fadeTo. #from -> 0. #to -> 1. #ms -> 250 } ] ifFalse: [ nil ] ]);
                                        alignment: #center;
                                        yourself);
                                    yourself);
                                add: (Label new text: 'Animations'; fontSize: 28; color: '#FFFFFF'; yourself);
                                add: (Label new text: 'Fade, rotate, scale and move views, write your own animations, and explore easing curves.'; fontSize: 16; color: '#E6FFFFFF'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Label new text: 'Demos'; padding: 4; fontSize: 13; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (VerticalStack new
                        spacing: 10;
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Fade' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'F'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Fade'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'FadeToAsync animates Opacity'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Rotate' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'R'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Rotate'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'RotateToAsync combined with TranslateToAsync'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Scale' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'S'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Scale'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'ScaleToAsync with spring easing'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Translate' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'T'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Translate'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'TranslateToAsync and ScaleToAsync together'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Custom animation' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'C'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Custom animation'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'A ColorTo extension method built on Animate'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        add: (Card new
                        padding: 14;
                        cornerRadius: 16;
                        backgroundColor: '#FFFFFF';
                        borderColor: '#E3E0EC';
                        borderThickness: 1;
                        onTap: [ dispatch value: #{ #type -> #openDrill. #value -> 'Easings' } ];
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                width: 44;
                                height: 44;
                                cornerRadius: 12;
                                padding: 0;
                                borderThickness: 0;
                                backgroundColor: '#EC4899';
                                add: (Label new text: 'E'; alignment: #center; fontSize: 18; bold; color: #white; yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Easings'; fontSize: 17; bold; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'Built-in and custom Easing functions'; fontSize: 13; color: '#6B7280'; yourself);
                                yourself);
                            add: (Label new text: '›'; fontSize: 22; color: '#9CA3AF'; yourself);
                            yourself);
                        yourself);
                        yourself);
                    yourself);
                yourself
    ]
]

AnimationsApp >> drillClassFor: name [
    <protocol: 'ui-views'>
    ^ name asString match: #{
        'Fade' -> [ FadePageApp ].
        'Rotate' -> [ RotatePageApp ].
        'Scale' -> [ ScalePageApp ].
        'Translate' -> [ TranslatePageApp ].
        'Custom animation' -> [ CustomAnimationPageApp ].
        'Easings' -> [ EasingsPageApp ].
        #_ -> [ nil ]
    }
]

AnimationsApp >> openDrill: name status: statusText model: model [
    <protocol: 'mvu-lifecycle'>
    | page next |
    page := self drillClassFor: name.
    next := model at: #status putImmutable: statusText.
    next := next at: #navigateTo putImmutable: name.
    (page == nil) ifTrue: [ ^ next at: #drillModel putImmutable: nil ].
    ^ next at: #drillModel putImmutable: (page new init)
]

AnimationsApp >> forwardDrillMsg: inner model: model [
    <protocol: 'mvu-lifecycle'>
    | dest page res cmd drill next |
    dest := (model at: #navigateTo) asString.
    (dest size = 0) ifTrue: [ ^ model ].
    page := self drillClassFor: dest.
    (page == nil) ifTrue: [ ^ model ].
    res := page new update: inner model: (model at: #drillModel).
    cmd := res cmd.
    drill := (cmd == nil) ifTrue: [ res ] ifFalse: [ res model ].
    next := model at: #drillModel putImmutable: drill.
    (cmd == nil) ifTrue: [ ^ next ].
    ^ next withCmd: cmd
]

AnimationsApp >> drillView: name model: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page body |
    page := self drillClassFor: name.
    (page == nil) ifTrue: [
        ^ Label new text: ('Unknown drill ' , name); color: '#B00020'; yourself
    ].
    body := page new
        view: (model at: #drillModel)
        dispatch: [ :m | dispatch value: #{ #type -> #drillMsg. #msg -> m } ].
    ^ DockPanel new
        backgroundColor: '#FFFFFF';
        add: (HorizontalStack new
            dock: #top;
            padding: 10;
            spacing: 12;
            backgroundColor: '#FFFFFF';
            add: (Button new
                text: 'Back';
                padding: 8;
                cornerRadius: 8;
                backgroundColor: '#F2F2F7';
                foregroundColor: '#1C1C1E';
                onTap: [ dispatch value: #closeDrill ];
                yourself);
            add: (Label new text: name; alignment: #center; fontSize: 17; bold; color: '#1C1C1E'; yourself);
            yourself);
        add: body;
        yourself
]

"Migrated from MAUI RotatePage.xaml + RotatePageViewModel"
SmalltalkMVUApp subclass: #RotatePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RotatePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animPhase -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

RotatePageApp >> update: msg model: model [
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
        #sampleMsg -> [
            self update: (msg at: #msg) model: model
        ].
        #clickedAsync -> [
            | next |
            next := model at: #animPhase putImmutable: 'flip'.
            next := next at: #status putImmutable: 'Flipping…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 500 key: #botFlip msg: #{ #type -> #sampleMsg. #msg -> #botAnimLand })
            ))
        ].
        #botAnimLand -> [
            | next |
            next := model at: #animPhase putImmutable: 'land'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 250 key: #botFlipDone msg: #{ #type -> #sampleMsg. #msg -> #botAnimDone })
            ))
        ].
        #botAnimDone -> [
            | next |
            next := model at: #animPhase putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #_ -> [ model ]
    }
]

RotatePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new text: 'RotateToAsync'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (Label new text: 'Rotate'; fontSize: 28; color: '#1C1C1E'; yourself);
            add: (Label new text: 'RotateToAsync spins the rocket a full turn while TranslateToAsync makes it hop, both with Easing.CubicInOut.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                add: (Overlay new
                    width: 260;
                    height: 260;
                    add: (Card new width: 260; height: 260; cornerRadius: 130; borderThickness: 0; backgroundBrushStart: '#59EC4899'; backgroundBrushEnd: '#00EC4899'; fillKind: #radial; alignment: #center; yourself);
                    add: (Image new
                        source: 'dotnet_bot.png';
                        height: 140;
                        alignment: #center;
                        animationKey: #botImg;
                        animate: ((((model at: #animPhase) asString) = 'flip') ifTrue: [ #{ #kind -> #parallel. #anims -> #( #{ #kind -> #rotateTo. #from -> 0. #to -> 360. #ms -> 500. #easing -> 'CubicInOut' } #{ #kind -> #translateTo. #x -> 0. #y -> -50. #ms -> 250. #easing -> 'CubicInOut' } ) } ] ifFalse: [ (((model at: #animPhase) asString) = 'land') ifTrue: [ #{ #kind -> #sequence. #anims -> #( #{ #kind -> #translateTo. #x -> 0. #y -> 0. #ms -> 250. #easing -> 'CubicInOut' } #{ #kind -> #rotateTo. #to -> 0. #ms -> 1 } ) } ] ifFalse: [ nil ] ]);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Flip';
                    padding: 20;
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    fontSize: 16;
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #clickedAsync ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ScalePage.xaml + ScalePageViewModel"
SmalltalkMVUApp subclass: #ScalePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ScalePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animPhase -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

ScalePageApp >> update: msg model: model [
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
        #sampleMsg -> [
            self update: (msg at: #msg) model: model
        ].
        #clickedAsync -> [
            | next |
            next := model at: #animPhase putImmutable: 'out'.
            next := next at: #status putImmutable: 'Scaling out…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 1000 key: #botScale msg: #{ #type -> #sampleMsg. #msg -> #botAnimIn })
            ))
        ].
        #botAnimIn -> [
            | next |
            next := model at: #animPhase putImmutable: 'in'.
            next := next at: #status putImmutable: 'Scaling in…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 400 key: #botScaleDone msg: #{ #type -> #sampleMsg. #msg -> #botAnimDone })
            ))
        ].
        #botAnimDone -> [
            | next |
            next := model at: #animPhase putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #_ -> [ model ]
    }
]

ScalePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new text: 'ScaleToAsync'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (Label new text: 'Scale'; fontSize: 28; color: '#1C1C1E'; yourself);
            add: (Label new text: 'ScaleToAsync shrinks the balloon to nothing with Easing.SpringIn, then springs it back with Easing.SpringOut.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                add: (Overlay new
                    width: 260;
                    height: 260;
                    add: (Card new width: 260; height: 260; cornerRadius: 130; borderThickness: 0; backgroundBrushStart: '#59EC4899'; backgroundBrushEnd: '#00EC4899'; fillKind: #radial; alignment: #center; yourself);
                    add: (Image new
                        source: 'balloon.png';
                        height: 160;
                        alignment: #center;
                        animationKey: #botImg;
                        animate: ((((model at: #animPhase) asString) = 'out') ifTrue: [ #{ #kind -> #scaleTo. #from -> 1. #to -> 0. #ms -> 400. #easing -> 'SpringIn' } ] ifFalse: [ (((model at: #animPhase) asString) = 'in') ifTrue: [ #{ #kind -> #scaleTo. #from -> 0. #to -> 1. #ms -> 400. #easing -> 'SpringOut' } ] ifFalse: [ nil ] ]);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Say bye-bye';
                    padding: 20;
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    fontSize: 16;
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #clickedAsync ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TranslatePage.xaml + TranslatePageViewModel"
SmalltalkMVUApp subclass: #TranslatePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TranslatePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animPhase -> ''.
        #status -> 'Ready'.
        #isDarkTheme -> false
    }
]

TranslatePageApp >> update: msg model: model [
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
        #sampleMsg -> [
            self update: (msg at: #msg) model: model
        ].
        #clickedAsync -> [
            | next |
            next := model at: #animPhase putImmutable: 'out'.
            next := next at: #status putImmutable: 'Flying…'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 1000 key: #botFly msg: #{ #type -> #sampleMsg. #msg -> #botAnimIn })
            ))
        ].
        #botAnimIn -> [
            | next |
            next := model at: #animPhase putImmutable: 'in'.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #botImg)
                (Cmd delay: 1000 key: #botFlyDone msg: #{ #type -> #sampleMsg. #msg -> #botAnimDone })
            ))
        ].
        #botAnimDone -> [
            | next |
            next := model at: #animPhase putImmutable: ''.
            next at: #status putImmutable: 'Ready'
        ].
        #_ -> [ model ]
    }
]

TranslatePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new text: 'TranslateToAsync'; fontSize: 12; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (Label new text: 'Translate'; fontSize: 28; color: '#1C1C1E'; yourself);
            add: (Label new text: 'TranslateToAsync and ScaleToAsync run together: the saucer flies off to the right and comes back from the left.'; fontSize: 16; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                add: (Overlay new
                    width: 260;
                    height: 260;
                    add: (Card new width: 260; height: 260; cornerRadius: 130; borderThickness: 0; backgroundBrushStart: '#59EC4899'; backgroundBrushEnd: '#00EC4899'; fillKind: #radial; alignment: #center; yourself);
                    add: (Image new
                        source: 'flying_saucer.png';
                        height: 160;
                        alignment: #center;
                        animationKey: #botImg;
                        animate: ((((model at: #animPhase) asString) = 'out') ifTrue: [ #{ #kind -> #parallel. #anims -> #( #{ #kind -> #translateTo. #x -> 160. #y -> 0. #ms -> 1000. #easing -> 'CubicInOut' } #{ #kind -> #scaleTo. #from -> 1. #to -> 0.4. #ms -> 1000. #easing -> 'CubicInOut' } ) } ] ifFalse: [ (((model at: #animPhase) asString) = 'in') ifTrue: [ #{ #kind -> #parallel. #anims -> #( #{ #kind -> #translateTo. #fromX -> -160. #x -> 0. #y -> 0. #ms -> 1000. #easing -> 'CubicInOut' } #{ #kind -> #scaleTo. #from -> 0.4. #to -> 1. #ms -> 1000. #easing -> 'CubicInOut' } ) } ] ifFalse: [ nil ] ]);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Run around';
                    padding: 20;
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    fontSize: 16;
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    onTap: [ dispatch value: #clickedAsync ];
                    yourself);
                yourself);
            yourself);
        yourself
]
