"Migrated from MAUI LoginPage.xaml + LoginPageViewModel"
SmalltalkMVUApp subclass: #LoginPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

LoginPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

LoginPageApp >> update: msg model: model [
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

LoginPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #login;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'NAVIGATIONPAGE · INSERTPAGEBEFORE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Login'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Log in to swap this page for the main page with InsertPageBefore and PopAsync. New here? Tap Sign Up.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Label new
                        text: 'USERNAME';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (TextField new
                        text: (model at: #username) asString;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setUsername. #value -> val } ];
                        focusKey: #username;
                        placeholder: 'username';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Label new
                        text: 'PASSWORD';
                        margin: '0,8,0,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (TextField new
                        text: (model at: #password) asString;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setPassword. #value -> val } ];
                        focusKey: #password;
                        placeholder: 'password';
                        isPassword: true;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Login';
                        padding: '20,12';
                        margin: '0,12,0,0';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #login ];
                        yourself);
                    add: (Label new
                        text: (model at: #message) asString;
                        alignment: #center;
                        fontSize: 14;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                        yourself);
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
                    add: (HorizontalStack new
                        spacing: 12;
                        add: (Label new
                            text: '';
                            alignment: #center;
                            fontSize: 20;
                            fontFamily: 'MaterialIcons';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: 'Demo account: Xamarin / password';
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

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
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
        #_ -> [ model ]
    }
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'NAVIGATIONPAGE · INSERTPAGEBEFORE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Main Page'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The login page is no longer on the navigation stack, so there''s no back button. Tap Logout to insert it before this page and pop back to it.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: '20,18';
                cornerRadius: 24;
                backgroundBrushStart: '#4521C2';
                backgroundBrushEnd: '#2563EB';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 0;
                add: (VerticalStack new
                    spacing: 8;
                    add: (HorizontalStack new
                        spacing: 12;
                        add: (VerticalStack new
                            spacing: 4;
                            add: (Label new text: 'Welcome!'; fontSize: 22; fontFamily: 'InterSemiBold'; color: '#FFFFFF'; yourself);
                            add: (Label new text: 'You''re signed in. Here''s your day at a glance.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#E6FFFFFF'; yourself);
                            yourself);
                        add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '16,14';
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 14;
                    add: (Label new
                        text: 'TODAY';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '#3B82F6';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Design review'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: '10:00 – 10:45 · Room 4'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '#0D9488';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: 'Write the release notes'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'Due today'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (HorizontalStack new
                            spacing: 14;
                            add: (Card new
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '#EA580C';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                add: (Label new text: '3 unread messages'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'From your team'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SignUpPage.xaml + SignUpPageViewModel"
SmalltalkMVUApp subclass: #SignUpPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SignUpPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SignUpPageApp >> update: msg model: model [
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

SignUpPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #signUp;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'NAVIGATIONPAGE · POPTOROOTASYNC';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Sign Up'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Create an account to sign in. The app inserts the main page at the root of the stack, then pops to it.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Label new
                        text: 'USERNAME';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (TextField new
                        text: (model at: #username) asString;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setUsername. #value -> val } ];
                        focusKey: #username;
                        placeholder: 'username';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Label new
                        text: 'PASSWORD';
                        margin: '0,8,0,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (TextField new
                        text: (model at: #password) asString;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setPassword. #value -> val } ];
                        focusKey: #password;
                        placeholder: 'password';
                        isPassword: true;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Label new
                        text: 'EMAIL ADDRESS';
                        margin: '0,8,0,0';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (TextField new
                        text: (model at: #email) asString;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setEmail. #value -> val } ];
                        focusKey: #email;
                        placeholder: 'name@example.com';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Sign Up';
                        padding: '20,12';
                        margin: '0,12,0,0';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #signUp ];
                        yourself);
                    add: (Label new
                        text: (model at: #message) asString;
                        alignment: #center;
                        fontSize: 14;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                        yourself);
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
                    add: (HorizontalStack new
                        spacing: 12;
                        add: (Label new
                            text: '';
                            alignment: #center;
                            fontSize: 20;
                            fontFamily: 'MaterialIcons';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: 'Any username and password work, as long as the email address contains @.';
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

"NavigationPage InsertPageBefore + PopAsync / PopToRootAsync — LoginNavigationApp."
SmalltalkMVUApp subclass: #LoginNavigationApp
    instanceVariableNames: ''
    classVariableNames: ''.

LoginNavigationApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #login).
        #navTransition -> #none.
        #username -> ''.
        #password -> ''.
        #email -> ''.
        #message -> ''
    }
]

LoginNavigationApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack page |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ msgType match: #{
        #setUsername -> [ model at: #username putImmutable: (msg at: #value) ].
        #setPassword -> [ model at: #password putImmutable: (msg at: #value) ].
        #setEmail -> [ model at: #email putImmutable: (msg at: #value) ].
        #pushSignUp -> [
            NavStackChrome withNav: #push model: (model at: #stack putImmutable: (stack addImmutable: #signUp))
        ].
        #pop -> [
            (stack size > 1)
                ifTrue: [
                    NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                ]
                ifFalse: [ model ]
        ].
        #login -> [
            | user pass next |
            ((page asString) = 'login') ifFalse: [ ^ model ].
            user := (model at: #username) asString.
            pass := (model at: #password) asString.
            ((user = 'Xamarin') and: [ pass = 'password' ])
                ifTrue: [
                    next := model at: #message putImmutable: ''.
                    next := next at: #password putImmutable: ''.
                    next := next at: #stack putImmutable: (#( ) addImmutable: #main).
                    NavStackChrome withNav: #pop model: next
                ]
                ifFalse: [
                    next := model at: #message putImmutable: 'Login failed'.
                    next at: #password putImmutable: ''
                ]
        ].
        #signUp -> [
            | user pass mail next |
            ((page asString) = 'signUp') ifFalse: [ ^ model ].
            user := (model at: #username) asString.
            pass := (model at: #password) asString.
            mail := (model at: #email) asString.
            ((user size > 0) and: [ (pass size > 0) and: [ mail includesSubstring: '@' ] ])
                ifTrue: [
                    next := model at: #message putImmutable: ''.
                    next := next at: #stack putImmutable: (#( ) addImmutable: #main).
                    NavStackChrome withNav: #pop model: next
                ]
                ifFalse: [ model at: #message putImmutable: 'Sign up failed' ]
        ].
        #logout -> [
            | next |
            ((page asString) = 'main') ifFalse: [ ^ model ].
            next := model at: #username putImmutable: ''.
            next := next at: #password putImmutable: ''.
            next := next at: #email putImmutable: ''.
            next := next at: #message putImmutable: ''.
            next := next at: #stack putImmutable: (#( ) addImmutable: #login).
            NavStackChrome withNav: #pop model: next
        ].
        #_ -> [ model ]
    }
]

LoginNavigationApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #signUp -> [ SignUpPageApp new view: model dispatch: dispatch ].
        #_ -> [ LoginPageApp new view: model dispatch: dispatch ]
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

LoginNavigationApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page title right |
    stack := model at: #stack.
    page := stack at: (stack size).
    title := Label new
        text: (self pageTitle: page);
        fontSize: 17;
        fontFamily: 'InterSemiBold';
        color: '#17151F';
        alignment: #center;
        yourself.
    right := (page asString) match: #{
        #login -> [
            Label new
                text: 'Sign Up';
                fontSize: 17;
                fontFamily: 'InterRegular';
                color: '#17151F';
                dock: #right;
                alignment: #center;
                onTap: [ dispatch value: #pushSignUp ];
                yourself
        ].
        #main -> [
            Label new
                text: 'Logout';
                fontSize: 17;
                fontFamily: 'InterRegular';
                color: '#17151F';
                dock: #right;
                alignment: #center;
                onTap: [ dispatch value: #logout ];
                yourself
        ].
        #_ -> [
            Card new width: 72; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself
        ]
    }.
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
                add: right;
                add: title;
                yourself
        ]
        ifFalse: [
            ^ DockPanel new
                horizontalSpacing: 0;
                verticalSpacing: 0;
                backgroundColor: '#F6F5FA';
                add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
                add: right;
                add: title;
                yourself
        ]
]

LoginNavigationApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'login') ifTrue: [ ^ 'Login' ].
    (name = 'main') ifTrue: [ ^ 'Main Page' ].
    (name = 'signUp') ifTrue: [ ^ 'Sign Up' ].
    ^ name
]
