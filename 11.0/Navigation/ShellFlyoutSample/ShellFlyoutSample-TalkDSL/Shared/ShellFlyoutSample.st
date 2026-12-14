"Shell Flyout — AppShell FlyoutItems One..Four, each with its own MainPage + count."
SmalltalkMVUApp subclass: #ShellFlyoutSampleApp
    instanceVariableNames: ''
    classVariableNames: ''.

ShellFlyoutSampleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isFlyoutOpen -> false.
        #route -> 'One'.
        #countOne -> 0.
        #countTwo -> 0.
        #countThree -> 0.
        #countFour -> 0.
        #isDarkTheme -> false
    }
]

ShellFlyoutSampleApp >> update: msg model: model [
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
        #selectMenuItem -> [
            next := model at: #route putImmutable: (msg at: #value) asString.
            next at: #isFlyoutOpen putImmutable: false
        ].
        #counterClicked -> [
            key := self countKeyForRoute: (model at: #route) asString.
            count := (model at: key) + 1.
            model at: key putImmutable: count
        ].
        #_ -> [ model ]
    }
]

ShellFlyoutSampleApp >> countKeyForRoute: route [
    <protocol: 'helpers'>
    (route = 'Two') ifTrue: [ ^ #countTwo ].
    (route = 'Three') ifTrue: [ ^ #countThree ].
    (route = 'Four') ifTrue: [ ^ #countFour ].
    ^ #countOne
]

ShellFlyoutSampleApp >> countFor: model [
    <protocol: 'helpers'>
    ^ model at: (self countKeyForRoute: (model at: #route) asString)
]

ShellFlyoutSampleApp >> counterLabelFor: model [
    <protocol: 'helpers'>
    | count |
    count := self countFor: model.
    (count = 0) ifTrue: [ ^ 'Click me' ].
    (count = 1) ifTrue: [ ^ 'Clicked 1 time' ].
    ^ 'Clicked ' , count asString , ' times'
]

ShellFlyoutSampleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Flyout new
        isOpen: ((model at: #isFlyoutOpen) == true);
        paneWidth: 300;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (self flyoutPane: model dispatch: dispatch);
        detail: (self detailPage: model dispatch: dispatch);
        yourself
]

ShellFlyoutSampleApp >> flyoutPane: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route |
    route := (model at: #route) asString.
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#FFFFFF';
        userAppTheme: #light;
        add: (self flyoutHeader);
        add: (self flyoutItem: 'One' icon: '' selected: (route = 'One') dispatch: dispatch);
        add: (self flyoutItem: 'Two' icon: '' selected: (route = 'Two') dispatch: dispatch);
        add: (self flyoutItem: 'Three' icon: '' selected: (route = 'Three') dispatch: dispatch);
        add: (self flyoutItem: 'Four' icon: '' selected: (route = 'Four') dispatch: dispatch);
        yourself
]

ShellFlyoutSampleApp >> flyoutHeader [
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
        add: (Label new text: 'Shell flyout'; fontSize: 22; fontFamily: 'InterBold'; color: '#17151F'; yourself);
        add: (Label new
            text: 'Four FlyoutItems, each with one page.';
            fontSize: 13;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            yourself);
        yourself
]

ShellFlyoutSampleApp >> flyoutItem: title icon: icon selected: selected dispatch: dispatch [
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
        onTap: [ dispatch value: #{ #type -> #selectMenuItem. #value -> title } ];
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

ShellFlyoutSampleApp >> detailPage: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route heroTitle |
    route := (model at: #route) asString.
    "Shell ContentPage Title is the FlyoutItem title; hero uses OnAppearing 'Page {Title}'."
    heroTitle := 'Page ' , route.
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: route dispatch: dispatch) dock: #top; yourself);
        add: (ScrollView new
            pageKey: #main;
            backgroundColor: '#F6F5FA';
            add: (VerticalStack new
                spacing: 16;
                padding: '20,8,20,24';
                add: (self heroCard: heroTitle);
                add: (self hierarchyCard: route);
                add: (self counterCard: model dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

ShellFlyoutSampleApp >> navBar: title dispatch: dispatch [
    <protocol: 'ui-views'>
    "Shell ContentPage chrome: hamburger + centered title (MAUI Shell toolbar)."
    ^ Card new
        padding: '4,4';
        cornerRadius: 0;
        backgroundColor: '#FFFFFF';
        borderThickness: 0;
        add: (DockPanel new
            spacing: 0;
            add: (Hamburger new
                dock: #left;
                color: '#512BD4';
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

ShellFlyoutSampleApp >> heroCard: title [
    <protocol: 'ui-views'>
    "MAUI MainPage hero: HeroStart→HeroEnd gradient + soft Ellipse accents."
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
                            text: 'Shell · Flyout';
                            fontSize: 12;
                            fontFamily: 'InterSemiBold';
                            characterSpacing: 0.6;
                            color: '#FFFFFF';
                            yourself);
                        yourself);
                    yourself);
                add: (Label new text: title; fontSize: 28; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                add: (Label new
                    text: 'Open the flyout to switch items. Every item shows its own instance of MainPage.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#E6FFFFFF';
                    yourself);
                yourself);
            yourself);
        yourself
]

ShellFlyoutSampleApp >> hierarchyCard: route [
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
                text: 'WHERE THIS PAGE LIVES';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '#5B5670';
                yourself);
            add: (self hierarchyRow: 'FlyoutItem' value: route icon: '' color: '#7C5CFF' indent: 0);
            add: (self hierarchyRow: 'Tab' value: route icon: '' color: '#3B82F6' indent: 22);
            add: (self hierarchyRow: ('ShellContent · route ' , route , 'Page') value: route icon: '' color: '#0D9488' indent: 44);
            add: (Label new
                text: 'When a FlyoutItem contains a ShellContent directly, Shell wraps it in an implicit Tab.';
                fontSize: 13;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        yourself
]

ShellFlyoutSampleApp >> hierarchyRow: caption value: value icon: icon color: color indent: indent [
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

ShellFlyoutSampleApp >> counterCard: model dispatch: dispatch [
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
                text: 'Each item has its own MainPage, with its own count.';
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
