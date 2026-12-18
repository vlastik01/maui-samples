"Migrated from MAUI BindToVideoPlayerPage.xaml + BindToVideoPlayerPageViewModel"
SmalltalkMVUApp subclass: #BindToVideoPlayerPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BindToVideoPlayerPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #source -> false.
        #videoSource -> ''.
        #items -> #( #{ #displayName -> 'Elephant''s Dream'. #videoSource -> 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4' } #{ #displayName -> 'Big Buck Bunny'. #videoSource -> 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4' } #{ #displayName -> 'Sintel'. #videoSource -> 'https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BindToVideoPlayerPageApp >> update: msg model: model [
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
        #selectVideo -> [
            model at: #videoSource putImmutable: ((msg at: #value) at: #videoSource)
        ].
        #_ -> [ model ]
    }
]

BindToVideoPlayerPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
        pageKey: #bindToVideoPlayer;
        columns: 1;
        rows: 3;
        columnWidths: '*';
        rowHeights: 'auto,3*,2*';
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'VIDEO · DATA BINDING';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Bind to Video control'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Tap a movie. The Video control''s Source is bound to the selected VideoInfo, with no code-behind.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (Overlay new
                    add: (Video new source: (model at: #videoSource) asString; yourself);
                    add: (Card new
                        padding: '14,8';
                        cornerRadius: 20;
                        backgroundColor: '#CC1D1B27';
                        alignment: #center;
                        verticalAlignment: #center;
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        add: (HorizontalStack new
                            spacing: 8;
                            add: (Label new
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 20;
                                fontFamily: 'MaterialIcons';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'Choose a movie below';
                                verticalAlignment: #center;
                                fontSize: 14;
                                fontFamily: 'InterMedium';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        visible: (((model at: #videoSource) asString isEmpty) ifTrue: [ true ] ifFalse: [ false ]);
                        yourself);
                yourself);
                yourself);
            yourself);
        add: (ScrollView new
            add: (VerticalStack new
                spacing: 0;
                add: (self itemRows: (model at: #items) dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

BindToVideoPlayerPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

BindToVideoPlayerPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
                padding: '12,10';
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            cornerRadius: 12;
                            width: 40;
                            height: 40;
                            backgroundColor: '#0D9488';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 20;
                                fontFamily: 'MaterialIcons';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            add: (Label new text: (item at: #displayName) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            add: (Label new text: 'Blender open movie · archive.org'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);                        yourself);
                    yourself);
                onTap: [ dispatch value: #{ #type -> #selectVideo. #value -> item } ]; yourself
]

"Migrated from MAUI CustomPositionBarPage.xaml + CustomPositionBarPageViewModel"
SmalltalkMVUApp subclass: #CustomPositionBarPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CustomPositionBarPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> #notReady.
        #playState -> ''.
        #positionSeconds -> 0.
        #durationSeconds -> 0.
        #position -> '00:00:00'.
        #timeToEnd -> '00:00:00'.
        #seekTo -> -1.
        #isDarkTheme -> false
    }
]

CustomPositionBarPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #switch_Toggled -> [
            model at: #isDarkTheme putImmutable: ((msg at: #value) == true)
        ].
        #videoStatus -> [
            model at: #status putImmutable: (msg at: #value)
        ].
        #videoPosition -> [
            self videoTimes: model position: (msg at: #value) duration: (model at: #durationSeconds)
        ].
        #videoDuration -> [
            self videoTimes: model position: (model at: #positionSeconds) duration: (msg at: #value)
        ].
        #videoSeek -> [
            (self videoTimes: model position: (msg at: #value) duration: (model at: #durationSeconds)) at: #seekTo putImmutable: (msg at: #value)
        ].
        #playPauseButtonClicked -> [
            ((model at: #status) == #playing)
                ifTrue: [ model at: #playState putImmutable: #pause ]
                ifFalse: [ ((model at: #status) == #paused)
                    ifTrue: [ model at: #playState putImmutable: #play ]
                    ifFalse: [ model ] ]
        ].
        #stopButtonClicked -> [
            model at: #playState putImmutable: #stop
        ].
        #_ -> [ model ]
    }
]

CustomPositionBarPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #customPositionBar;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'VIDEO · POSITIONSLIDER';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Custom position bar'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The PositionSlider is bound to the video''s Position and Duration. Drag it to seek.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (Overlay new
                    rowWeight: 1;
                    add: (Video new
                        source: 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4';
                        transportControls: false;
                        playState: (model at: #playState);
                        onStatusChanged: [ :s | dispatch value: #{ #type -> #videoStatus. #value -> s } ];
                        seekTo: (model at: #seekTo);
                        onPositionChanged: [ :p | dispatch value: #{ #type -> #videoPosition. #value -> p } ];
                        onDurationChanged: [ :d | dispatch value: #{ #type -> #videoDuration. #value -> d } ];
                        yourself);
                    add: (Spinner new isRunning: (((model at: #status) == #notReady) ifTrue: [ true ] ifFalse: [ true ]); foregroundColor: '#FFFFFF'; visible: (((model at: #status) == #notReady) ifTrue: [ true ] ifFalse: [ false ]); yourself);
                yourself);
                add: (Grid new
                    columns: 4;
                    rows: 1;
                    columnWidths: '0.25*,0.25*,0.25*,0.25*';
                    rowHeights: '*';
                    spacing: 6;
                    rowWeight: 0;
                    add: (Label new
                        text: ((model at: #position) asString);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 14;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Button new
                        text: (((model at: #status) == #playing) ifTrue: [ '⏸ Pause' ] ifFalse: [ '▶️ Play' ]);
                        padding: '6,0';
                        cornerRadius: 14;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        pressedBackgroundColor: '{AppThemeBinding Light=#3E1DB0, Dark=#C2B3FF}';
                        row: 0;
                        column: 1;
                        fontSize: 14;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        minimumWidth: 48;
                        onTap: [ dispatch value: #playPauseButtonClicked ];
                        enabled: (((model at: #status) == #notReady) ifTrue: [ false ] ifFalse: [ true ]);
                        yourself);
                    add: (Button new
                        text: '⏹ Stop';
                        padding: '6,0';
                        cornerRadius: 14;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        pressedOpacity: 0.7;
                        row: 0;
                        column: 2;
                        fontSize: 14;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        minimumWidth: 48;
                        onTap: [ dispatch value: #stopButtonClicked ];
                        enabled: (((model at: #status) == #notReady) ifTrue: [ false ] ifFalse: [ true ]);
                        yourself);
                    add: (Label new
                        text: ((model at: #timeToEnd) asString);
                        alignment: #center;
                        verticalAlignment: #center;
                        row: 0;
                        column: 3;
                        fontSize: 14;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                add: (Slider new
                    margin: '10,4,10,10';
                    row: 2;
                    column: 0;
                    min: 0;
                    max: (((model at: #durationSeconds) <= 0) ifTrue: [ 1 ] ifFalse: [ model at: #durationSeconds ]);
                    value: (model at: #positionSeconds);
                    sliderKey: #videoPosition;
                    onChange: [ :v | dispatch value: #{ #type -> #videoSeek. #value -> v } ];
                    enabled: (((model at: #status) == #notReady) ifTrue: [ false ] ifFalse: [ true ]);
                    rowWeight: 0; yourself);
                yourself);
            yourself);
        yourself
]

CustomPositionBarPageApp >> videoTimes: model position: pos duration: dur [
    <protocol: 'mvu-lifecycle'>
    | p d next |
    p := (pos == nil) ifTrue: [ 0 ] ifFalse: [ pos truncated ].
    d := (dur == nil) ifTrue: [ 0 ] ifFalse: [ dur truncated ].
    next := model at: #positionSeconds putImmutable: p.
    next := next at: #durationSeconds putImmutable: d.
    next := next at: #position putImmutable: (self videoClock: p).
    ^ next at: #timeToEnd putImmutable: (self videoClock: d - p)
]

CustomPositionBarPageApp >> videoClock: secs [
    <protocol: 'mvu-lifecycle'>
    | s |
    s := (secs < 0) ifTrue: [ 0 ] ifFalse: [ secs ].
    ^ (self videoPad2: s // 3600) , ':' , (self videoPad2: (s // 60) \\ 60) , ':' , (self videoPad2: s \\ 60)
]

CustomPositionBarPageApp >> videoPad2: n [
    <protocol: 'mvu-lifecycle'>
    ^ (n < 10) ifTrue: [ '0' , n asString ] ifFalse: [ n asString ]
]

"Migrated from MAUI CustomTransportPage.xaml + CustomTransportPageViewModel"
SmalltalkMVUApp subclass: #CustomTransportPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CustomTransportPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> #notReady.
        #playState -> ''.
        #isDarkTheme -> false
    }
]

CustomTransportPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #switch_Toggled -> [
            model at: #isDarkTheme putImmutable: ((msg at: #value) == true)
        ].
        #videoStatus -> [
            model at: #status putImmutable: (msg at: #value)
        ].
        #playPauseButtonClicked -> [
            ((model at: #status) == #playing)
                ifTrue: [ model at: #playState putImmutable: #pause ]
                ifFalse: [ ((model at: #status) == #paused)
                    ifTrue: [ model at: #playState putImmutable: #play ]
                    ifFalse: [ model ] ]
        ].
        #stopButtonClicked -> [
            model at: #playState putImmutable: #stop
        ].
        #_ -> [ model ]
    }
]

CustomTransportPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #customTransport;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'VIDEO · PLAY, PAUSE, STOP';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Custom transport controls'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'AreTransportControlsEnabled is False, so these buttons call Play, Pause, and Stop. Data triggers swap Play for Pause.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (Overlay new
                    rowWeight: 1;
                    add: (Video new
                        source: 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4';
                        autoPlay: false;
                        transportControls: false;
                        playState: (model at: #playState);
                        onStatusChanged: [ :s | dispatch value: #{ #type -> #videoStatus. #value -> s } ];
                        yourself);
                    add: (Spinner new isRunning: (((model at: #status) == #notReady) ifTrue: [ true ] ifFalse: [ true ]); foregroundColor: '#FFFFFF'; visible: (((model at: #status) == #notReady) ifTrue: [ true ] ifFalse: [ false ]); yourself);
                yourself);
                add: (Grid new
                    columns: 2;
                    rows: 1;
                    columnWidths: '0.5*,0.5*';
                    rowHeights: '*';
                    spacing: 12;
                    padding: 16;
                    rowWeight: 0;
                    add: (Button new
                        text: (((model at: #status) == #playing) ifTrue: [ '⏸ Pause' ] ifFalse: [ '▶️ Play' ]);
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        pressedBackgroundColor: '{AppThemeBinding Light=#3E1DB0, Dark=#C2B3FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        minimumWidth: 48;
                        onTap: [ dispatch value: #playPauseButtonClicked ];
                        enabled: (((model at: #status) == #notReady) ifTrue: [ false ] ifFalse: [ true ]);
                        yourself);
                    add: (Button new
                        text: '⏹ Stop';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        pressedOpacity: 0.7;
                        row: 0;
                        column: 1;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        minimumWidth: 48;
                        onTap: [ dispatch value: #stopButtonClicked ];
                        enabled: (((model at: #status) == #notReady) ifTrue: [ false ] ifFalse: [ true ]);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #demoCount -> 7.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'SourceDemos' } #{ #name -> 'TransportDemos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'SourceDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Play a web video'. #description -> 'A Video control with a URL as its Source'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playWebVideo. #pageName -> 'PlayWebVideoPage' } #{ #title -> 'Select a web video'. #description -> 'Set Source when a CollectionView selection changes'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #selectWebVideo. #pageName -> 'SelectWebVideoPage' } #{ #title -> 'Bind to the Video control'. #description -> 'Bind Source to the selected item of a CollectionView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #bindToVideoPlayer. #pageName -> 'BindToVideoPlayerPage' } #{ #title -> 'Play a video resource'. #description -> 'A ResourceVideoSource for a file in Resources/Raw'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playVideoResource. #pageName -> 'PlayVideoResourcePage' } #{ #title -> 'Play a library video'. #description -> 'MediaPicker and a FileVideoSource'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playLibraryVideo. #pageName -> 'PlayLibraryVideoPage' } ) } #{ #name -> 'TransportDemos'. #count -> 2. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Custom transport controls'. #description -> 'Buttons that call Play, Pause, and Stop'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customTransport. #pageName -> 'CustomTransportPage' } #{ #title -> 'Custom position bar'. #description -> 'A PositionSlider bound to Position and Duration'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customPositionBar. #pageName -> 'CustomPositionBarPage' } ) } ).
        #groups -> #( #{ #name -> 'SourceDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Play a web video'. #description -> 'A Video control with a URL as its Source'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playWebVideo. #pageName -> 'PlayWebVideoPage' } #{ #title -> 'Select a web video'. #description -> 'Set Source when a CollectionView selection changes'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #selectWebVideo. #pageName -> 'SelectWebVideoPage' } #{ #title -> 'Bind to the Video control'. #description -> 'Bind Source to the selected item of a CollectionView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #bindToVideoPlayer. #pageName -> 'BindToVideoPlayerPage' } #{ #title -> 'Play a video resource'. #description -> 'A ResourceVideoSource for a file in Resources/Raw'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playVideoResource. #pageName -> 'PlayVideoResourcePage' } #{ #title -> 'Play a library video'. #description -> 'MediaPicker and a FileVideoSource'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playLibraryVideo. #pageName -> 'PlayLibraryVideoPage' } ) } #{ #name -> 'TransportDemos'. #count -> 2. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Custom transport controls'. #description -> 'Buttons that call Play, Pause, and Stop'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customTransport. #pageName -> 'CustomTransportPage' } #{ #title -> 'Custom position bar'. #description -> 'A PositionSlider bound to Position and Duration'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customPositionBar. #pageName -> 'CustomPositionBarPage' } ) } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

MainPageApp >> update: msg model: model [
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
        #searchDemos -> [
            | next |
            next := model at: #searchText putImmutable: (((msg at: #value) asString) trim).
            self applyDemoFilter: next
        ].
        #selectDemoFilter -> [
            | next |
            next := model at: #selectedFilter putImmutable: ((msg at: #value) asString).
            self applyDemoFilter: next
        ].
        #_ -> [ model ]
    }
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: '20,12,20,24';
            spacing: 10;
            add: (Card new
                padding: 0;
                margin: '0,0,0,10';
                cornerRadius: 28;
                backgroundBrushStart: '#4521C2';
                backgroundBrushMid: '#6E3FF3';
                backgroundBrushEnd: '#2563EB';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 0;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Overlay new
                    add: (Ellipse new width: 240; height: 240; fill: '#1AFFFFFF'; alignment: #end; verticalAlignment: #start; margin: '0,-110,-80,0'; yourself);
                    add: (Ellipse new width: 160; height: 160; fill: '#12FFFFFF'; alignment: #start; verticalAlignment: #end; margin: '-60,0,0,-90'; yourself);
                    add: (Grid new
                            columns: 2;
                            rows: 3;
                            columnWidths: '*,auto';
                            rowHeights: 'auto,auto,auto';
                            spacing: 4;
                            padding: '22,16,18,18';
                            add: (Card new
                                padding: '10,4';
                                cornerRadius: 10;
                                backgroundColor: '#26FFFFFF';
                                alignment: #start;
                                verticalAlignment: #center;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                add: (Label new
                                    text: '.NET MAUI HANDLERS';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 0.6;
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (Image new
                                source: 'dotnet_bot.png';
                                height: 64;
                                row: 0;
                                column: 1;
                                aspectFit;
                                yourself);
                            add: (Label new
                                text: 'Video player';
                                row: 1;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 28;
                                fontFamily: 'InterBold';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'A cross-platform Video control, with a handler that maps it to each platform''s native video player.';
                                row: 2;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '#E6FFFFFF';
                                yourself);
                            yourself);
                    yourself);
                    yourself);
                yourself);
            add: (Label new
                text: 'VIDEO SOURCES';
                margin: '4,0';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            add: (VerticalStack new
                spacing: 10;
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #playWebVideo } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Play a web video'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A Video control with a URL as its Source'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #selectWebVideo } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Select a web video'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Set Source when a CollectionView selection changes'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #bindToVideoPlayer } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Bind to the Video control'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Bind Source to the selected item of a CollectionView'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #playVideoResource } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Play a video resource'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A ResourceVideoSource for a file in Resources/Raw'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #playLibraryVideo } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Play a library video'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'MediaPicker and a FileVideoSource'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            add: (Label new
                text: 'TRANSPORT CONTROLS';
                margin: '4,14,4,0';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            add: (VerticalStack new
                spacing: 10;
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #customTransport } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Custom transport controls'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Buttons that call Play, Pause, and Stop'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #customPositionBar } ];
                add: (Grid new
                    columns: 3;
                    columnWidths: 'auto,*,auto';
                    spacing: 14;
                    add: (Card new
                        width: 44;
                        height: 44;
                        cornerRadius: 12;
                        padding: 0;
                        borderThickness: 0;
                        verticalAlignment: #center;
                        backgroundColor: '#0D9488';
                        add: (Label new text: '•'; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Custom position bar'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A PositionSlider bound to Position and Duration'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            yourself);
        yourself
]

MainPageApp >> applyDemoFilter: model [
    <protocol: 'mvu-lifecycle'>
    | q selected groups |
    q := (((model at: #searchText) asString) asLowercase).
    selected := (model at: #selectedFilter) asString.
    groups := (model at: #demoCatalog) inject: #( ) into: [ :acc :group |
        | demos |
        ((selected == 'All') or: [ selected == ((group at: #name) asString) ])
            ifTrue: [
                demos := (group at: #demos) select: [ :d |
                    (q size == 0) or: [
                        ((((d at: #title) asString) asLowercase) includesSubstring: q) or: [
                            ((((d at: #description) asString) asLowercase) includesSubstring: q) or: [
                                (((d at: #pageName) asString) asLowercase) includesSubstring: q
                            ]
                        ]
                    ]
                ].
                ((demos size) > 0)
                    ifTrue: [ acc addImmutable: (#{ #name -> (group at: #name). #count -> (demos size). #accent -> (group at: #accent). #demos -> demos }) ]
                    ifFalse: [ acc ]
            ]
            ifFalse: [ acc ]
    ].
    ^ model at: #groups putImmutable: groups
]

MainPageApp >> demoFilterChips: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (model at: #filterOptions) inject: (HorizontalStack new spacing: 8; yourself) into: [ :row :item |
        | selected |
        selected := (((item at: #name) asString) == ((model at: #selectedFilter) asString)).
        row add: (Card new
            padding: '18,0';
            cornerRadius: 22;
            height: 44;
            backgroundColor: (selected ifTrue: [ '{AppThemeBinding Light=#512BD4, Dark=#A893FF}' ] ifFalse: [ '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}' ]);
            borderColor: (selected ifTrue: [ '{AppThemeBinding Light=#512BD4, Dark=#A893FF}' ] ifFalse: [ '{AppThemeBinding Light=#E3E0EC, Dark=#353146}' ]);
            borderThickness: 1;
            onTap: [ dispatch value: #{ #type -> #selectDemoFilter. #value -> ((item at: #name) asString) } ];
            add: (Label new
                text: (item at: #name) asString;
                verticalAlignment: #center;
                fontSize: 14;
                fontFamily: 'InterMedium';
                color: (selected ifTrue: [ '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}' ] ifFalse: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ]);
                yourself);
            yourself)
    ]
]

MainPageApp >> demoGallery: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | groups |
    groups := model at: #groups.
    ((groups size) == 0) ifTrue: [
        ^ VerticalStack new
            padding: '24,48';
            spacing: 8;
            add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 40; alignment: #center; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
            add: (Label new text: 'No demos found'; fontSize: 17; fontFamily: 'InterSemiBold'; alignment: #center; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Try a different name or category.'; fontSize: 13; fontFamily: 'InterRegular'; alignment: #center; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself
    ].
    ^ groups inject: (VerticalStack new spacing: 0; yourself) into: [ :col :group |
        col add: (Grid new
            columns: 3;
            columnWidths: 'auto,*,auto';
            padding: '24,20,24,8';
            spacing: 10;
            add: (Ellipse new width: 8; height: 8; fill: ((group at: #accent) asString); verticalAlignment: #center; yourself);
            add: (Label new text: (((group at: #name) asString) asUppercase); column: 1; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; verticalAlignment: #center; yourself);
            add: (Label new text: ((group at: #count) asString); column: 2; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; verticalAlignment: #center; yourself);
            yourself).
        col := (group at: #demos) inject: col into: [ :stack :demo |
            stack add: (VerticalStack new
                spacing: 0;
                padding: '20,5';
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    onTap: [ dispatch value: #{ #type -> #pushPage. #value -> (demo at: #page) } ];
                    add: (Grid new
                        columns: 3;
                        columnWidths: 'auto,*,auto';
                        spacing: 14;
                        add: (Card new
                            width: 44;
                            height: 44;
                            cornerRadius: 12;
                            padding: 0;
                            borderThickness: 0;
                            verticalAlignment: #center;
                            backgroundColor: ((demo at: #accent) asString);
                            add: (Label new text: ((demo at: #glyph) asString); fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            column: 1;
                            verticalAlignment: #center;
                            add: (Label new text: ((demo at: #title) asString); fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            add: (Label new text: ((demo at: #description) asString); fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                        yourself);
                    yourself);
                yourself)
        ].
        col
    ]
]

"Migrated from MAUI PlayLibraryVideoPage.xaml + PlayLibraryVideoPageViewModel"
SmalltalkMVUApp subclass: #PlayLibraryVideoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PlayLibraryVideoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #source -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PlayLibraryVideoPageApp >> update: msg model: model [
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
        #mediaPicked -> [
            model at: #source putImmutable: (msg at: #value)
        ].
        #_ -> [ model ]
    }
]

PlayLibraryVideoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #playLibraryVideo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'VIDEO · FILEVIDEOSOURCE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Play library video'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Pick a video with MediaPicker. Its path becomes a FileVideoSource for the Video control.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (Overlay new
                    rowWeight: 1;
                    add: (Video new source: (model at: #source) asString; yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        padding: 24;
                        backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        visible: (((model at: #source) asString isEmpty) ifTrue: [ true ] ifFalse: [ false ]);
                        add: (VerticalStack new
                            spacing: 8;
                            verticalAlignment: #center;
                            add: (Card new
                                margin: '0,0,0,8';
                                cornerRadius: 32;
                                width: 64;
                                height: 64;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                alignment: #center;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 32;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Pick a video from your library';
                                alignment: #center;
                                fontSize: 17;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new
                                text: 'It plays here, with the platform''s transport controls.';
                                alignment: #center;
                                fontSize: 13;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            yourself);
                        yourself);
                yourself);
                add: (Button new
                    text: 'Show Video Library';
                    padding: '20,12';
                    margin: 16;
                    cornerRadius: 14;
                    minHeight: 48;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    pressedBackgroundColor: '{AppThemeBinding Light=#3E1DB0, Dark=#C2B3FF}';
                    row: 1;
                    column: 0;
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    alignment: #stretch;
                    disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                    disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                    minimumWidth: 48;
                    pickMedia: #video;
                    onMediaPicked: [ :path | dispatch value: #{ #type -> #mediaPicked. #value -> path } ];
                    rowWeight: 0; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PlayVideoResourcePage.xaml + PlayVideoResourcePageViewModel"
SmalltalkMVUApp subclass: #PlayVideoResourcePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PlayVideoResourcePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PlayVideoResourcePageApp >> update: msg model: model [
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

PlayVideoResourcePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #playVideoResource;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'VIDEO · RESOURCEVIDEOSOURCE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Play video resource'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The video is a MauiAsset in Resources/Raw, so it plays right away. IsLooping restarts it at the end.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (Video new source: 'AppleVideo.mp4'; isLooping: true; yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
            row: 2;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 0;
            add: (Label new text: 'Each platform plays its own file: AndroidVideo.mp4, AppleVideo.mp4, or WindowsVideo.mp4.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        yourself
]

"Migrated from MAUI PlayWebVideoPage.xaml + PlayWebVideoPageViewModel"
SmalltalkMVUApp subclass: #PlayWebVideoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PlayWebVideoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PlayWebVideoPageApp >> update: msg model: model [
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

PlayWebVideoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #playWebVideo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'VIDEO · URIVIDEOSOURCE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Play web video'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The Source is a URL. The video starts playing once enough of it has downloaded.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (Video new source: 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4'; yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
            row: 2;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 0;
            add: (Label new text: 'Tap the video to show the platform''s transport controls.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        yourself
]

"Migrated from MAUI SelectWebVideoPage.xaml + SelectWebVideoPageViewModel"
SmalltalkMVUApp subclass: #SelectWebVideoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SelectWebVideoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #source -> ''.
        #items -> #( #{ #value -> 'Elephant''s Dream'. #videoSource -> 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4' } #{ #value -> 'Big Buck Bunny'. #videoSource -> 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4' } #{ #value -> 'Sintel'. #videoSource -> 'https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SelectWebVideoPageApp >> update: msg model: model [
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
        #collectionViewSelectionChanged -> [
            model at: #source putImmutable: ((msg at: #value) at: #videoSource)
        ].
        #_ -> [ model ]
    }
]

SelectWebVideoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
        pageKey: #selectWebVideo;
        columns: 1;
        rows: 3;
        columnWidths: '*';
        rowHeights: 'auto,3*,2*';
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'VIDEO · URIVIDEOSOURCE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Select web video'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Tap a movie. The SelectionChanged handler sets the Video control''s Source.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (Overlay new
                    add: (Video new source: (model at: #source) asString; yourself);
                    add: (Card new
                        padding: '14,8';
                        cornerRadius: 20;
                        backgroundColor: '#CC1D1B27';
                        alignment: #center;
                        verticalAlignment: #center;
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        add: (HorizontalStack new
                            spacing: 8;
                            add: (Label new
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 20;
                                fontFamily: 'MaterialIcons';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'Choose a movie below';
                                verticalAlignment: #center;
                                fontSize: 14;
                                fontFamily: 'InterMedium';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        visible: (((model at: #source) asString isEmpty) ifTrue: [ true ] ifFalse: [ false ]);
                        yourself);
                yourself);
                yourself);
            yourself);
        add: (ScrollView new
            add: (VerticalStack new
                spacing: 0;
                add: (self itemRows: (model at: #items) dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

SelectWebVideoPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

SelectWebVideoPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
                padding: '12,10';
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            cornerRadius: 12;
                            width: 40;
                            height: 40;
                            backgroundColor: '#0D9488';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 20;
                                fontFamily: 'MaterialIcons';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            add: (Label new text: (item at: #value) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            add: (Label new text: 'Blender open movie · archive.org'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);                        yourself);
                    yourself);
                onTap: [ dispatch value: #{ #type -> #collectionViewSelectionChanged. #value -> item } ]; yourself
]

"NavigationPage PushAsync / PopAsync — VideoDemosApp."
SmalltalkMVUApp subclass: #VideoDemosApp
    instanceVariableNames: ''
    classVariableNames: ''.

VideoDemosApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #main).
        #navTransition -> #none.
        #age -> ''.
        #country -> ''.
        #initials -> ''.
        #name -> ''.
        #occupation -> ''.
        #isDarkTheme -> false.
        #source -> false.
        #videoSource -> ''.
        #items -> #( #{ #displayName -> 'Elephant''s Dream'. #videoSource -> 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4' } #{ #displayName -> 'Big Buck Bunny'. #videoSource -> 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4' } #{ #displayName -> 'Sintel'. #videoSource -> 'https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4' } ).
        #status -> 'Light theme'.
        #displayName -> ''.
        #playState -> ''.
        #positionSeconds -> 0.
        #durationSeconds -> 0.
        #position -> '00:00:00'.
        #timeToEnd -> '00:00:00'.
        #seekTo -> -1.
        #demoCount -> 7.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'SourceDemos' } #{ #name -> 'TransportDemos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'SourceDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Play a web video'. #description -> 'A Video control with a URL as its Source'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playWebVideo. #pageName -> 'PlayWebVideoPage' } #{ #title -> 'Select a web video'. #description -> 'Set Source when a CollectionView selection changes'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #selectWebVideo. #pageName -> 'SelectWebVideoPage' } #{ #title -> 'Bind to the Video control'. #description -> 'Bind Source to the selected item of a CollectionView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #bindToVideoPlayer. #pageName -> 'BindToVideoPlayerPage' } #{ #title -> 'Play a video resource'. #description -> 'A ResourceVideoSource for a file in Resources/Raw'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playVideoResource. #pageName -> 'PlayVideoResourcePage' } #{ #title -> 'Play a library video'. #description -> 'MediaPicker and a FileVideoSource'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playLibraryVideo. #pageName -> 'PlayLibraryVideoPage' } ) } #{ #name -> 'TransportDemos'. #count -> 2. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Custom transport controls'. #description -> 'Buttons that call Play, Pause, and Stop'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customTransport. #pageName -> 'CustomTransportPage' } #{ #title -> 'Custom position bar'. #description -> 'A PositionSlider bound to Position and Duration'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customPositionBar. #pageName -> 'CustomPositionBarPage' } ) } ).
        #groups -> #( #{ #name -> 'SourceDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Play a web video'. #description -> 'A Video control with a URL as its Source'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playWebVideo. #pageName -> 'PlayWebVideoPage' } #{ #title -> 'Select a web video'. #description -> 'Set Source when a CollectionView selection changes'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #selectWebVideo. #pageName -> 'SelectWebVideoPage' } #{ #title -> 'Bind to the Video control'. #description -> 'Bind Source to the selected item of a CollectionView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #bindToVideoPlayer. #pageName -> 'BindToVideoPlayerPage' } #{ #title -> 'Play a video resource'. #description -> 'A ResourceVideoSource for a file in Resources/Raw'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playVideoResource. #pageName -> 'PlayVideoResourcePage' } #{ #title -> 'Play a library video'. #description -> 'MediaPicker and a FileVideoSource'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'SourceDemos'. #page -> #playLibraryVideo. #pageName -> 'PlayLibraryVideoPage' } ) } #{ #name -> 'TransportDemos'. #count -> 2. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Custom transport controls'. #description -> 'Buttons that call Play, Pause, and Stop'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customTransport. #pageName -> 'CustomTransportPage' } #{ #title -> 'Custom position bar'. #description -> 'A PositionSlider bound to Position and Duration'. #glyph -> '•'. #accent -> '#EC4899'. #category -> 'TransportDemos'. #page -> #customPositionBar. #pageName -> 'CustomPositionBarPage' } ) } ).
        #value -> ''.
        #navReady -> true
    }
]

VideoDemosApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack page next |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ msgType match: #{
        #navigateButtonClicked -> [
            ((page asString) = 'main')
                ifTrue: [
                    next := model.
                    next := next at: #age putImmutable: '30'.
                    next := next at: #country putImmutable: 'USA'.
                    next := next at: #initials putImmutable: 'JD'.
                    next := next at: #name putImmutable: 'Jane Doe'.
                    next := next at: #occupation putImmutable: 'Developer'.
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #bindToVideoPlayer))
                ]
                ifFalse: [
                    (stack size > 1)
                        ifTrue: [
                            NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                        ]
                        ifFalse: [ model ]
                ]
        ].
        #pop -> [
            (stack size > 1)
                ifTrue: [
                    NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                ]
                ifFalse: [ model ]
        ].
        #pushPage -> [
            | dest next |
            dest := msg at: #value.
            next := model.
            next := (dest asString) match: #{
                #bindToVideoPlayer -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( #{ #displayName -> 'Elephant''s Dream'. #videoSource -> 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4' } #{ #displayName -> 'Big Buck Bunny'. #videoSource -> 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4' } #{ #displayName -> 'Sintel'. #videoSource -> 'https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4' } ).
                    seeded
                ].
                #customPositionBar -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #positionSeconds putImmutable: 0.
                    seeded := seeded at: #durationSeconds putImmutable: 0.
                    seeded := seeded at: #position putImmutable: '00:00:00'.
                    seeded := seeded at: #timeToEnd putImmutable: '00:00:00'.
                    seeded := seeded at: #seekTo putImmutable: -1.
                    seeded
                ].
                #selectWebVideo -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( #{ #value -> 'Elephant''s Dream'. #videoSource -> 'https://archive.org/download/ElephantsDream/ed_hd_512kb.mp4' } #{ #value -> 'Big Buck Bunny'. #videoSource -> 'https://archive.org/download/BigBuckBunny_328/BigBuckBunny_512kb.mp4' } #{ #value -> 'Sintel'. #videoSource -> 'https://archive.org/download/Sintel/sintel-2048-stereo_512kb.mp4' } ).
                    seeded
                ].
                #_ -> [ next ]
            }.
            next := next at: #stack putImmutable: (stack addImmutable: dest).
            NavStackChrome withNav: #push model: next
        ].
        #_ -> [ self forwardPage: page msg: msg model: model ]
    }
]

VideoDemosApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #bindToVideoPlayer -> [ BindToVideoPlayerPageApp new view: model dispatch: dispatch ].
        #customPositionBar -> [ CustomPositionBarPageApp new view: model dispatch: dispatch ].
        #customTransport -> [ CustomTransportPageApp new view: model dispatch: dispatch ].
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #playLibraryVideo -> [ PlayLibraryVideoPageApp new view: model dispatch: dispatch ].
        #playVideoResource -> [ PlayVideoResourcePageApp new view: model dispatch: dispatch ].
        #playWebVideo -> [ PlayWebVideoPageApp new view: model dispatch: dispatch ].
        #selectWebVideo -> [ SelectWebVideoPageApp new view: model dispatch: dispatch ].
        #_ -> [ BindToVideoPlayerPageApp new view: model dispatch: dispatch ]
    }.
    ^ DockPanel new
        spacing: 0;
        fillHeight: true;
        pageKey: page;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

VideoDemosApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page title |
    stack := model at: #stack.
    page := stack at: (stack size).
    (self hidesNavBar: page)
        ifTrue: [ ^ VerticalStack new spacing: 0; yourself ].
    title := Label new
        text: (self pageTitle: page);
        fontSize: 17;
        fontFamily: 'InterSemiBold';
        color: '#17151F';
        alignment: #center;
        yourself.
    (stack size > 1)
        ifTrue: [
            ^ DockPanel new
                horizontalSpacing: 0;
                verticalSpacing: 0;
                backgroundColor: '#F6F5FA';
                add: (Label new
                    text: '‹';
                    fontSize: 32;
                    color: '#17151F';
                    width: 44;
                    alignment: #center;
                    dock: #left;
                    onTap: [ dispatch value: #pop ];
                    yourself);
                add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
                add: title;
                yourself
        ]
        ifFalse: [
            ^ DockPanel new
                horizontalSpacing: 0;
                verticalSpacing: 0;
                backgroundColor: '#F6F5FA';
                add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
                add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
                add: title;
                yourself
        ]
]

VideoDemosApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ true ].
    ^ false
]

VideoDemosApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'bindToVideoPlayer') ifTrue: [ ^ 'Bind to Video control' ].
    (name = 'customPositionBar') ifTrue: [ ^ 'Custom position bar' ].
    (name = 'customTransport') ifTrue: [ ^ 'Custom transport controls' ].
    (name = 'main') ifTrue: [ ^ 'VideoPlayer demos' ].
    (name = 'playLibraryVideo') ifTrue: [ ^ 'Play library video' ].
    (name = 'playVideoResource') ifTrue: [ ^ 'Play video resource' ].
    (name = 'playWebVideo') ifTrue: [ ^ 'Play web video' ].
    (name = 'selectWebVideo') ifTrue: [ ^ 'Select web video' ].
    ^ name
]
VideoDemosApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #bindToVideoPlayer -> [ BindToVideoPlayerPageApp new update: msg model: model ].
        #customPositionBar -> [ CustomPositionBarPageApp new update: msg model: model ].
        #customTransport -> [ CustomTransportPageApp new update: msg model: model ].
        #main -> [ MainPageApp new update: msg model: model ].
        #playLibraryVideo -> [ PlayLibraryVideoPageApp new update: msg model: model ].
        #playVideoResource -> [ PlayVideoResourcePageApp new update: msg model: model ].
        #playWebVideo -> [ PlayWebVideoPageApp new update: msg model: model ].
        #selectWebVideo -> [ SelectWebVideoPageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

