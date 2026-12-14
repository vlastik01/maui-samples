"Shell Mixed — FlyoutItems One/Three/Four + Flyout Two with four Tabs; each page has its own count."
SmalltalkMVUApp subclass: #ShellMixedSampleApp
    instanceVariableNames: ''
    classVariableNames: ''.

ShellMixedSampleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isFlyoutOpen -> false.
        #flyout -> 'Flyout One'.
        #tab -> 'One'.
        #countFlyoutOne -> 0.
        #countFlyoutTwoTab1 -> 0.
        #countFlyoutTwoTab2 -> 0.
        #countFlyoutTwoTab3 -> 0.
        #countFlyoutTwoTab4 -> 0.
        #countFlyoutThree -> 0.
        #countFlyoutFour -> 0.
        #isDarkTheme -> false
    }
]

ShellMixedSampleApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next key count |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: (((model at: #isFlyoutOpen) == true) ifTrue: [ false ] ifFalse: [ true ])
        ].
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #selectFlyoutItem -> [
            next := model at: #flyout putImmutable: (msg at: #value) asString.
            next := next at: #tab putImmutable: (self defaultTabForFlyout: (msg at: #value) asString).
            next at: #isFlyoutOpen putImmutable: false
        ].
        #selectTab -> [
            model at: #tab putImmutable: (msg at: #value) asString
        ].
        #counterClicked -> [
            key := self countKeyFor: model.
            count := (model at: key) + 1.
            model at: key putImmutable: count
        ].
        #_ -> [ model ]
    }
]

ShellMixedSampleApp >> defaultTabForFlyout: flyout [
    <protocol: 'helpers'>
    (flyout = 'Flyout Two') ifTrue: [ ^ 'Tab 1' ].
    (flyout = 'Flyout Three') ifTrue: [ ^ 'Three' ].
    (flyout = 'Flyout Four') ifTrue: [ ^ 'Four' ].
    ^ 'One'
]

