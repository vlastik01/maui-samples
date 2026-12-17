"Migrated from MAUI LocalizedPage.xaml + LocalizedPageViewModel"
SmalltalkMVUApp subclass: #LocalizedPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

LocalizedPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #noteText -> ''.
        #notes -> #( ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

LocalizedPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setNoteText -> [
            model at: #noteText putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #addNote -> [
            | text notes next |
            text := ((model at: #noteText) asString) trim.
            (text isEmpty)
                ifTrue: [ model ]
                ifFalse: [
                    notes := model at: #notes.
                    (notes == nil) ifTrue: [ notes := #( ) ].
                    next := model at: #notes putImmutable: (notes addImmutable: text).
                    next at: #noteText putImmutable: ''
                ]
        ].
        #_ -> [ model ]
    }
]

LocalizedPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #localized;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,20,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (HorizontalStack new
                    spacing: 6;
                    add: (Label new
                        text: '';
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 16;
                        fontFamily: 'MaterialIcons';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new
                        text: (('' currentUiCultureNativeName)) asUppercase;
                        verticalAlignment: #center;
                        fontSize: 12;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1.2;
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    yourself);
                add: (Label new text: 'Notes'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Text comes from AppResources.resx and the flag from platform resources. Change the device language to translate this page.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                    add: (Card new
                        margin: '0,0,0,8';
                        cornerRadius: 8;
                        alignment: #center;
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 1;
                        padding: 0;
                        add: (Image new source: 'flag.png'; width: 100; yourself);
                        yourself);
                    add: (Label new text: 'Notes:'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (TextField new
                        text: (model at: #noteText) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setNoteText. #value -> val } ];
                        focusKey: #noteText;
                        placeholder: 'e.g. Get Milk';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Add Note';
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
                        minimumWidth: 48;
                        onTap: [ dispatch value: #addNote ];
                        yourself);
                    add: ((((model at: #notes) == nil) ifTrue: [ #( ) ] ifFalse: [ model at: #notes ]) inject: (VerticalStack new spacing: 8; yourself) into: [ :col :note | col add: (Label new text: (note asString); fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself) ]);
                    yourself);
                yourself);
            add: (Button new
                text: 'Settings';
                padding: '20,12';
                cornerRadius: 14;
                minHeight: 48;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                pressedOpacity: 0.7;
                row: 2;
                column: 0;
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                alignment: #stretch;
                disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                imageSource: 'fonticon:|{AppThemeBinding Light={StaticResource OnPrimaryContainerLight}, Dark={StaticResource OnPrimaryContainerDark}}';
                imageWidth: 20;
                imageHeight: 20;
                minimumWidth: 48;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #settings } ];
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SettingsPage.xaml + SettingsPageViewModel"
SmalltalkMVUApp subclass: #SettingsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SettingsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #rtlFlow -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SettingsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setRtlFlow -> [
            model at: #rtlFlow putImmutable: (msg at: #value)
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

SettingsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #settings;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        flowDirection: (((model at: #rtlFlow) == true) ifTrue: [ #rtl ] ifFalse: [ #ltr ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'FLOWDIRECTION';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Settings'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Turn on the switch to set the page''s FlowDirection to RightToLeft and mirror its layout.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            cornerRadius: 12;
                            width: 44;
                            height: 44;
                            backgroundColor: '#7C5CFF';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 22;
                                fontFamily: 'MaterialIcons';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        add: (Switch new
                            dock: #right;
                            isOn: (model at: #rtlFlow);
                            verticalAlignment: #center;
                            row: 0;
                            column: 2;
                            onChange: [ :val | dispatch value: #{ #type -> #setRtlFlow. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: 'Right to left';
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);                        yourself);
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
                    spacing: 16;
                    add: (Label new text: 'Lorem ipsum dolor sit amet. Id pariatur nisi sit pariatur nesciunt aut veritatis sint ea odit molestiae est provident sequi aut esse nemo. Et molestiae omnis qui debitis quia et nulla fugiat id rerum voluptate.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'Ad dignissimos itaque qui voluptatibus adipisci cum voluptatum aliquam. Non exercitationem ipsum eos quidem nemo non rerum molestiae ut veritatis aperiam eum quia laudantium. Eum voluptatibus reprehenderit ut quam quia id reprehenderit praesentium.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: 'Sed earum quisquam hic adipisci rerum et dolore assumenda ut autem voluptatum et nihil sint. Sed maxime quis qui distinctio tenetur aut provident cupiditate hic reprehenderit similique et Quis dolorum. Ut sunt vitae aut iste velit eos distinctio explicabo ea nihil aperiam.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — LocalizationDemoApp."
SmalltalkMVUApp subclass: #LocalizationDemoApp
    instanceVariableNames: ''
    classVariableNames: ''.

LocalizationDemoApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #localized).
        #navTransition -> #none.
        #age -> ''.
        #country -> ''.
        #initials -> ''.
        #name -> ''.
        #occupation -> ''.
        #isDarkTheme -> false.
        #noteText -> ''.
        #notes -> #( ).
        #status -> 'Light theme'.
        #rtlFlow -> false.
        #navReady -> true
    }
]

LocalizationDemoApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack page next |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ msgType match: #{
        #navigateButtonClicked -> [
            ((page asString) = 'localized')
                ifTrue: [
                    next := model.
                    next := next at: #age putImmutable: '30'.
                    next := next at: #country putImmutable: 'USA'.
                    next := next at: #initials putImmutable: 'JD'.
                    next := next at: #name putImmutable: 'Jane Doe'.
                    next := next at: #occupation putImmutable: 'Developer'.
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #settings))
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

LocalizationDemoApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #localized -> [ LocalizedPageApp new view: model dispatch: dispatch ].
        #settings -> [ SettingsPageApp new view: model dispatch: dispatch ].
        #_ -> [ LocalizedPageApp new view: model dispatch: dispatch ]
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

LocalizationDemoApp >> navBar: model dispatch: dispatch [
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

LocalizationDemoApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'localized') ifTrue: [ ^ true ].
    ^ false
]

LocalizationDemoApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'localized') ifTrue: [ ^ 'Notes' ].
    (name = 'settings') ifTrue: [ ^ 'Settings' ].
    ^ name
]
LocalizationDemoApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #localized -> [ LocalizedPageApp new update: msg model: model ].
        #settings -> [ SettingsPageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

