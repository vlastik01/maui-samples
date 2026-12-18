"Migrated from MAUI AdaptiveTriggerDemoPage.xaml + AdaptiveTriggerDemoPageViewModel"
SmalltalkMVUApp subclass: #AdaptiveTriggerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AdaptiveTriggerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

AdaptiveTriggerDemoPageApp >> update: msg model: model [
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

AdaptiveTriggerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #adaptiveTriggerDemo;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'ADAPTIVETRIGGER';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Adaptive trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'When the window is at least 800 wide, an AdaptiveTrigger switches this StackLayout of four Labels to horizontal.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (ResponsiveStack new
                    breakpoint: 800;
                    margin: 20;
                    spacing: 8;
                    add: (Label new
                        text: 'Label 1';
                        padding: '14,10';
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        yourself);
                    add: (Label new
                        text: 'Label 2';
                        padding: '14,10';
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        yourself);
                    add: (Label new
                        text: 'Label 3';
                        padding: '14,10';
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        yourself);
                    add: (Label new
                        text: 'Label 4';
                        padding: '14,10';
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new text: ('Window width: ' , ((Screen width rounded) asString) , ((Screen width >= 800) ifTrue: [ ' (horizontal)' ] ifFalse: [ ' (vertical)' ])); fontSize: 14; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Label new text: 'Rotate the device to landscape, or resize the window on Windows or Mac, to cross the 800 threshold.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI CompareStateTriggerDemoPage.xaml + CompareStateTriggerDemoPageViewModel"
SmalltalkMVUApp subclass: #CompareStateTriggerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CompareStateTriggerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isChecked -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

CompareStateTriggerDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsChecked -> [
            model at: #isChecked putImmutable: (msg at: #value)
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

CompareStateTriggerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #compareStateTriggerDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COMPARESTATETRIGGER';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Compare state trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Check the box: CompareStateTriggers compare IsChecked with True and False to pick the Grid''s visual state.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: (((model at: #isChecked) == true) ifTrue: [ '#5B21B6' ] ifFalse: [ '{AppThemeBinding Light=#948EA8, Dark=#6B6682}' ]);
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 6;
                add: (Card new
                    padding: 24;
                    margin: 24;
                    cornerRadius: 12;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #center;
                    verticalAlignment: #center;
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (HorizontalStack new
                        spacing: 6;
                        add: (CheckBox new
                            isChecked: (model at: #isChecked);
                            minHeight: 44;
                            verticalAlignment: #center;
                            onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: 'Check the CheckBox to modify the Grid background color.';
                            maxWidth: 220;
                            wrap: true;
                            verticalAlignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI DataTriggerXaml.xaml + DataTriggerXamlViewModel"
SmalltalkMVUApp subclass: #DataTriggerXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

DataTriggerXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #textLength -> false.
        #textLengthTrigger -> false.
        #entry -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

DataTriggerXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setEntry -> [
            model at: #entry putImmutable: (msg at: #value)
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

DataTriggerXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #dataTriggerXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'DATATRIGGER';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Data trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Save is disabled while the Entry is empty: a DataTrigger binds to its Text.Length.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (TextField new
                        text: (model at: #entry) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setEntry. #value -> val } ];
                        focusKey: #entry;
                        placeholder: 'Enter text';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Save';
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
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: (((((model at: #entry) asString) size) > 0));
                        minimumWidth: 48;
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new text: 'Tip: set Text="" on the Entry. Otherwise Text is null, Text.Length has no value, and the trigger never applies.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI DeviceStateTriggerDemoPage.xaml + DeviceStateTriggerDemoPageViewModel"
SmalltalkMVUApp subclass: #DeviceStateTriggerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DeviceStateTriggerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

DeviceStateTriggerDemoPageApp >> update: msg model: model [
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

DeviceStateTriggerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #deviceStateTriggerDemo;
        backgroundColor: (((Screen platform asString) = 'iOS') ifTrue: [ '{AppThemeBinding Light=#D5D1E0, Dark=#3A3649}' ] ifFalse: [ (((Screen platform asString) = 'Android') ifTrue: [ '{AppThemeBinding Light=#CFE0FC, Dark=#1E3A6E}' ] ifFalse: [ ((((Screen platform asString) = 'UWP') or: [ (Screen platform asString) = 'WinUI' ]) ifTrue: [ '{AppThemeBinding Light=#C6EDE8, Dark=#134E4A}' ] ifFalse: [ '#F6F5FA' ]) ]) ]);
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 6;
                    add: (Label new
                        text: 'DEVICESTATETRIGGER';
                        fontSize: 12;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1.2;
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new text: 'Device state trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'DeviceStateTriggerPageStyle (in App.xaml) sets the page BackgroundColor for each platform.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 14;
                margin: '0,24';
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                alignment: #center;
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new
                        text: ('Running on ' , (Screen platform asString));
                        alignment: #center;
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: 'The page background color depends upon the OS the app is running on.';
                        alignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new text: 'iOS: gray · Android: blue · Windows: teal. Other platforms keep the default background.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EnterExitActionXaml.xaml + EnterExitActionXamlViewModel"
SmalltalkMVUApp subclass: #EnterExitActionXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

EnterExitActionXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false.
        #jobTitle -> ''.
        #company -> 'Contoso'.
        #industry -> ''
    }
]

EnterExitActionXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setJobTitle -> [ model at: #jobTitle putImmutable: (msg at: #value) ].
        #setCompany -> [ model at: #company putImmutable: (msg at: #value) ].
        #setIndustry -> [ model at: #industry putImmutable: (msg at: #value) ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

EnterExitActionXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #enterExitActionXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'ENTERACTIONS · EXITACTIONS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Enter and exit actions'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Tap a field: a FadeTriggerAction fades it to pink when IsFocused becomes true, and back to white when focus leaves.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (TextField new
                        text: (model at: #jobTitle) asString;
                        minHeight: 44;
                        backgroundColor: '#FFFFFF';
                        placeholder: 'Enter job title';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '#17151F';
                        placeholderColor: '#3F3B4D';
                        focusKey: #jobTitle;
                        onChange: [ :val | dispatch value: #{ #type -> #setJobTitle. #value -> val } ];
                        animateOnFocus: (Anim backgroundColorTo: '#FF00FF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        animateOnBlur: (Anim backgroundColorTo: '#FFFFFF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        yourself);
                    add: (TextField new
                        text: (model at: #company) asString;
                        minHeight: 44;
                        backgroundColor: '#FFFFFF';
                        placeholder: 'Enter company';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '#17151F';
                        placeholderColor: '#3F3B4D';
                        focusKey: #company;
                        onChange: [ :val | dispatch value: #{ #type -> #setCompany. #value -> val } ];
                        animateOnFocus: (Anim backgroundColorTo: '#FF00FF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        animateOnBlur: (Anim backgroundColorTo: '#FFFFFF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        yourself);
                    add: (TextField new
                        text: (model at: #industry) asString;
                        minHeight: 44;
                        backgroundColor: '#FFFFFF';
                        placeholder: 'Enter industry';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '#17151F';
                        placeholderColor: '#3F3B4D';
                        focusKey: #industry;
                        onChange: [ :val | dispatch value: #{ #type -> #setIndustry. #value -> val } ];
                        animateOnFocus: (Anim backgroundColorTo: '#FF00FF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        animateOnBlur: (Anim backgroundColorTo: '#FFFFFF' textColor: '#17151F' ms: 1000 easing: #Linear rate: 16);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EventTriggerXaml.xaml + EventTriggerXamlViewModel"
SmalltalkMVUApp subclass: #EventTriggerXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

EventTriggerXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false.
        #numericText -> ''
    }
]

EventTriggerXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #onTextChanged -> [
            model at: #numericText putImmutable: (msg at: #value)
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

EventTriggerXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #eventTriggerXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'EVENTTRIGGER';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Event trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Type something that isn''t a number: a TriggerAction that runs on TextChanged turns the text red.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (TextField new
                    text: (model at: #numericText) asString;
                    minHeight: 44;
                    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                    placeholder: 'Enter a System.Double';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    foregroundColor: ((((((model at: #numericText) asString) size) = 0) ifTrue: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ] ifFalse: [ ((((model at: #numericText) asString) tryParseFloat) isNil ifTrue: [ '#FF0000' ] ifFalse: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ]) ]));
                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                    onChange: [ :val | dispatch value: #{ #type -> #onTextChanged. #value -> val } ];
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new text: 'An EventTrigger has no Setters. It runs NumericValidationTriggerAction each time the event is raised.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
        #demoCount -> 11.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'TriggerDemos' } #{ #name -> 'StateTriggerDemos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'TriggerDemos'. #count -> 6. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Property trigger'. #description -> 'A Trigger on Entry.IsFocused'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #propertyTriggerXaml. #pageName -> 'PropertyTriggerXaml' } #{ #title -> 'Data trigger'. #description -> 'A DataTrigger bound to Text.Length'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #dataTriggerXaml. #pageName -> 'DataTriggerXaml' } #{ #title -> 'Event trigger'. #description -> 'An EventTrigger runs a TriggerAction'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #eventTriggerXaml. #pageName -> 'EventTriggerXaml' } #{ #title -> 'Multi-trigger'. #description -> 'A MultiTrigger with BindingConditions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #multiTriggerXaml. #pageName -> 'MultiTriggerXaml' } #{ #title -> 'Enter and exit actions'. #description -> 'Trigger.EnterActions and ExitActions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #enterExitActionXaml. #pageName -> 'EnterExitActionXaml' } #{ #title -> 'Event trigger in a style'. #description -> 'An EventTrigger in Style.Triggers'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #onClickEventTriggerXaml. #pageName -> 'OnClickEventTriggerXaml' } ) } #{ #name -> 'StateTriggerDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'State trigger'. #description -> 'A StateTrigger bound to a view model'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #stateTriggerDemo. #pageName -> 'StateTriggerDemoPage' } #{ #title -> 'Adaptive trigger'. #description -> 'An AdaptiveTrigger on window width'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #adaptiveTriggerDemo. #pageName -> 'AdaptiveTriggerDemoPage' } #{ #title -> 'Compare state trigger'. #description -> 'A CompareStateTrigger on IsChecked'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #compareStateTriggerDemo. #pageName -> 'CompareStateTriggerDemoPage' } #{ #title -> 'Device state trigger'. #description -> 'A DeviceStateTrigger per platform'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #deviceStateTriggerDemo. #pageName -> 'DeviceStateTriggerDemoPage' } #{ #title -> 'Orientation trigger'. #description -> 'An OrientationStateTrigger'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #orientationStateTriggerDemo. #pageName -> 'OrientationStateTriggerDemoPage' } ) } ).
        #groups -> #( #{ #name -> 'TriggerDemos'. #count -> 6. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Property trigger'. #description -> 'A Trigger on Entry.IsFocused'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #propertyTriggerXaml. #pageName -> 'PropertyTriggerXaml' } #{ #title -> 'Data trigger'. #description -> 'A DataTrigger bound to Text.Length'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #dataTriggerXaml. #pageName -> 'DataTriggerXaml' } #{ #title -> 'Event trigger'. #description -> 'An EventTrigger runs a TriggerAction'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #eventTriggerXaml. #pageName -> 'EventTriggerXaml' } #{ #title -> 'Multi-trigger'. #description -> 'A MultiTrigger with BindingConditions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #multiTriggerXaml. #pageName -> 'MultiTriggerXaml' } #{ #title -> 'Enter and exit actions'. #description -> 'Trigger.EnterActions and ExitActions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #enterExitActionXaml. #pageName -> 'EnterExitActionXaml' } #{ #title -> 'Event trigger in a style'. #description -> 'An EventTrigger in Style.Triggers'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #onClickEventTriggerXaml. #pageName -> 'OnClickEventTriggerXaml' } ) } #{ #name -> 'StateTriggerDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'State trigger'. #description -> 'A StateTrigger bound to a view model'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #stateTriggerDemo. #pageName -> 'StateTriggerDemoPage' } #{ #title -> 'Adaptive trigger'. #description -> 'An AdaptiveTrigger on window width'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #adaptiveTriggerDemo. #pageName -> 'AdaptiveTriggerDemoPage' } #{ #title -> 'Compare state trigger'. #description -> 'A CompareStateTrigger on IsChecked'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #compareStateTriggerDemo. #pageName -> 'CompareStateTriggerDemoPage' } #{ #title -> 'Device state trigger'. #description -> 'A DeviceStateTrigger per platform'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #deviceStateTriggerDemo. #pageName -> 'DeviceStateTriggerDemoPage' } #{ #title -> 'Orientation trigger'. #description -> 'An OrientationStateTrigger'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #orientationStateTriggerDemo. #pageName -> 'OrientationStateTriggerDemoPage' } ) } ).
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
                    spacing: 6;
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
                                    text: '.NET MAUI FUNDAMENTALS';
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
                                text: 'Triggers';
                                row: 1;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 28;
                                fontFamily: 'InterBold';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'Change how controls look in XAML when a property, data, an event, or app state changes.';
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
                text: 'TRIGGERS';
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #propertyTriggerXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Property trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A Trigger on Entry.IsFocused'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #dataTriggerXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Data trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A DataTrigger bound to Text.Length'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #eventTriggerXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Event trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'An EventTrigger runs a TriggerAction'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #multiTriggerXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Multi-trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A MultiTrigger with BindingConditions'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #enterExitActionXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Enter and exit actions'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Trigger.EnterActions and ExitActions'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #onClickEventTriggerXaml } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Event trigger in a style'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'An EventTrigger in Style.Triggers'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            add: (Label new
                text: 'STATE TRIGGERS';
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #stateTriggerDemo } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'State trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A StateTrigger bound to a view model'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #adaptiveTriggerDemo } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Adaptive trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'An AdaptiveTrigger on window width'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #compareStateTriggerDemo } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Compare state trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A CompareStateTrigger on IsChecked'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #deviceStateTriggerDemo } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Device state trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A DeviceStateTrigger per platform'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #orientationStateTriggerDemo } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Orientation trigger'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'An OrientationStateTrigger'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MultiTriggerXaml.xaml + MultiTriggerXamlViewModel"
SmalltalkMVUApp subclass: #MultiTriggerXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

MultiTriggerXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #email -> ''.
        #phone -> ''.
        #user -> ''.
        #pwd -> ''.
        #isDarkTheme -> false
    }
]

MultiTriggerXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setEmail -> [
            model at: #email putImmutable: (msg at: #value)
        ].
        #setPhone -> [
            model at: #phone putImmutable: (msg at: #value)
        ].
        #setPwd -> [
            model at: #pwd putImmutable: (msg at: #value)
        ].
        #setUser -> [
            model at: #user putImmutable: (msg at: #value)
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

MultiTriggerXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #multiTriggerXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTITRIGGER';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Multi-trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each button has a MultiTrigger whose BindingConditions watch the entries above it. All conditions must be true.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new text: 'Email or phone'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'You must provide either an email or phone number (or both):'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (TextField new
                        text: (model at: #email) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setEmail. #value -> val } ];
                        focusKey: #email;
                        placeholder: 'email';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (TextField new
                        text: (model at: #phone) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setPhone. #value -> val } ];
                        focusKey: #phone;
                        placeholder: 'phone';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Save';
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
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((((model at: #email) asString) size) > 0) or: [ ((((model at: #phone) asString) size) > 0) ]));
                        minimumWidth: 48;
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new text: 'Login'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'You must provide BOTH username and password:'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (TextField new
                        text: (model at: #user) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setUser. #value -> val } ];
                        focusKey: #user;
                        placeholder: 'user name';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (TextField new
                        text: (model at: #pwd) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setPwd. #value -> val } ];
                        focusKey: #pwd;
                        placeholder: 'password';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Login';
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
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((((model at: #user) asString) size) > 0) and: [ ((((model at: #pwd) asString) size) > 0) ]));
                        minimumWidth: 48;
                        yourself);
                    add: (Label new text: 'Uses a converter on BindingConditions'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI OnClickEventTriggerXaml.xaml + OnClickEventTriggerXamlViewModel"
SmalltalkMVUApp subclass: #OnClickEventTriggerXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

OnClickEventTriggerXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #popupKind -> #none.
        #popupTitle -> ''.
        #popupMessage -> ''
    }
]

OnClickEventTriggerXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #doThisClick -> [
            next := model at: #popupKind putImmutable: #alert.
            next := next at: #popupTitle putImmutable: 'Do this'.
            next at: #popupMessage putImmutable: 'alert displays as well as TriggerAction'
        ].
        #doThatClick -> [
            next := model at: #popupKind putImmutable: #alert.
            next := next at: #popupTitle putImmutable: 'Do that'.
            next at: #popupMessage putImmutable: 'alert displays as well as TriggerAction'
        ].
        #popupCancel -> [ model at: #popupKind putImmutable: #none ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

OnClickEventTriggerXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Overlay new
        fillHeight: true;
        add: (ScrollView new
        pageKey: #onClickEventTriggerXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'EVENTTRIGGER IN A STYLE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Event trigger in a style'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Tap a button: an EventTrigger in the implicit Button style runs a pop animation on Clicked.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    padding: '0,24';
                    spacing: 48;
                    add: (Button new
                        text: 'Do this!';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        pressedBackgroundColor: '{AppThemeBinding Light=#3E1DB0, Dark=#C2B3FF}';
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        minimumWidth: 48;
                        animateOnTap: (Anim sequence: ((#( ) addImmutable: (Anim scaleTo: 2 from: 1 ms: 250)) addImmutable: (Anim scaleTo: 1 from: 2 ms: 250)));
                        onTap: [ dispatch value: #doThisClick ];
                        yourself);
                    add: (Button new
                        text: 'Do that!';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        pressedBackgroundColor: '{AppThemeBinding Light=#3E1DB0, Dark=#C2B3FF}';
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        minimumWidth: 48;
                        animateOnTap: (Anim sequence: ((#( ) addImmutable: (Anim scaleTo: 2 from: 1 ms: 250)) addImmutable: (Anim scaleTo: 1 from: 2 ms: 250)));
                        onTap: [ dispatch value: #doThatClick ];
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself);
        add: ((((model at: #popupKind) asString) = 'none' or: [ ((model at: #popupKind) asString) = '' ]) ifTrue: [ Overlay new yourself ] ifFalse: [
            ModalLayer new
                onDismiss: [ dispatch value: #popupCancel ];
                add: (Card new
                    padding: 20;
                    cornerRadius: 28;
                    backgroundColor: '#F2F2F7';
                    add: (VerticalStack new
                        spacing: 12;
                        add: (Label new text: (model at: #popupTitle) asString; fontSize: 17; fontFamily: 'InterBold'; alignment: #center; yourself);
                        add: (Label new text: (model at: #popupMessage) asString; fontSize: 13; fontFamily: 'InterRegular'; alignment: #center; yourself);
                        add: (Button new text: 'Cool'; padding: '14,12'; cornerRadius: 14; backgroundColor: '#E5E5EA'; foregroundColor: '#007AFF'; alignment: #stretch; onTap: [ dispatch value: #popupCancel ]; yourself);
                        yourself);
                    yourself);
                yourself ]);
        yourself
]

"Migrated from MAUI OrientationStateTriggerDemoPage.xaml + OrientationStateTriggerDemoPageViewModel"
SmalltalkMVUApp subclass: #OrientationStateTriggerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

OrientationStateTriggerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

OrientationStateTriggerDemoPageApp >> update: msg model: model [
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

OrientationStateTriggerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #orientationStateTriggerDemo;
        backgroundColor: (((Screen orientation asString) = 'landscape') ifTrue: [ '{AppThemeBinding Light=#D6ECF8, Dark=#123B52}' ] ifFalse: [ '{AppThemeBinding Light=#D5D1E0, Dark=#3A3649}' ]);
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 6;
                    add: (Label new
                        text: 'ORIENTATIONSTATETRIGGER';
                        fontSize: 12;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1.2;
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new text: 'Orientation trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'OrientationStateTriggerPageStyle (in App.xaml) sets the page BackgroundColor for portrait and landscape.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 14;
                margin: '0,24';
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                alignment: #center;
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new
                        text: (((((Screen orientation asString) = 'landscape') ifTrue: [ 'Landscape' ] ifFalse: [ 'Portrait' ]) , ' orientation'));
                        alignment: #center;
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: 'The page background color depends upon the device orientation.';
                        alignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new text: 'Rotate the device to switch between the Portrait and Landscape visual states, each with its own page color.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PropertyTriggerXaml.xaml + PropertyTriggerXamlViewModel"
SmalltalkMVUApp subclass: #PropertyTriggerXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

PropertyTriggerXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false.
        #enterName -> ''.
        #enterAddress -> ''.
        #enterCity -> ''
    }
]

PropertyTriggerXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setEnterName -> [ model at: #enterName putImmutable: (msg at: #value) ].
        #setEnterAddress -> [ model at: #enterAddress putImmutable: (msg at: #value) ].
        #setEnterCity -> [ model at: #enterCity putImmutable: (msg at: #value) ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

PropertyTriggerXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #propertyTriggerXaml;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'TRIGGER';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Property trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Tap a field: a Trigger on IsFocused sets its BackgroundColor to amber.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (TextField new
                        text: (model at: #enterName) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        focusBackgroundColor: '#F59E0B';
                        focusForegroundColor: '#17151F';
                        focusPlaceholderColor: '#3F3B4D';
                        placeholder: 'Enter name';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        focusKey: #enterName;
                        onChange: [ :val | dispatch value: #{ #type -> #setEnterName. #value -> val } ];
                        yourself);
                    add: (TextField new
                        text: (model at: #enterAddress) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        focusBackgroundColor: '#F59E0B';
                        focusForegroundColor: '#17151F';
                        focusPlaceholderColor: '#3F3B4D';
                        placeholder: 'Enter address';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        focusKey: #enterAddress;
                        onChange: [ :val | dispatch value: #{ #type -> #setEnterAddress. #value -> val } ];
                        yourself);
                    add: (TextField new
                        text: (model at: #enterCity) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        focusBackgroundColor: '#F59E0B';
                        focusForegroundColor: '#17151F';
                        focusPlaceholderColor: '#3F3B4D';
                        placeholder: 'Enter city and state';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        focusKey: #enterCity;
                        onChange: [ :val | dispatch value: #{ #type -> #setEnterCity. #value -> val } ];
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new text: 'The first Entry sets the trigger in Entry.Triggers. The page''s implicit Entry style applies the same trigger to every Entry.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI StateTriggerDemoPage.xaml + TriggerViewModel"
SmalltalkMVUApp subclass: #StateTriggerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

StateTriggerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isToggled -> true.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

StateTriggerDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsToggled -> [
            model at: #isToggled putImmutable: (msg at: #value)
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

StateTriggerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #stateTriggerDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'STATETRIGGER';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'State trigger'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Toggle the CheckBox: two StateTriggers bound to IsToggled pick the Grid''s visual state.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: (((model at: #isToggled) == true) ifTrue: [ '#5B21B6' ] ifFalse: [ '{AppThemeBinding Light=#948EA8, Dark=#6B6682}' ]);
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 6;
                add: (Card new
                    padding: 24;
                    margin: 24;
                    cornerRadius: 12;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #center;
                    verticalAlignment: #center;
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (HorizontalStack new
                        spacing: 6;
                        add: (CheckBox new
                            isChecked: (model at: #isToggled);
                            minHeight: 44;
                            verticalAlignment: #center;
                            onChange: [ :val | dispatch value: #{ #type -> #setIsToggled. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: 'Check the CheckBox to modify the Grid background color.';
                            maxWidth: 220;
                            wrap: true;
                            verticalAlignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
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
            add: (Label new text: 'Each StateTrigger''s IsActiveChanged handler writes whether its state is active to the console.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — WorkingWithTriggersApp."
SmalltalkMVUApp subclass: #WorkingWithTriggersApp
    instanceVariableNames: ''
    classVariableNames: ''.

WorkingWithTriggersApp >> init [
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
        #status -> 'Light theme'.
        #isChecked -> false.
        #textLength -> false.
        #textLengthTrigger -> false.
        #entry -> ''.
        #demoCount -> 11.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'TriggerDemos' } #{ #name -> 'StateTriggerDemos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'TriggerDemos'. #count -> 6. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Property trigger'. #description -> 'A Trigger on Entry.IsFocused'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #propertyTriggerXaml. #pageName -> 'PropertyTriggerXaml' } #{ #title -> 'Data trigger'. #description -> 'A DataTrigger bound to Text.Length'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #dataTriggerXaml. #pageName -> 'DataTriggerXaml' } #{ #title -> 'Event trigger'. #description -> 'An EventTrigger runs a TriggerAction'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #eventTriggerXaml. #pageName -> 'EventTriggerXaml' } #{ #title -> 'Multi-trigger'. #description -> 'A MultiTrigger with BindingConditions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #multiTriggerXaml. #pageName -> 'MultiTriggerXaml' } #{ #title -> 'Enter and exit actions'. #description -> 'Trigger.EnterActions and ExitActions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #enterExitActionXaml. #pageName -> 'EnterExitActionXaml' } #{ #title -> 'Event trigger in a style'. #description -> 'An EventTrigger in Style.Triggers'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #onClickEventTriggerXaml. #pageName -> 'OnClickEventTriggerXaml' } ) } #{ #name -> 'StateTriggerDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'State trigger'. #description -> 'A StateTrigger bound to a view model'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #stateTriggerDemo. #pageName -> 'StateTriggerDemoPage' } #{ #title -> 'Adaptive trigger'. #description -> 'An AdaptiveTrigger on window width'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #adaptiveTriggerDemo. #pageName -> 'AdaptiveTriggerDemoPage' } #{ #title -> 'Compare state trigger'. #description -> 'A CompareStateTrigger on IsChecked'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #compareStateTriggerDemo. #pageName -> 'CompareStateTriggerDemoPage' } #{ #title -> 'Device state trigger'. #description -> 'A DeviceStateTrigger per platform'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #deviceStateTriggerDemo. #pageName -> 'DeviceStateTriggerDemoPage' } #{ #title -> 'Orientation trigger'. #description -> 'An OrientationStateTrigger'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #orientationStateTriggerDemo. #pageName -> 'OrientationStateTriggerDemoPage' } ) } ).
        #groups -> #( #{ #name -> 'TriggerDemos'. #count -> 6. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'Property trigger'. #description -> 'A Trigger on Entry.IsFocused'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #propertyTriggerXaml. #pageName -> 'PropertyTriggerXaml' } #{ #title -> 'Data trigger'. #description -> 'A DataTrigger bound to Text.Length'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #dataTriggerXaml. #pageName -> 'DataTriggerXaml' } #{ #title -> 'Event trigger'. #description -> 'An EventTrigger runs a TriggerAction'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #eventTriggerXaml. #pageName -> 'EventTriggerXaml' } #{ #title -> 'Multi-trigger'. #description -> 'A MultiTrigger with BindingConditions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #multiTriggerXaml. #pageName -> 'MultiTriggerXaml' } #{ #title -> 'Enter and exit actions'. #description -> 'Trigger.EnterActions and ExitActions'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #enterExitActionXaml. #pageName -> 'EnterExitActionXaml' } #{ #title -> 'Event trigger in a style'. #description -> 'An EventTrigger in Style.Triggers'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'TriggerDemos'. #page -> #onClickEventTriggerXaml. #pageName -> 'OnClickEventTriggerXaml' } ) } #{ #name -> 'StateTriggerDemos'. #count -> 5. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'State trigger'. #description -> 'A StateTrigger bound to a view model'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #stateTriggerDemo. #pageName -> 'StateTriggerDemoPage' } #{ #title -> 'Adaptive trigger'. #description -> 'An AdaptiveTrigger on window width'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #adaptiveTriggerDemo. #pageName -> 'AdaptiveTriggerDemoPage' } #{ #title -> 'Compare state trigger'. #description -> 'A CompareStateTrigger on IsChecked'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #compareStateTriggerDemo. #pageName -> 'CompareStateTriggerDemoPage' } #{ #title -> 'Device state trigger'. #description -> 'A DeviceStateTrigger per platform'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #deviceStateTriggerDemo. #pageName -> 'DeviceStateTriggerDemoPage' } #{ #title -> 'Orientation trigger'. #description -> 'An OrientationStateTrigger'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'StateTriggerDemos'. #page -> #orientationStateTriggerDemo. #pageName -> 'OrientationStateTriggerDemoPage' } ) } ).
        #email -> ''.
        #phone -> ''.
        #user -> ''.
        #pwd -> ''.
        #isToggled -> true.
        #focusedKey -> ''.
        #popupKind -> #none.
        #popupTitle -> ''.
        #popupMessage -> ''.
        #numericText -> ''.
        #jobTitle -> ''.
        #company -> 'Contoso'.
        #industry -> ''.
        #enterName -> ''.
        #enterAddress -> ''.
        #enterCity -> ''.
        #navReady -> true
    }
]

WorkingWithTriggersApp >> update: msg model: model [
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
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #adaptiveTriggerDemo))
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
            next := next at: #stack putImmutable: (stack addImmutable: dest).
            NavStackChrome withNav: #push model: next
        ].
        #_ -> [ self forwardPage: page msg: msg model: model ]
    }
]

WorkingWithTriggersApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #adaptiveTriggerDemo -> [ AdaptiveTriggerDemoPageApp new view: model dispatch: dispatch ].
        #compareStateTriggerDemo -> [ CompareStateTriggerDemoPageApp new view: model dispatch: dispatch ].
        #dataTriggerXaml -> [ DataTriggerXamlApp new view: model dispatch: dispatch ].
        #deviceStateTriggerDemo -> [ DeviceStateTriggerDemoPageApp new view: model dispatch: dispatch ].
        #enterExitActionXaml -> [ EnterExitActionXamlApp new view: model dispatch: dispatch ].
        #eventTriggerXaml -> [ EventTriggerXamlApp new view: model dispatch: dispatch ].
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #multiTriggerXaml -> [ MultiTriggerXamlApp new view: model dispatch: dispatch ].
        #onClickEventTriggerXaml -> [ OnClickEventTriggerXamlApp new view: model dispatch: dispatch ].
        #orientationStateTriggerDemo -> [ OrientationStateTriggerDemoPageApp new view: model dispatch: dispatch ].
        #propertyTriggerXaml -> [ PropertyTriggerXamlApp new view: model dispatch: dispatch ].
        #stateTriggerDemo -> [ StateTriggerDemoPageApp new view: model dispatch: dispatch ].
        #_ -> [ AdaptiveTriggerDemoPageApp new view: model dispatch: dispatch ]
    }.
    ^ DockPanel new
        spacing: 0;
        fillHeight: true;
        pageKey: page;
        backgroundColor: ((((page asString) = 'deviceStateTriggerDemo') ifTrue: [
                (((Screen platform asString) = 'iOS') ifTrue: [ '{AppThemeBinding Light=#D5D1E0, Dark=#3A3649}' ] ifFalse: [ (((Screen platform asString) = 'Android') ifTrue: [ '{AppThemeBinding Light=#CFE0FC, Dark=#1E3A6E}' ] ifFalse: [ ((((Screen platform asString) = 'UWP') or: [ (Screen platform asString) = 'WinUI' ]) ifTrue: [ '{AppThemeBinding Light=#C6EDE8, Dark=#134E4A}' ] ifFalse: [ '#F6F5FA' ]) ]) ])
            ] ifFalse: [
                (((page asString) = 'orientationStateTriggerDemo') ifTrue: [
                    (((Screen orientation asString) = 'landscape') ifTrue: [ '{AppThemeBinding Light=#D6ECF8, Dark=#123B52}' ] ifFalse: [ '{AppThemeBinding Light=#D5D1E0, Dark=#3A3649}' ])
                ] ifFalse: [ '#F6F5FA' ])
            ]));
        userAppTheme: #light;
        add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

WorkingWithTriggersApp >> navBar: model dispatch: dispatch [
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

WorkingWithTriggersApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ true ].
    ^ false
]

WorkingWithTriggersApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'adaptiveTriggerDemo') ifTrue: [ ^ 'Adaptive trigger' ].
    (name = 'compareStateTriggerDemo') ifTrue: [ ^ 'Compare state trigger' ].
    (name = 'dataTriggerXaml') ifTrue: [ ^ 'Data trigger' ].
    (name = 'deviceStateTriggerDemo') ifTrue: [ ^ 'Device state trigger' ].
    (name = 'enterExitActionXaml') ifTrue: [ ^ 'Enter and exit actions' ].
    (name = 'eventTriggerXaml') ifTrue: [ ^ 'Event trigger' ].
    (name = 'main') ifTrue: [ ^ 'Triggers' ].
    (name = 'multiTriggerXaml') ifTrue: [ ^ 'Multi-trigger' ].
    (name = 'onClickEventTriggerXaml') ifTrue: [ ^ 'Event trigger in a style' ].
    (name = 'orientationStateTriggerDemo') ifTrue: [ ^ 'Orientation trigger' ].
    (name = 'propertyTriggerXaml') ifTrue: [ ^ 'Property trigger' ].
    (name = 'stateTriggerDemo') ifTrue: [ ^ 'State trigger' ].
    ^ name
]
WorkingWithTriggersApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #adaptiveTriggerDemo -> [ AdaptiveTriggerDemoPageApp new update: msg model: model ].
        #compareStateTriggerDemo -> [ CompareStateTriggerDemoPageApp new update: msg model: model ].
        #dataTriggerXaml -> [ DataTriggerXamlApp new update: msg model: model ].
        #deviceStateTriggerDemo -> [ DeviceStateTriggerDemoPageApp new update: msg model: model ].
        #enterExitActionXaml -> [ EnterExitActionXamlApp new update: msg model: model ].
        #eventTriggerXaml -> [ EventTriggerXamlApp new update: msg model: model ].
        #main -> [ MainPageApp new update: msg model: model ].
        #multiTriggerXaml -> [ MultiTriggerXamlApp new update: msg model: model ].
        #onClickEventTriggerXaml -> [ OnClickEventTriggerXamlApp new update: msg model: model ].
        #orientationStateTriggerDemo -> [ OrientationStateTriggerDemoPageApp new update: msg model: model ].
        #propertyTriggerXaml -> [ PropertyTriggerXamlApp new update: msg model: model ].
        #stateTriggerDemo -> [ StateTriggerDemoPageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

