"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #BugSweeperApp
    instanceVariableNames: ''
    classVariableNames: ''.

BugSweeperApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #flaggedTileCount -> 0.
        #bugCount -> 10.
        #timeText -> '0:00'.
        #boardGeneration -> 0.
        #gameRibbon -> ''.
        #showPlayAgain -> false.
        #isGameInProgress -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BugSweeperApp >> update: msg model: model [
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
        #boardFlagged -> [
            model at: #flaggedTileCount putImmutable: (msg at: #value)
        ].
        #boardStarted -> [
            | next |
            next := model at: #isGameInProgress putImmutable: true.
            next := next at: #gameRibbon putImmutable: ''.
            next := next at: #showPlayAgain putImmutable: false.
            next withCmd: (Cmd delay: 1000 key: #bugTimer msg: #{ #type -> #sampleMsg. #msg -> #boardTick })
        ].
        #boardTick -> [
            | next sec |
            ((model at: #isGameInProgress) == true) ifFalse: [ ^ model ].
            sec := ((model at: #timeText) asString bugTimerNextSecond).
            next := model at: #timeText putImmutable: sec.
            next withCmd: (Cmd delay: 1000 key: #bugTimer msg: #{ #type -> #sampleMsg. #msg -> #boardTick })
        ].
        #boardEnded -> [
            | next won |
            won := (msg at: #value) == true.
            next := model at: #isGameInProgress putImmutable: false.
            next := next at: #gameRibbon putImmutable: (won ifTrue: [ 'congrats' ] ifFalse: [ 'consolation' ]).
            next := next at: #showPlayAgain putImmutable: false.
            won ifTrue: [
                ^ next withCmd: (Cmd batch: #(
                    (Cmd animate: #congratsRibbon)
                    (Cmd delay: 1200 key: #bugEndPlay msg: #{ #type -> #sampleMsg. #msg -> #boardEndShowPlay })
                ))
            ].
            next withCmd: (Cmd batch: #(
                (Cmd animate: #consolationRibbon)
                (Cmd delay: 5000 key: #bugEndPlay msg: #{ #type -> #sampleMsg. #msg -> #boardEndShowPlay })
            ))
        ].
        #boardEndShowPlay -> [
            | next |
            next := model at: #showPlayAgain putImmutable: true.
            next withCmd: (Cmd animate: #playAgainBtn)
        ].
        #playAgainButtonClicked -> [
            | next gen |
            gen := ((model at: #boardGeneration) asString asInteger) + 1.
            next := model at: #boardGeneration putImmutable: gen.
            next := next at: #flaggedTileCount putImmutable: 0.
            next := next at: #timeText putImmutable: '0:00'.
            next := next at: #gameRibbon putImmutable: ''.
            next := next at: #showPlayAgain putImmutable: false.
            next at: #isGameInProgress putImmutable: false
        ].
        #sampleMsg -> [
    | inner |
    "Unwrap AppShell / Cmd delay envelopes. putImmutable keeps catalog fill non-hollow."
    inner := msg at: #msg.
    (inner == nil) ifTrue: [ ^ model at: #status putImmutable: (model at: #status) ].
    self update: inner model: model
].
        #_ -> [ model ]
    }
]

BugSweeperApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 14;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (HorizontalStack new
            spacing: 10;
            alignment: #center;
            add: (Image new source: 'ladybug.png'; width: 40; height: 40; yourself);
            add: (Label new text: 'BugSweeper'; alignment: #center; fontSize: 34; color: '#1C1C1E'; yourself);
            yourself);
        add: (VerticalStack new
            spacing: 2;
            alignment: #center;
            add: (Label new text: 'Tap to flag or unflag a potential bug.'; alignment: #center; fontSize: 14; color: '{AppThemeBinding Light=#516A47, Dark=#A9BF9E}'; yourself);
            add: (Label new text: 'Double-tap if you''re sure it''s not a bug.'; alignment: #center; fontSize: 14; color: '{AppThemeBinding Light=#516A47, Dark=#A9BF9E}'; yourself);
            add: (Label new text: 'The first double-tap is always safe!'; alignment: #center; fontSize: 14; color: '{AppThemeBinding Light=#1E3518, Dark=#EAF4E0}'; yourself);
            yourself);
        add: (HorizontalStack new
            spacing: 10;
            alignment: #center;
            add: (Card new
                padding: '12,6,16,6';
                cornerRadius: 20;
                height: 40;
                backgroundColor: '{AppThemeBinding Light=#B3FFFFFF, Dark=#1AFFFFFF}';
                borderThickness: 0;
                add: (HorizontalStack new
                    spacing: 8;
                    add: (Image new source: 'flag.png'; width: 24; height: 24; yourself);
                    add: (Label new text: (((model at: #flaggedTileCount) asString) , ' / ' , ((model at: #bugCount) asString) , ' bugs'); alignment: #center; fontSize: 19; color: '#1C1C1E'; yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '12,6,16,6';
                cornerRadius: 20;
                height: 40;
                backgroundColor: '{AppThemeBinding Light=#B3FFFFFF, Dark=#1AFFFFFF}';
                borderThickness: 0;
                add: (HorizontalStack new
                    spacing: 8;
                    add: (Image new source: 'stopwatch.png'; width: 24; height: 24; yourself);
                    add: (Label new text: (model at: #timeText) asString; alignment: #center; fontSize: 19; color: '#1C1C1E'; yourself);
                    yourself);
                yourself);
            yourself);
        add: (VerticalStack new
            spacing: 8;
            add: (Overlay new
            add: (Card new
                    padding: 7;
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#9C6B3F, Dark=#5C3D25}';
                    borderThickness: 0;
                    add: (Card new
                        padding: 0;
                        cornerRadius: 13;
                        borderThickness: 0;
                        add: (BugBoard new
                rows: 9;
                cols: 9;
                bugs: 10;
                boardKey: #board;
                boardGeneration: (model at: #boardGeneration);
                height: 360;
                onFlagged: [ :n | dispatch value: #{ #type -> #boardFlagged. #value -> n } ];
                onStarted: [ dispatch value: #boardStarted ];
                onEnded: [ :won | dispatch value: #{ #type -> #boardEnded. #value -> won } ];
                yourself);
                        yourself);
                    yourself);
            add: (HorizontalStack new
                    padding: '10,2';
                    margin: '0,0,0,110';
                    backgroundColor: '{AppThemeBinding Light=#D93A2B, Dark=#FF6F5E}';
                    alignment: #center;
                    visible: (((model at: #gameRibbon) asString) = 'congrats');
                    animationKey: #congratsRibbon;
                    animate: #{ #kind -> #parallel. #anims -> #( #{ #kind -> #scaleTo. #from -> 0. #to -> 1.8. #ms -> 1000. #easing -> 'CubicOut' } #{ #kind -> #rotateTo. #from -> 0. #to -> 1080. #ms -> 1000. #easing -> 'CubicOut' } ) };
                    add: (Label new text: 'C'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'O'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'N'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'G'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'R'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'A'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'T'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'U'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'L'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'A'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'T'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'I'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'O'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'N'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'S'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: '!'; fontSize: 22; color: #white; yourself);
                    yourself);
            add: (HorizontalStack new
                    padding: '10,2';
                    margin: '0,0,0,110';
                    backgroundColor: '{AppThemeBinding Light=#D93A2B, Dark=#FF6F5E}';
                    alignment: #center;
                    visible: (((model at: #gameRibbon) asString) = 'consolation');
                    animationKey: #consolationRibbon;
                    animate: #{ #kind -> #scaleTo. #from -> 0. #to -> 2.0. #ms -> 5000. #easing -> 'Linear' };
                    add: (Label new text: 'T'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'O'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'O'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: ''; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'B'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'A'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: 'D'; fontSize: 22; color: #white; yourself);
                    add: (Label new text: '!'; fontSize: 22; color: #white; yourself);
                    yourself);
            add: (Button new
                    text: 'Play another game?';
                    margin: '0,110,0,0';
                    cornerRadius: 22;
                    height: 44;
                    backgroundColor: #white;
                    alignment: #center;
                    visible: ((model at: #showPlayAgain) == true);
                    padding: '20,0';
                    animationKey: #playAgainBtn;
                    animate: #{ #kind -> #scaleTo. #from -> 0. #to -> 2.2. #ms -> 1000. #easing -> 'SpringOut' };
                    fontSize: 16;
                    foregroundColor: '#1E3518';
                    onTap: [ dispatch value: #playAgainButtonClicked ];
                    yourself);
            yourself);
            yourself);
        add: (HorizontalStack new
            spacing: 8;
            alignment: #center;
            add: (Image new source: 'dotnet_bot.png'; height: 24; yourself);
            add: (Label new text: 'Made with .NET MAUI'; alignment: #center; fontSize: 14; color: '{AppThemeBinding Light=#516A47, Dark=#A9BF9E}'; yourself);
            yourself);
        yourself
]
