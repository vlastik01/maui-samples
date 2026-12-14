"Main page — constructor date."
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #date -> ('' nowUniversalSortableString).
        #isDarkTheme -> false
    }
]

MainPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ model
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'PASS DATA · PAGE CONSTRUCTOR';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Main Page'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The app passed the launch time to this page''s constructor. Tap Next Page to pass a contact to the next page as its BindingContext.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 12;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Passed to the constructor';
                                verticalAlignment: #center;
                                fontSize: 17;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        add: (Card new
                            padding: '8,4';
                            cornerRadius: 8;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #start;
                            borderThickness: 0;
                            add: (Label new text: 'new MainPage(string date)'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        height: 1;
                        padding: 0;
                        borderThickness: 0;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Date'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        add: (Label new text: (model at: #date) asString; fontSize: 22; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: 'Next Page';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                alignment: #stretch;
                onTap: [ dispatch value: #navigateButtonClicked ];
                yourself);
            yourself);
        yourself
]

"Second page — BindingContext contact."
SmalltalkMVUApp subclass: #SecondPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SecondPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #initials -> ''.
        #name -> ''.
        #age -> ''.
        #occupation -> ''.
        #country -> ''.
        #isDarkTheme -> false
    }
]

SecondPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ model
]

SecondPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #second;
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'PASS DATA · BINDINGCONTEXT';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Second Page'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Main Page set this page''s BindingContext to a Contact before pushing it. The labels below bind to its properties.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 12;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Passed as BindingContext';
                                verticalAlignment: #center;
                                fontSize: 17;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        add: (Card new
                            padding: '8,4';
                            cornerRadius: 8;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #start;
                            borderThickness: 0;
                            add: (Label new text: 'secondPage.BindingContext = contact'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        height: 1;
                        padding: 0;
                        borderThickness: 0;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        yourself);
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            cornerRadius: 28;
                            width: 56;
                            height: 56;
                            backgroundColor: '#4521C2';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: (model at: #initials) asString;
                                alignment: #center;
                                verticalAlignment: #center;
                                fontSize: 20;
                                fontFamily: 'InterSemiBold';
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            verticalAlignment: #center;
                            add: (Label new text: 'Name'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            add: (Label new text: (model at: #name) asString; fontSize: 22; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 0;
                        add: (DockPanel new
                            spacing: 16;
                            height: 44;
                            add: (Label new
                                dock: #left;
                                text: 'Age';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #age) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        add: (Card new height: 1; padding: 0; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}'; yourself);
                        add: (DockPanel new
                            spacing: 16;
                            height: 44;
                            add: (Label new
                                dock: #left;
                                text: 'Occupation';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #occupation) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        add: (Card new height: 1; padding: 0; borderThickness: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}'; yourself);
                        add: (DockPanel new
                            spacing: 16;
                            height: 44;
                            add: (Label new
                                dock: #left;
                                text: 'Country';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #country) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: 'Previous Page';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                alignment: #stretch;
                onTap: [ dispatch value: #navigateButtonClicked ];
                yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — PassingDataApp."
SmalltalkMVUApp subclass: #PassingDataApp
    instanceVariableNames: ''
    classVariableNames: ''.

PassingDataApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #main).
        #navTransition -> #none.
        #date -> ('' nowUniversalSortableString).
        #initials -> ''.
        #name -> ''.
        #age -> ''.
        #occupation -> ''.
        #country -> ''.
        #isDarkTheme -> false
    }
]

PassingDataApp >> update: msg model: model [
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
                    next := model at: #name putImmutable: 'Jane Doe'.
                    next := next at: #initials putImmutable: 'JD'.
                    next := next at: #age putImmutable: '30'.
                    next := next at: #occupation putImmutable: 'Developer'.
                    next := next at: #country putImmutable: 'USA'.
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #second))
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
        #_ -> [ model ]
    }
]

PassingDataApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #second -> [ SecondPageApp new view: model dispatch: dispatch ].
        #_ -> [ MainPageApp new view: model dispatch: dispatch ]
    }.
    ^ VerticalStack new
        spacing: 0;
        pageKey: page;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (self navBar: model dispatch: dispatch);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

PassingDataApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page title |
    stack := model at: #stack.
    page := stack at: (stack size).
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

PassingDataApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ 'Main Page' ].
    (name = 'second') ifTrue: [ ^ 'Second Page' ].
    ^ name
]
