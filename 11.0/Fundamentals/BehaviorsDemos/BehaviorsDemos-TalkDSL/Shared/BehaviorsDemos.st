"Migrated from MAUI AttachedNumericValidationPage.xaml + AttachedNumericValidationPageViewModel"
SmalltalkMVUApp subclass: #AttachedNumericValidationPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AttachedNumericValidationPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #numberText -> ''.
        #isValid -> true.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

AttachedNumericValidationPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #numberChanged -> [
            | text n next |
            text := ((msg at: #value) == nil) ifTrue: [ '' ] ifFalse: [ (msg at: #value) asString ].
            n := text tryParseFloat.
            next := model at: #numberText putImmutable: text.
            next at: #isValid putImmutable: ((n == nil) not)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

AttachedNumericValidationPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'Attached behavior · XAML';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Attached behavior'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: 'Setting the AttachBehavior attached property hooks up TextChanged. Type a number, then a letter: the text turns red.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (Label new text: 'Red when the number isn''t valid'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                add: (TextField new
                    text: (model at: #numberText) asString;
                    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                    placeholder: 'Enter a System.Double';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    foregroundColor: (((model at: #isValid) == true) ifTrue: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ] ifFalse: [ '#FF0000' ]);
                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                    onChange: [ :val | dispatch value: #{ #type -> #numberChanged. #value -> val } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EventToCommandBehaviorPage.xaml + HomePageViewModel"
SmalltalkMVUApp subclass: #EventToCommandBehaviorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EventToCommandBehaviorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #names -> #( 'Steve' 'John' 'Tom' 'Lucas' 'Tariq' 'Jane' ).
        #people -> #(
            #{ #name -> 'Steve'. #age -> 21 }
            #{ #name -> 'John'. #age -> 37 }
            #{ #name -> 'Tom'. #age -> 42 }
            #{ #name -> 'Lucas'. #age -> 29 }
            #{ #name -> 'Tariq'. #age -> 39 }
            #{ #name -> 'Jane'. #age -> 30 }
        ).
        #selectedName -> ''.
        #selectedItemText -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

EventToCommandBehaviorPageApp >> personNamed: name in: people [
    | found |
    found := people select: [ :p | (p at: #name) = name ].
    (found size = 0) ifTrue: [ ^ nil ].
    ^ found at: 1
]

EventToCommandBehaviorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #outputAge -> [
            | name person next |
            name := (msg at: #value) asString.
            person := self personNamed: name in: (model at: #people).
            (person == nil) ifTrue: [ ^ model ].
            next := model at: #selectedName putImmutable: name.
            next at: #selectedItemText putImmutable: (name , ' is ' , ((person at: #age) asString) , ' years old.')
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

EventToCommandBehaviorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'EventToCommandBehavior · XAML';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Event to command'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: 'The behavior turns the CollectionView''s SelectionChanged event into a call to OutputAgeCommand. Select a person.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (ListView new items: (model at: #names); selectedItem: (model at: #selectedName); spacing: 8; onSelect: [ :item | dispatch value: #{ #type -> #outputAge. #value -> item asString } ]; rowWeight: 1; yourself);
                add: (Label new
                    text: (((model at: #selectedItemText) asString = '') ifTrue: [ 'Nobody selected yet' ] ifFalse: [ (model at: #selectedItemText) asString ]);
                    padding: '20,16';
                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                    fontSize: 17;
                    fontFamily: 'InterSemiBold';
                    color: '#1C1C1E';
                   ; rowWeight: 0; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #BehaviorsDemosApp
    instanceVariableNames: ''
    classVariableNames: ''.

BehaviorsDemosApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #navigateTo -> ''.
        #drillModel -> nil.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BehaviorsDemosApp >> update: msg model: model [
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
        #_ -> [ model ]
    }
]

BehaviorsDemosApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (((model at: #navigateTo) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #navigateTo) asString ]) size > 0 ifTrue: [
        self drillView: (model at: #navigateTo) asString model: model dispatch: dispatch
    ] ifFalse: [
        ScrollView new
                userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                add: (VerticalStack new
                    padding: '20,12,20,24';
                    spacing: 10;
                    add: (Card new
                        padding: 0;
                        margin: '0,0,0,10';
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
                                        padding: '10,4';
                                        cornerRadius: 10;
                                        backgroundColor: '#26FFFFFF';
                                        alignment: #start;
                                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                        borderThickness: 0;
                                        add: (Label new
                                            text: '.NET MAUI FUNDAMENTALS';
                                            fontSize: 12;
                                            fontFamily: 'InterSemiBold';
                                            characterSpacing: 0.6;
                                            color: '#FFFFFF';
                                            yourself);
                                        yourself);
                                    add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; yourself);
                                    yourself);
                                add: (Label new text: 'Behaviors'; fontSize: 28; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                                add: (Label new text: 'Add functionality to controls without subclassing them.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#E6FFFFFF'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Label new
                        text: 'Attached behaviors';
                        margin: '4,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (self demoCardTitle: 'Attached behavior' description: 'A static class with an attached property' route: 'Attached behavior' hasCode: true dispatch: dispatch);
                    add: (Label new
                        text: '.NET MAUI behaviors';
                        margin: '4,10,4,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (self demoCardTitle: 'Numeric validation' description: 'A Behavior<Entry> subclass' route: 'Numeric validation' hasCode: true dispatch: dispatch);
                    add: (self demoCardTitle: 'Behavior in a style' description: 'A Style attaches the behavior with an attached property' route: 'Behavior in a style' hasCode: true dispatch: dispatch);
                    add: (self demoCardTitle: 'Event to command' description: 'Runs a command when the SelectionChanged event fires' route: 'Event to command' hasCode: true dispatch: dispatch);
                    add: (Label new
                        text: 'Platform behaviors';
                        margin: '4,10,4,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (self demoCardTitle: 'Platform behavior' description: 'A PlatformBehavior<Image> that tints the native image view' route: 'Platform behavior' hasCode: false dispatch: dispatch);
                    yourself);
                yourself
    ]
]

BehaviorsDemosApp >> demoCardTitle: title description: blurb route: route hasCode: hasCode dispatch: dispatch [
    | actions |
    actions := HorizontalStack new
        spacing: 8;
        add: (Button new
            text: 'XAML';
            padding: '14,8';
            cornerRadius: 22;
            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
            foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
            fontFamily: 'InterSemiBold';
            fontSize: 14;
            onTap: [ dispatch value: #{ #type -> #openDrill. #value -> route } ];
            yourself);
        yourself.
    (hasCode == true) ifTrue: [
        actions add: (Button new
            text: 'C#';
            padding: '14,8';
            cornerRadius: 22;
            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
            foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
            fontFamily: 'InterSemiBold';
            fontSize: 14;
            onTap: [ dispatch value: #{ #type -> #openDrill. #value -> route } ];
            yourself)
    ].
    ^ Card new
        padding: 16;
        cornerRadius: 18;
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        add: (VerticalStack new
            spacing: 12;
            add: (VerticalStack new
                spacing: 2;
                add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: blurb; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: actions;
            yourself);
        yourself
]

BehaviorsDemosApp >> drillClassFor: name [
    <protocol: 'ui-views'>
    ^ name asString match: #{
        'Attached behavior' -> [ AttachedNumericValidationPageApp ].
        'Numeric validation' -> [ NumericValidationPageApp ].
        'Behavior in a style' -> [ NumericValidationStylePageApp ].
        'Event to command' -> [ EventToCommandBehaviorPageApp ].
        'Platform behavior' -> [ PlatformBehaviorPageApp ].
        #_ -> [ nil ]
    }
]

BehaviorsDemosApp >> openDrill: name status: statusText model: model [
    <protocol: 'mvu-lifecycle'>
    | page next |
    page := self drillClassFor: name.
    next := model at: #status putImmutable: statusText.
    next := next at: #navigateTo putImmutable: name.
    (page == nil) ifTrue: [ ^ next at: #drillModel putImmutable: nil ].
    ^ next at: #drillModel putImmutable: (page new init)
]

BehaviorsDemosApp >> forwardDrillMsg: inner model: model [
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

BehaviorsDemosApp >> drillView: name model: model dispatch: dispatch [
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

"Migrated from MAUI NumericValidationPage.xaml + NumericValidationPageViewModel"
SmalltalkMVUApp subclass: #NumericValidationPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

NumericValidationPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #numberText -> ''.
        #isValid -> true.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

NumericValidationPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #numberChanged -> [
            | text n next |
            text := ((msg at: #value) == nil) ifTrue: [ '' ] ifFalse: [ (msg at: #value) asString ].
            n := text tryParseFloat.
            next := model at: #numberText putImmutable: text.
            next at: #isValid putImmutable: ((n == nil) not)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

NumericValidationPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'Behavior<T> · XAML';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Numeric validation'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: 'A NumericValidationBehavior in the Entry''s Behaviors collection checks every change. Type a number, then a letter: the text turns red.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (Label new text: 'Red when the number isn''t valid'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                add: (TextField new
                    text: (model at: #numberText) asString;
                    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                    placeholder: 'Enter a System.Double';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    foregroundColor: (((model at: #isValid) == true) ifTrue: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ] ifFalse: [ '#FF0000' ]);
                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                    onChange: [ :val | dispatch value: #{ #type -> #numberChanged. #value -> val } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI NumericValidationStylePage.xaml + NumericValidationStylePageViewModel"
SmalltalkMVUApp subclass: #NumericValidationStylePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

NumericValidationStylePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #numberText -> ''.
        #isValid -> true.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

NumericValidationStylePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #numberChanged -> [
            | text n next |
            text := ((msg at: #value) == nil) ifTrue: [ '' ] ifFalse: [ (msg at: #value) asString ].
            n := text tryParseFloat.
            next := model at: #numberText putImmutable: text.
            next at: #isValid putImmutable: ((n == nil) not)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

NumericValidationStylePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'Behavior<T> + Style · XAML';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Behavior in a style'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: 'The NumericValidationStyle style sets an attached property that adds the behavior. Type a number, then a letter: the text turns red.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (Label new text: 'Red when the number isn''t valid'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                add: (TextField new
                    text: (model at: #numberText) asString;
                    placeholder: 'Enter a System.Double';
                    foregroundColor: (((model at: #isValid) == true) ifTrue: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ] ifFalse: [ '#FF0000' ]);
                    onChange: [ :val | dispatch value: #{ #type -> #numberChanged. #value -> val } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PlatformBehaviorPage.xaml + PlatformBehaviorPageViewModel"
SmalltalkMVUApp subclass: #PlatformBehaviorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PlatformBehaviorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

PlatformBehaviorPageApp >> update: msg model: model [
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

PlatformBehaviorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'PlatformBehavior';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Platform behavior'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: 'TintColorBehavior tints the native image view on Android, iOS, and Mac Catalyst, so the whole image turns rose.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Image new source: 'dotnet_bot.png'; height: 200; alignment: #center; tintColor: '#F43F5E'; yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 14;
                    add: (Image new source: 'dotnet_bot.png'; height: 40; alignment: #center; yourself);
                    add: (Label new
                        text: 'Without the behavior, the image keeps its colors. On Windows the behavior does nothing.';
                        alignment: #center;
                        fontSize: 14;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
