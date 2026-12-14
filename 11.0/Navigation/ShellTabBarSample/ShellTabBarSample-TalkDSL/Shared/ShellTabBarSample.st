"Shell TabBar — four Tabs, each with its own MainPage + count. Flyout disabled."
SmalltalkMVUApp subclass: #ShellTabBarSampleApp
    instanceVariableNames: ''
    classVariableNames: ''.

ShellTabBarSampleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #tab -> 'One'.
        #countOne -> 0.
        #countTwo -> 0.
        #countThree -> 0.
        #countFour -> 0.
        #isDarkTheme -> false
    }
]

ShellTabBarSampleApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType key count |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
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

ShellTabBarSampleApp >> tabIndexFor: model [
    <protocol: 'helpers'>
    | tab |
    tab := (model at: #tab) asString.
    (tab = 'Two') ifTrue: [ ^ 2 ].
    (tab = 'Three') ifTrue: [ ^ 3 ].
    (tab = 'Four') ifTrue: [ ^ 4 ].
    ^ 1
]

ShellTabBarSampleApp >> countKeyFor: model [
    <protocol: 'helpers'>
    | tab |
    tab := (model at: #tab) asString.
    (tab = 'Two') ifTrue: [ ^ #countTwo ].
    (tab = 'Three') ifTrue: [ ^ #countThree ].
    (tab = 'Four') ifTrue: [ ^ #countFour ].
    ^ #countOne
]

ShellTabBarSampleApp >> countFor: model [
    <protocol: 'helpers'>
    ^ model at: (self countKeyFor: model)
]

ShellTabBarSampleApp >> counterLabelFor: model [
    <protocol: 'helpers'>
    | count |
    count := self countFor: model.
    (count = 0) ifTrue: [ ^ 'Click me' ].
    (count = 1) ifTrue: [ ^ 'Clicked 1 time' ].
    ^ 'Clicked ' , count asString , ' times'
]

ShellTabBarSampleApp >> tabGlyphFor: model [
    <protocol: 'helpers'>
    | tab |
    tab := (model at: #tab) asString.
    (tab = 'Two') ifTrue: [ ^ '' ].
    (tab = 'Three') ifTrue: [ ^ '' ].
    (tab = 'Four') ifTrue: [ ^ '' ].
    ^ ''
]

ShellTabBarSampleApp >> contentRouteFor: model [
    <protocol: 'helpers'>
    ^ ((model at: #tab) asString) , 'Page'
]

ShellTabBarSampleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self shellTabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self pageBody: model dispatch: dispatch);
        yourself
]

ShellTabBarSampleApp >> shellTabBar: model dispatch: dispatch [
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
            add: (self tabItem: 'One' icon: 'tab_one.png' selected: (tab = 'One') dispatch: dispatch);
            add: (self tabItem: 'Two' icon: 'tab_two.png' selected: (tab = 'Two') dispatch: dispatch);
            add: (self tabItem: 'Three' icon: 'tab_three.png' selected: (tab = 'Three') dispatch: dispatch);
            add: (self tabItem: 'Four' icon: 'tab_four.png' selected: (tab = 'Four') dispatch: dispatch);
            yourself);
        yourself
]

ShellTabBarSampleApp >> tabItem: title icon: icon selected: selected dispatch: dispatch [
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

ShellTabBarSampleApp >> pageBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab index |
    tab := (model at: #tab) asString.
    index := self tabIndexFor: model.
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'SHELL · TABBAR';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '#512BD4';
                    yourself);
                add: (Label new text: ('Tab ' , tab); fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'AppShell has a TabBar with four Tabs. Each Tab''s ShellContent creates a MainPage when you first open it. Tap a tab to switch pages.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    yourself);
                yourself);
            add: (self selectedTabCard: model);
            add: (self counterCard: model dispatch: dispatch);
            yourself);
        yourself
]

ShellTabBarSampleApp >> selectedTabCard: model [
    <protocol: 'ui-views'>
    | tab index |
    tab := (model at: #tab) asString.
    index := self tabIndexFor: model.
    ^ Card new
        padding: 20;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 16;
            add: (DockPanel new
                spacing: 14;
                add: (Card new
                    dock: #left;
                    width: 56;
                    height: 56;
                    cornerRadius: 16;
                    padding: 0;
                    backgroundColor: '#ECE7FF';
                    borderThickness: 0;
                    add: (Label new
                        text: (self tabGlyphFor: model);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 28;
                        fontFamily: 'MaterialIcons';
                        color: '#512BD4';
                        yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    verticalAlignment: #center;
                    add: (Label new text: 'Selected tab'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                    add: (Label new text: ('Tab ' , index asString , ' of 4'); fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                    yourself);
                yourself);
            add: (Card new height: 1; backgroundColor: '#E3E0EC'; borderThickness: 0; yourself);
            add: (Label new
                text: 'SHELL HIERARCHY';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '#5B5670';
                yourself);
            add: (self hierarchyRow: 'TabBar' detail: 'The bottom tab bar of AppShell' icon: '' indent: 0);
            add: (self hierarchyRow: 'Tab' detail: ('Title="' , tab , '"') icon: '' indent: 20);
            add: (self hierarchyRow: 'ShellContent' detail: ('Route="' , (self contentRouteFor: model) , '"') icon: '' indent: 40);
            add: (self mainPageChip: 60);
            yourself);
        yourself
]

ShellTabBarSampleApp >> hierarchyRow: caption detail: detail icon: icon indent: indent [
    <protocol: 'ui-views'>
    ^ DockPanel new
        spacing: 12;
        padding: ((indent asString) , ',0,0,0');
        add: (Label new
            dock: #left;
            text: icon;
            fontSize: 20;
            fontFamily: 'MaterialIcons';
            color: '#512BD4';
            verticalAlignment: #start;
            yourself);
        add: (VerticalStack new
            spacing: 0;
            add: (Label new text: caption; fontSize: 15; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: (Label new text: detail; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            yourself);
        yourself
]

ShellTabBarSampleApp >> mainPageChip: indent [
    <protocol: 'ui-views'>
    ^ Card new
        padding: '10,8';
        cornerRadius: 12;
        backgroundColor: '#ECE7FF';
        borderThickness: 0;
        margin: ((indent asString) , ',0,0,0');
        add: (DockPanel new
            spacing: 12;
            add: (Label new
                dock: #left;
                text: '';
                fontSize: 20;
                fontFamily: 'MaterialIcons';
                color: '#512BD4';
                verticalAlignment: #start;
                yourself);
            add: (VerticalStack new
                spacing: 0;
                add: (Label new text: 'MainPage'; fontSize: 15; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                add: (Label new text: 'This page'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            yourself);
        yourself
]

ShellTabBarSampleApp >> counterCard: model dispatch: dispatch [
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
                text: 'Shell keeps each tab''s page once it''s created, so each tab counts its own clicks.';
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
