"Migrated from MAUI AppFlyout.xaml + AppFlyoutViewModel"
SmalltalkMVUApp subclass: #MigratedFlyoutApp
    instanceVariableNames: ''
    classVariableNames: ''.

MigratedFlyoutApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isFlyoutOpen -> false
    }
]

MigratedFlyoutApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: ((model at: #isFlyoutOpen) ifTrue: [ false ] ifFalse: [ true ])
        ].
        #selectMenuItem -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #_ -> [ model ]
    }
]

MigratedFlyoutApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Flyout new
        isOpen: (model at: #isFlyoutOpen);
        paneWidth: 280;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (Label new text: '[Unsupported MAUI control: FlyoutMenuPage]'; fontSize: 13; color: #gray; backgroundColor: '#FFFFFF'; yourself);
        detail: (VerticalStack new
            spacing: 0;
            backgroundColor: '#FFFFFF';
            add: (VerticalStack new
                spacing: 0;
                backgroundColor: '#FFFFFF';
                add: (Label new text: 'Detail'; fontSize: 17; bold; color: '#1C1C1E'; padding: 12; yourself);
                yourself);
            add: (Label new text: '[Unsupported MAUI control: MainPage]'; fontSize: 13; color: #gray; backgroundColor: '#FFFFFF'; yourself);
            yourself);
        yourself
]

"Migrated from MAUI FlyoutMenuPage.xaml + FlyoutMenuPageViewModel"
SmalltalkMVUApp subclass: #FlyoutMenuPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutMenuPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

FlyoutMenuPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

FlyoutMenuPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ListView new items: #( ); spacing: 8; yourself
]

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #FlyoutPageSampleApp
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutPageSampleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

FlyoutPageSampleApp >> update: msg model: model [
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

FlyoutPageSampleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: 20;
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
                        spacing: 6;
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
                                    text: 'FlyoutPage · Detail';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 0.6;
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; yourself);
                            yourself);
                        add: (Label new text: 'Hello, FlyoutPage!'; fontSize: 28; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                        add: (Label new text: 'Open the flyout to switch pages. This page is the detail of the FlyoutPage.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#E6FFFFFF'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new
                        text: 'How this app is built';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 14;
                            add: (Card new
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '#7C5CFF';
                                borderThickness: 0;
                                add: (Label new
                                    text: '•';
                                    alignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                alignment: #center;
                                add: (Label new text: 'Flyout'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'FlyoutMenuPage, a CollectionView of FlyoutPageItem objects.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 14;
                            add: (Card new
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '#3B82F6';
                                borderThickness: 0;
                                add: (Label new
                                    text: '•';
                                    alignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                alignment: #center;
                                add: (Label new text: 'Detail'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#1C1C1E'; yourself);
                                add: (Label new text: 'A NavigationPage that shows MainPage. Selecting an item replaces it.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new
                        text: 'Counter';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new text: 'Each selection creates a new MainPage, so the count starts again at zero.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Button new
                        text: 'Click me';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #counterClicked ];
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
