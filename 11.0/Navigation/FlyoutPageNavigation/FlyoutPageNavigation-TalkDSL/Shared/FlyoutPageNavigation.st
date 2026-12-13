"Migrated from MAUI ContactsPage.xaml + ContactsPageViewModel"
SmalltalkMVUApp subclass: #ContactsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ContactsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ContactsPageApp >> update: msg model: model [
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

ContactsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: 20;
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'FlyoutPage · Detail';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Contacts'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
                add: (Label new text: 'Selecting Contacts in the flyout sets the Detail to a NavigationPage that shows this page.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    padding: '0,8';
                    yourself);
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
                        spacing: 10;
                        add: (Label new
                            text: '•';
                            alignment: #center;
                            fontSize: 20;
                            fontFamily: 'MaterialIcons';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: 'Tap the menu button, or swipe from the left edge, to open the flyout.';
                            alignment: #center;
                            fontSize: 14;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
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
            add: (Label new text: '[Unsupported MAUI control: ContactsPage]'; fontSize: 13; color: #gray; backgroundColor: '#FFFFFF'; yourself);
            yourself);
        yourself
]

"Migrated from MAUI ReminderPage.xaml + ReminderPageViewModel"
SmalltalkMVUApp subclass: #ReminderPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ReminderPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ReminderPageApp >> update: msg model: model [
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

ReminderPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: 20;
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'FlyoutPage · Detail';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Reminders'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
                add: (Label new text: 'Selecting Reminders in the flyout sets the Detail to a NavigationPage that shows this page.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    padding: '0,8';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TodoListPage.xaml + TodoListPageViewModel"
SmalltalkMVUApp subclass: #TodoListPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TodoListPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TodoListPageApp >> update: msg model: model [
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

TodoListPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: 20;
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'FlyoutPage · Detail';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'To-do list'; fontSize: 28; fontFamily: 'InterBold'; color: '#1C1C1E'; yourself);
                add: (Label new text: 'Selecting TodoList in the flyout sets the Detail to a NavigationPage that shows this page.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    padding: '0,16,0,8';
                    add: (VerticalStack new
                        spacing: 8;
                        padding: 20;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new
                                text: 'This week';
                                fontSize: 13;
                                fontFamily: 'InterSemiBold';
                                characterSpacing: 1;
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new text: '2 of 6 done'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        yourself);
                    add: (ProgressBar new progress: 0.33; margin: '20,10,20,8'; foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; height: 8; yourself);
                    add: (VerticalStack new yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