ShellMixedSampleApp >> showsTabBar: model [
    <protocol: 'helpers'>
    ^ ((model at: #flyout) asString) = 'Flyout Two'
]

ShellMixedSampleApp >> contentTitleFor: model [
    <protocol: 'helpers'>
    | flyout tab |
    flyout := (model at: #flyout) asString.
    tab := (model at: #tab) asString.
    (flyout = 'Flyout Two') ifTrue: [
        (tab = 'Tab 2') ifTrue: [ ^ 'Two' ].
        (tab = 'Tab 3') ifTrue: [ ^ 'Three' ].
        (tab = 'Tab 4') ifTrue: [ ^ 'Four' ].
        ^ 'One'
    ].
    ^ tab
]

ShellMixedSampleApp >> contentRouteFor: model [
    <protocol: 'helpers'>
    ^ (self contentTitleFor: model) , 'Page'
]

ShellMixedSampleApp >> tabTitleFor: model [
    <protocol: 'helpers'>
    ((self showsTabBar: model) == true) ifTrue: [ ^ (model at: #tab) asString ].
    ^ self contentTitleFor: model
]

ShellMixedSampleApp >> contextLabelFor: model [
    <protocol: 'helpers'>
    ^ ((model at: #flyout) asString) , ' · ' , (self tabTitleFor: model)
]

ShellMixedSampleApp >> countKeyFor: model [
    <protocol: 'helpers'>
    | flyout tab |
    flyout := (model at: #flyout) asString.
    tab := (model at: #tab) asString.
    (flyout = 'Flyout One') ifTrue: [ ^ #countFlyoutOne ].
    (flyout = 'Flyout Three') ifTrue: [ ^ #countFlyoutThree ].
    (flyout = 'Flyout Four') ifTrue: [ ^ #countFlyoutFour ].
    (tab = 'Tab 2') ifTrue: [ ^ #countFlyoutTwoTab2 ].
    (tab = 'Tab 3') ifTrue: [ ^ #countFlyoutTwoTab3 ].
    (tab = 'Tab 4') ifTrue: [ ^ #countFlyoutTwoTab4 ].
    ^ #countFlyoutTwoTab1
]

ShellMixedSampleApp >> countFor: model [
    <protocol: 'helpers'>
    ^ model at: (self countKeyFor: model)
]

ShellMixedSampleApp >> counterLabelFor: model [
    <protocol: 'helpers'>
    | count |
    count := self countFor: model.
    (count = 0) ifTrue: [ ^ 'Click me' ].
    (count = 1) ifTrue: [ ^ 'Clicked 1 time' ].
    ^ 'Clicked ' , count asString , ' times'
]

ShellMixedSampleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Flyout new
        isOpen: ((model at: #isFlyoutOpen) == true);
        paneWidth: 300;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (self flyoutPane: model dispatch: dispatch);
        detail: (self detailPage: model dispatch: dispatch);
        yourself
]

ShellMixedSampleApp >> flyoutPane: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | flyout |
    flyout := (model at: #flyout) asString.
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#FFFFFF';
        userAppTheme: #light;
        add: (self flyoutHeader);
        add: (self flyoutItem: 'Flyout One' icon: '' selected: (flyout = 'Flyout One') dispatch: dispatch);
        add: (self flyoutItem: 'Flyout Two' icon: '' selected: (flyout = 'Flyout Two') dispatch: dispatch);
        add: (self flyoutItem: 'Flyout Three' icon: '' selected: (flyout = 'Flyout Three') dispatch: dispatch);
        add: (self flyoutItem: 'Flyout Four' icon: '' selected: (flyout = 'Flyout Four') dispatch: dispatch);
        yourself
]

ShellMixedSampleApp >> flyoutHeader [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        padding: '20,16,20,20';
        spacing: 4;
        add: (Image new source: 'dotnet_bot.png'; height: 72; alignment: #start; yourself);
        add: (Label new
            text: 'SHELL';
            fontSize: 12;
            fontFamily: 'InterSemiBold';
            characterSpacing: 1.2;
            color: '#512BD4';
            yourself);
        add: (Label new text: 'Shell mixed navigation'; fontSize: 22; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
        add: (Label new
            text: 'Flyout items, and one item with four tabs.';
            fontSize: 13;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            yourself);
        yourself
]

ShellMixedSampleApp >> flyoutItem: title icon: icon selected: selected dispatch: dispatch [
    <protocol: 'ui-views'>
    | bg iconColor textColor |
    bg := selected ifTrue: [ '#ECE7FF' ] ifFalse: [ '#FFFFFF' ].
    iconColor := selected ifTrue: [ '#2A1077' ] ifFalse: [ '#5B5670' ].
    textColor := selected ifTrue: [ '#2A1077' ] ifFalse: [ '#17151F' ].
    ^ Card new
        height: 52;
        padding: '20,0';
        cornerRadius: 0;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectFlyoutItem. #value -> title } ];
        add: (DockPanel new
            spacing: 20;
            add: (Label new
                dock: #left;
                text: icon;
                fontSize: 24;
                fontFamily: 'MaterialIcons';
                color: iconColor;
                verticalAlignment: #center;
                yourself);
            add: (Label new
                text: title;
                fontSize: 17;
                fontFamily: 'InterSemiBold';
                color: textColor;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> detailPage: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | title body |
    title := self contentTitleFor: model.
    body := DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: title dispatch: dispatch) dock: #top; yourself);
        add: (ScrollView new
            pageKey: #main;
            backgroundColor: '#F6F5FA';
            add: (VerticalStack new
                spacing: 16;
                padding: '20,8,20,24';
                add: (self heroCard: model);
                add: (self hierarchyCard: model);
                add: (self counterCard: model dispatch: dispatch);
                yourself);
            yourself);
        yourself.
    ((self showsTabBar: model) == true) ifTrue: [
        ^ DockPanel new
            backgroundColor: '#F6F5FA';
            userAppTheme: #light;
            add: ((self shellTabBar: model dispatch: dispatch) dock: #bottom; yourself);
            add: body;
            yourself
    ].
    ^ body
]

ShellMixedSampleApp >> navBar: title dispatch: dispatch [
    <protocol: 'ui-views'>
    "Shell ContentPage chrome: hamburger + centered title."
    ^ Card new
        padding: '4,4';
        cornerRadius: 0;
        backgroundColor: '#FFFFFF';
        borderThickness: 0;
        add: (DockPanel new
            spacing: 0;
            add: (Hamburger new
                dock: #left;
                color: '#17151F';
                margin: '4,0,0,0';
                alignment: #start;
                verticalAlignment: #center;
                onTap: [ dispatch value: #toggleFlyout ];
                yourself);
            add: (Label new
                text: title;
                fontSize: 17;
                fontFamily: 'InterSemiBold';
                color: '#17151F';
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> shellTabBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab |
    tab := (model at: #tab) asString.
    ^ Card new
        padding: '8,6,8,10';
        cornerRadius: 0;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (HorizontalStack new
            spacing: 4;
            equalChildren: true;
            add: (self tabItem: 'Tab 1' icon: 'tab_one.png' selected: (tab = 'Tab 1') dispatch: dispatch);
            add: (self tabItem: 'Tab 2' icon: 'tab_two.png' selected: (tab = 'Tab 2') dispatch: dispatch);
            add: (self tabItem: 'Tab 3' icon: 'tab_three.png' selected: (tab = 'Tab 3') dispatch: dispatch);
            add: (self tabItem: 'Tab 4' icon: 'tab_four.png' selected: (tab = 'Tab 4') dispatch: dispatch);
            yourself);
        yourself
]

ShellMixedSampleApp >> tabItem: title icon: icon selected: selected dispatch: dispatch [
    <protocol: 'ui-views'>
    | color bg |
    color := selected ifTrue: [ '#512BD4' ] ifFalse: [ '#6B6682' ].
    bg := selected ifTrue: [ '#ECE7FF' ] ifFalse: [ '#FFFFFF' ].
    ^ Card new
        padding: '8,6';
        cornerRadius: 12;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectTab. #value -> title } ];
        add: (VerticalStack new
            spacing: 2;
            alignment: #center;
            add: (Image new source: icon; width: 22; height: 22; tintColor: color; yourself);
            add: (Label new text: title; fontSize: 11; fontFamily: 'InterSemiBold'; color: color; alignment: #center; yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> heroCard: model [
    <protocol: 'ui-views'>
    | title context |
    title := 'Page ' , (self contentTitleFor: model).
    context := self contextLabelFor: model.
    ^ Card new
        padding: 0;
        cornerRadius: 28;
        backgroundBrushStart: '#4521C2';
        backgroundBrushEnd: '#2563EB';
        borderThickness: 0;
        add: (Overlay new
            add: (Card new
                width: 240;
                height: 240;
                cornerRadius: 120;
                borderThickness: 0;
                backgroundColor: '#1AFFFFFF';
                alignment: #end;
                verticalAlignment: #start;
                margin: '0,-110,-80,0';
                yourself);
            add: (Card new
                width: 160;
                height: 160;
                cornerRadius: 80;
                borderThickness: 0;
                backgroundColor: '#12FFFFFF';
                alignment: #start;
                verticalAlignment: #end;
                margin: '-60,0,0,-90';
                yourself);
            add: (VerticalStack new
                spacing: 6;
                padding: '22,18,18,20';
                add: (DockPanel new
                    spacing: 14;
                    add: (Image new source: 'dotnet_bot.png'; height: 48; aspectFit; dock: #right; yourself);
                    add: (Card new
                        padding: '10,4';
                        cornerRadius: 10;
                        backgroundColor: '#26FFFFFF';
                        alignment: #start;
                        verticalAlignment: #center;
                        borderThickness: 0;
                        add: (Label new
                            text: context;
                            fontSize: 12;
                            fontFamily: 'InterSemiBold';
                            characterSpacing: 0.6;
                            color: '#FFFFFF';
                            yourself);
                        yourself);
                    yourself);
                add: (Label new text: title; fontSize: 28; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                add: (Label new
                    text: 'Open the flyout, or use the tabs, to switch pages. Each one shows its own instance of MainPage.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#E6FFFFFF';
                    yourself);
                yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> hierarchyCard: model [
    <protocol: 'ui-views'>
    | flyout tab content route |
    flyout := (model at: #flyout) asString.
    tab := self tabTitleFor: model.
    content := self contentTitleFor: model.
    route := self contentRouteFor: model.
    ^ Card new
        padding: 20;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 12;
            add: (Label new
                text: 'WHERE THIS PAGE LIVES';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '#5B5670';
                yourself);
            add: (self hierarchyRow: 'FlyoutItem' value: flyout icon: '' color: '#7C5CFF' indent: 0);
            add: (self hierarchyRow: 'Tab' value: tab icon: '' color: '#3B82F6' indent: 22);
            add: (self hierarchyRow: ('ShellContent · route ' , route) value: content icon: '' color: '#0D9488' indent: 44);
            add: (Label new
                text: 'When a FlyoutItem contains a ShellContent directly, Shell wraps it in an implicit Tab.';
                fontSize: 13;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> hierarchyRow: caption value: value icon: icon color: color indent: indent [
    <protocol: 'ui-views'>
    ^ DockPanel new
        spacing: 14;
        padding: ((indent asString) , ',0,0,0');
        add: (Card new
            dock: #left;
            cornerRadius: 12;
            width: 44;
            height: 44;
            backgroundColor: color;
            borderThickness: 0;
            padding: 0;
            add: (Label new
                text: icon;
                alignment: #center;
                verticalAlignment: #center;
                fontSize: 22;
                fontFamily: 'MaterialIcons';
                color: '#FFFFFF';
                yourself);
            yourself);
        add: (VerticalStack new
            spacing: 2;
            verticalAlignment: #center;
            add: (Label new text: caption; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            add: (Label new text: value; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            yourself);
        yourself
]

ShellMixedSampleApp >> counterCard: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        padding: 20;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 12;
            add: (Label new
                text: 'Each flyout item and tab has its own MainPage, with its own count.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            add: (Button new
                text: (self counterLabelFor: model);
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '#512BD4';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '#FFFFFF';
                alignment: #stretch;
                onTap: [ dispatch value: #counterClicked ];
                yourself);
            yourself);
        yourself
]
