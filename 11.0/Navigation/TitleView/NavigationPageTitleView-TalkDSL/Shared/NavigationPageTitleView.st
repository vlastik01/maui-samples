"NavigationPage TitleView demos — menu, cross-platform cycle, iOS/Android extended."
SmalltalkMVUApp subclass: #NavigationPageTitleViewApp
    instanceVariableNames: ''
    classVariableNames: ''.

NavigationPageTitleViewApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #route -> #menu.
        #titleViewIndex -> 0.
        #navTransition -> #none.
        #searchText -> ''.
        #isDarkTheme -> false
    }
]

NavigationPageTitleViewApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType idx |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #openTitleView -> [
            NavStackChrome withNav: #push model: (
                (model at: #titleViewIndex putImmutable: 0) at: #route putImmutable: #titleView
            )
        ].
        #openIosExtended -> [
            NavStackChrome withNav: #push model: (model at: #route putImmutable: #iosExtended)
        ].
        #openAndroidExtended -> [
            NavStackChrome withNav: #push model: (model at: #route putImmutable: #androidExtended)
        ].
        #returnMenu -> [
            NavStackChrome withNav: #pop model: (model at: #route putImmutable: #menu)
        ].
        #cycleTitleView -> [
            idx := (model at: #titleViewIndex) + 1.
            (idx > 15)
                ifTrue: [ model at: #titleViewIndex putImmutable: 1 ]
                ifFalse: [ model at: #titleViewIndex putImmutable: idx ]
        ].
        #setSearch -> [
            model at: #searchText putImmutable: ((msg at: #value) asString)
        ].
        #_ -> [ model ]
    }
]

NavigationPageTitleViewApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route body |
    route := (model at: #route) asString.
    body := route match: #{
        #titleView -> [ self titleViewBody: model dispatch: dispatch ].
        #iosExtended -> [ self iosExtendedBody: model dispatch: dispatch ].
        #androidExtended -> [ self androidExtendedBody: model dispatch: dispatch ].
        #_ -> [ self menuBody: model dispatch: dispatch ]
    }.
    ^ VerticalStack new
        spacing: 0;
        pageKey: (model at: #route);
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (self chromeFor: model dispatch: dispatch);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

NavigationPageTitleViewApp >> chromeFor: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route |
    route := (model at: #route) asString.
    (route = 'titleView') ifTrue: [ ^ self titleViewChrome: model dispatch: dispatch ].
    (route = 'iosExtended') ifTrue: [ ^ self iosChrome: model dispatch: dispatch ].
    (route = 'androidExtended') ifTrue: [ ^ self androidChrome: model dispatch: dispatch ].
    ^ self menuChrome
]

NavigationPageTitleViewApp >> menuChrome [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        padding: '8,8,8,4';
        add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
        add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: (Label new text: 'Menu'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
        yourself
]

NavigationPageTitleViewApp >> backButton: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
        text: '‹';
        fontSize: 32;
        color: '#17151F';
        width: 44;
        alignment: #center;
        dock: #left;
        onTap: [ dispatch value: #returnMenu ];
        yourself
]

NavigationPageTitleViewApp >> titleViewChrome: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        padding: '4,4,8,4';
        add: (self backButton: dispatch);
        add: (Card new width: 8; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: ((self titleViewWidgetFor: model) margin: '0,0,8,0'; verticalAlignment: #center; yourself);
        yourself
]

NavigationPageTitleViewApp >> iosChrome: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        backgroundColor: '#F6F5FA';
        spacing: 0;
        add: (DockPanel new
            padding: '8,8,8,0';
            add: (self backButton: dispatch);
            add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
            add: (Label new text: 'My Page Title'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; alignment: #start; yourself);
            yourself);
        add: (VerticalStack new
            padding: '12,5';
            add: (TextField new
                searchBar;
                placeholder: 'Search';
                text: ((model at: #searchText) asString);
                backgroundColor: '#EFEDF6';
                placeholderColor: '#6B6682';
                foregroundColor: '#17151F';
                cornerRadius: 10;
                onChange: [ :val | dispatch value: #{ #type -> #setSearch. #value -> val } ];
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> androidChrome: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        backgroundColor: '#F6F5FA';
        spacing: 0;
        add: (DockPanel new
            padding: '8,4,8,0';
            add: (self backButton: dispatch);
            add: (Card new width: 44; height: 1; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
            add: (VerticalStack new
                height: 70;
                padding: 5;
                spacing: 2;
                add: (Label new text: 'My TitleView'; fontSize: 18; fontFamily: 'InterBold'; color: '#17151F'; alignment: #center; yourself);
                add: (TextField new
                    searchBar;
                    placeholder: 'Search';
                    text: ((model at: #searchText) asString);
                    backgroundColor: '#EFEDF6';
                    placeholderColor: '#6B6682';
                    foregroundColor: '#17151F';
                    cornerRadius: 10;
                    onChange: [ :val | dispatch value: #{ #type -> #setSearch. #value -> val } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> titleViewNameFor: model [
    <protocol: 'helpers'>
    | i |
    i := model at: #titleViewIndex.
    (i = 0) ifTrue: [ ^ 'Slider' ].
    (i = 1) ifTrue: [ ^ 'SearchBar' ].
    (i = 2) ifTrue: [ ^ 'ActivityIndicator' ].
    (i = 3) ifTrue: [ ^ 'BoxView' ].
    (i = 4) ifTrue: [ ^ 'Button' ].
    (i = 5) ifTrue: [ ^ 'DatePicker' ].
    (i = 6) ifTrue: [ ^ 'Editor' ].
    (i = 7) ifTrue: [ ^ 'Entry' ].
    (i = 8) ifTrue: [ ^ 'Image' ].
    (i = 9) ifTrue: [ ^ 'Label' ].
    (i = 10) ifTrue: [ ^ 'Picker' ].
    (i = 11) ifTrue: [ ^ 'ProgressBar' ].
    (i = 12) ifTrue: [ ^ 'Slider' ].
    (i = 13) ifTrue: [ ^ 'Stepper' ].
    (i = 14) ifTrue: [ ^ 'Switch' ].
    ^ 'TimePicker'
]

NavigationPageTitleViewApp >> titleViewCaptionFor: model [
    <protocol: 'helpers'>
    | i |
    i := model at: #titleViewIndex.
    (i = 0) ifTrue: [ ^ 'Set in XAML' ].
    ^ 'View ' , i asString , ' of 15'
]

NavigationPageTitleViewApp >> titleViewWidgetFor: model [
    <protocol: 'ui-views'>
    | i |
    i := model at: #titleViewIndex.
    (i = 1) ifTrue: [
        ^ TextField new searchBar; placeholder: 'Search'; width: 260; height: 36; yourself
    ].
    (i = 2) ifTrue: [
        ^ ProgressBar new progress: 0.35; width: 120; height: 8; yourself
    ].
    (i = 3) ifTrue: [
        ^ Card new width: 120; height: 28; cornerRadius: 8; backgroundColor: '#F43F5E'; borderThickness: 0; yourself
    ].
    (i = 4) ifTrue: [
        ^ Button new text: 'Save'; padding: '16,6'; cornerRadius: 10; backgroundColor: '#512BD4'; foregroundColor: '#FFFFFF'; fontFamily: 'InterSemiBold'; yourself
    ].
    (i = 5) ifTrue: [
        ^ DatePicker new width: 200; yourself
    ].
    (i = 6) ifTrue: [
        ^ TextField new multiline; placeholder: 'Enter text in Editor'; width: 260; height: 40; yourself
    ].
    (i = 7) ifTrue: [
        ^ TextField new placeholder: 'Enter text in Entry'; width: 260; yourself
    ].
    (i = 8) ifTrue: [
        ^ Image new source: 'coffee.png'; height: 44; width: 44; yourself
    ].
    (i = 9) ifTrue: [
        ^ Label new text: 'Label text'; fontSize: 16; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself
    ].
    (i = 10) ifTrue: [
        ^ Picker new title: 'Picker'; width: 200; yourself
    ].
    (i = 11) ifTrue: [
        ^ ProgressBar new progress: 0.5; width: 200; yourself
    ].
    (i = 13) ifTrue: [
        ^ Stepper new yourself
    ].
    (i = 14) ifTrue: [
        ^ Switch new isOn: true; foregroundColor: '#512BD4'; yourself
    ].
    (i = 15) ifTrue: [
        ^ Label new text: '12:00 PM'; fontSize: 16; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself
    ].
    "0 and 12 — Slider"
    ^ Slider new width: 260; height: 44; value: 0.4; yourself
]

NavigationPageTitleViewApp >> menuBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'NAVIGATIONPAGE · TITLEVIEW'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Title views'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'Any view can take the place of the title in the navigation bar. Pick a demo to try one.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (self demoCard: 'Cross-platform' caption: 'All platforms. Swap 15 different views into the navigation bar.' button: 'Cross-Platform TitleView' icon: '' primary: true onTap: [ dispatch value: #openTitleView ]);
            add: (self demoCard: 'iOS extended' caption: 'iOS only. A large title, no separator, and a search bar under the bar. Android shows a standard bar.' button: 'iOS Extended TitleView' icon: '' primary: false onTap: [ dispatch value: #openIosExtended ]);
            add: (self demoCard: 'Android extended' caption: 'Android only. A title and a search bar in a 70-high TitleView. iOS clips it to its 44-point bar.' button: 'Android Extended TitleView' icon: '' primary: false onTap: [ dispatch value: #openAndroidExtended ]);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> demoCard: title caption: caption button: button icon: icon primary: primary onTap: onTap [
    <protocol: 'ui-views'>
    | bg fg |
    bg := primary ifTrue: [ '#512BD4' ] ifFalse: [ '#ECE7FF' ].
    fg := primary ifTrue: [ '#FFFFFF' ] ifFalse: [ '#2A1077' ].
    ^ Card new
        padding: 14;
        cornerRadius: 18;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 14;
            add: (DockPanel new
                spacing: 14;
                add: (Card new
                    dock: #left;
                    width: 44;
                    height: 44;
                    cornerRadius: 12;
                    padding: 0;
                    backgroundColor: '#ECE7FF';
                    borderThickness: 0;
                    verticalAlignment: #start;
                    add: (Label new text: icon; alignment: #center; verticalAlignment: #center; fontSize: 24; fontFamily: 'MaterialIcons'; color: '#2A1077'; yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    verticalAlignment: #center;
                    add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                    add: (Label new text: caption; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                    yourself);
                yourself);
            add: (Button new
                text: button;
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: bg;
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: fg;
                alignment: #stretch;
                onTap: onTap;
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> titleViewBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #titleView;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'NAVIGATIONPAGE.TITLEVIEW'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Cross-platform TitleView'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'Starts with a Slider set in XAML. Tap Cycle TitleView to replace it from code with each of 15 views.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new text: 'NOW IN THE NAVIGATION BAR'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            width: 44;
                            height: 44;
                            cornerRadius: 12;
                            padding: 0;
                            backgroundColor: '#ECE7FF';
                            borderThickness: 0;
                            add: (Label new text: ''; alignment: #center; verticalAlignment: #center; fontSize: 24; fontFamily: 'MaterialIcons'; color: '#2A1077'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            verticalAlignment: #center;
                            add: (Label new text: (self titleViewNameFor: model); fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                            add: (Label new text: (self titleViewCaptionFor: model); fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        padding: '12,8';
                        cornerRadius: 10;
                        backgroundColor: '#EFEDF6';
                        borderThickness: 0;
                        add: (Label new text: 'NavigationPage.SetTitleView(this, view)'; fontSize: 14; fontFamily: 'Menlo'; color: '#17151F'; yourself);
                        yourself);
                    add: (Button new
                        text: 'Cycle TitleView';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '#512BD4';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '#FFFFFF';
                        alignment: #stretch;
                        onTap: [ dispatch value: #cycleTitleView ];
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '#EFEDF6';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (Label new
                    text: 'Many views won''t appear in the navigation bar unless you set their WidthRequest and HeightRequest.';
                    fontSize: 14; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> iosExtendedBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #iosExtended;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'IOS · NAVIGATIONPAGE'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Extended navigation bar'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'The separator at the bottom of the navigation bar has been removed.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new text: 'IOS-SPECIFIC, SET ON IOSNAVIGATIONPAGE'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (self codeChip: 'PrefersLargeTitles="true"' caption: 'Shows the page title in a large font.');
                    add: (self codeChip: 'HideNavigationBarSeparator="true"' caption: 'Removes the line, so the search bar blends into the navigation bar.');
                    add: (Button new
                        text: 'Return to Menu';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '#512BD4';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '#FFFFFF';
                        alignment: #stretch;
                        onTap: [ dispatch value: #returnMenu ];
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '#EFEDF6';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (Label new
                    text: 'These properties only apply on iOS. On Android, the page shows a standard navigation bar with the search bar below it.';
                    fontSize: 14; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> androidExtendedBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #androidExtended;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'ANDROID · NAVIGATIONPAGE.TITLEVIEW'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Extended TitleView'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'The TitleView on the NavigationPage demonstrates Android-specific customization.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new text: 'IN THE NAVIGATION BAR'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (self codeChip: 'NavigationPage.TitleView' caption: 'A layout with a Label and a SearchBar, 70 units high.');
                    add: (self codeChip: 'BarBackgroundColor, BarTextColor' caption: 'Set on AndroidNavigationPage to match the bar to the page.');
                    add: (Button new
                        text: 'Return to Menu';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '#512BD4';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '#FFFFFF';
                        alignment: #stretch;
                        onTap: [ dispatch value: #returnMenu ];
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '#EFEDF6';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (Label new
                    text: 'Designed for Android. On iOS, the navigation bar is 44 points high, so this 70-unit-high TitleView is clipped.';
                    fontSize: 14; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            yourself);
        yourself
]

NavigationPageTitleViewApp >> codeChip: code caption: caption [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 6;
        add: (Card new
            padding: '12,8';
            cornerRadius: 10;
            backgroundColor: '#EFEDF6';
            borderThickness: 0;
            add: (Label new text: code; fontSize: 14; fontFamily: 'Menlo'; color: '#17151F'; yourself);
            yourself);
        add: (Label new text: caption; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
        yourself
]
