"Login flow: NavigationPage InsertPageBefore + PopAsync / PopToRootAsync."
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
            NavStackChrome withNav: #push model: (model at: #stack putImmutable: (stack addImmutable: #signup))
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

LoginNavigationApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'signup') ifTrue: [ ^ 'Sign Up' ].
    (name = 'main') ifTrue: [ ^ 'Main Page' ].
    ^ 'Login'
]

LoginNavigationApp >> fieldLabel: text [
    <protocol: 'ui-views'>
    ^ Label new
        text: text;
        fontSize: 13;
        fontFamily: 'InterSemiBold';
        characterSpacing: 1;
        color: '#5B5670';
        yourself
]

LoginNavigationApp >> field: text placeholder: placeholder password: password key: key msg: msg dispatch: dispatch [
    <protocol: 'ui-views'>
    | field |
    field := TextField new
        text: text;
        placeholder: placeholder;
        focusKey: key;
        backgroundColor: '#EAE7F3';
        fontSize: 16;
        fontFamily: 'InterRegular';
        foregroundColor: '#17151F';
        placeholderColor: '#6B6682';
        onChange: [ :val | dispatch value: #{ #type -> msg. #value -> val } ];
        yourself.
    password ifTrue: [ field isPassword: true ].
    ^ field
]

LoginNavigationApp >> primaryButton: text msg: msg dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Button new
        text: text;
        padding: '20,12';
        margin: '0,12,0,0';
        cornerRadius: 14;
        backgroundColor: '#512BD4';
        fontSize: 16;
        fontFamily: 'InterSemiBold';
        foregroundColor: '#FFFFFF';
        alignment: #stretch;
        onTap: [ dispatch value: msg ];
        yourself
]

LoginNavigationApp >> errorLabel: text [
    <protocol: 'ui-views'>
    ^ Label new
        text: text;
        alignment: #center;
        fontSize: 14;
        fontFamily: 'InterSemiBold';
        color: '#BE123C';
        yourself
]

LoginNavigationApp >> hintRow: glyph text: text [
    <protocol: 'ui-views'>
    ^ Card new
        padding: '14,10';
        cornerRadius: 12;
        backgroundColor: '#EFEDF6';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (DockPanel new
            horizontalSpacing: 12;
            verticalSpacing: 0;
            add: (Label new
                text: glyph;
                fontSize: 20;
                fontFamily: 'MaterialIcons';
                color: '#5B5670';
                dock: #left;
                alignment: #center;
                yourself);
            add: (Label new
                text: text;
                fontSize: 14;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        yourself
]

LoginNavigationApp >> todayRow: glyph color: color title: title caption: caption [
    <protocol: 'ui-views'>
    ^ DockPanel new
        horizontalSpacing: 14;
        verticalSpacing: 0;
        add: (Card new
            width: 44;
            height: 44;
            padding: 0;
            cornerRadius: 12;
            backgroundColor: color;
            borderThickness: 0;
            dock: #left;
            add: (Label new
                text: glyph;
                alignment: #center;
                fontSize: 22;
                fontFamily: 'MaterialIcons';
                color: '#FFFFFF';
                yourself);
            yourself);
        add: (VerticalStack new
            spacing: 2;
            add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: (Label new text: caption; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            yourself);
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
    ((page asString) = 'login')
        ifTrue: [
            right := Label new
                text: 'Sign Up';
                fontSize: 17;
                fontFamily: 'InterRegular';
                color: '#17151F';
                dock: #right;
                alignment: #center;
                onTap: [ dispatch value: #pushSignUp ];
                yourself
        ].
    ((page asString) = 'main')
        ifTrue: [
            right := Label new
                text: 'Logout';
                fontSize: 17;
                fontFamily: 'InterRegular';
                color: '#17151F';
                dock: #right;
                alignment: #center;
                onTap: [ dispatch value: #logout ];
                yourself
        ].
    (right == nil) ifTrue: [
        right := Card new width: 72; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself
    ].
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

LoginNavigationApp >> loginBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: '20,8,20,24';
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'NAVIGATIONPAGE · INSERTPAGEBEFORE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '#512BD4';
                yourself);
            add: (Label new text: 'Login'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
            add: (Label new
                text: 'Log in to swap this page for the main page with InsertPageBefore and PopAsync. New here? Tap Sign Up.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (self fieldLabel: 'USERNAME');
                add: (self field: (model at: #username) asString placeholder: 'username' password: false key: #loginUser msg: #setUsername dispatch: dispatch);
                add: (self fieldLabel: 'PASSWORD');
                add: (self field: (model at: #password) asString placeholder: 'password' password: true key: #loginPass msg: #setPassword dispatch: dispatch);
                add: (self primaryButton: 'Login' msg: #login dispatch: dispatch);
                add: (self errorLabel: (model at: #message) asString);
                yourself);
            yourself);
        add: (self hintRow: '' text: 'Demo account: Xamarin / password');
        yourself
]

LoginNavigationApp >> signUpBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: '20,8,20,24';
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'NAVIGATIONPAGE · POPTOROOTASYNC';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '#512BD4';
                yourself);
            add: (Label new text: 'Sign Up'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
            add: (Label new
                text: 'Create an account to sign in. The app inserts the main page at the root of the stack, then pops to it.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                add: (self fieldLabel: 'USERNAME');
                add: (self field: (model at: #username) asString placeholder: 'username' password: false key: #signUser msg: #setUsername dispatch: dispatch);
                add: (self fieldLabel: 'PASSWORD');
                add: (self field: (model at: #password) asString placeholder: 'password' password: true key: #signPass msg: #setPassword dispatch: dispatch);
                add: (self fieldLabel: 'EMAIL ADDRESS');
                add: (self field: (model at: #email) asString placeholder: 'name@example.com' password: false key: #signEmail msg: #setEmail dispatch: dispatch);
                add: (self primaryButton: 'Sign Up' msg: #signUp dispatch: dispatch);
                add: (self errorLabel: (model at: #message) asString);
                yourself);
            yourself);
        add: (self hintRow: '' text: 'Any username and password work, as long as the email address contains @.');
        yourself
]

LoginNavigationApp >> mainBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: '20,8,20,24';
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'NAVIGATIONPAGE · INSERTPAGEBEFORE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '#512BD4';
                yourself);
            add: (Label new text: 'Main Page'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
            add: (Label new
                text: 'The login page is no longer on the navigation stack, so there''s no back button. Tap Logout to insert it before this page and pop back to it.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                yourself);
            yourself);
        add: (Card new
            padding: '20,18';
            cornerRadius: 24;
            backgroundBrushStart: '#4521C2';
            backgroundBrushEnd: '#2563EB';
            borderThickness: 0;
            add: (DockPanel new
                horizontalSpacing: 12;
                verticalSpacing: 0;
                add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; dock: #right; yourself);
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new text: 'Welcome!'; fontSize: 22; fontFamily: 'InterSemiBold'; color: '#FFFFFF'; yourself);
                    add: (Label new text: 'You''re signed in. Here''s your day at a glance.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#E6FFFFFF'; yourself);
                    yourself);
                yourself);
            yourself);
        add: (Card new
            padding: '16,14';
            cornerRadius: 18;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 14;
                add: (Label new
                    text: 'TODAY';
                    fontSize: 13;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1;
                    color: '#5B5670';
                    yourself);
                add: (self todayRow: '' color: '#3B82F6' title: 'Design review' caption: '10:00 – 10:45 · Room 4');
                add: (self todayRow: '' color: '#0D9488' title: 'Write the release notes' caption: 'Due today');
                add: (self todayRow: '' color: '#EA580C' title: '3 unread messages' caption: 'From your team');
                yourself);
            yourself);
        yourself
]

LoginNavigationApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := self loginBody: model dispatch: dispatch.
    ((page asString) = 'signup') ifTrue: [ body := self signUpBody: model dispatch: dispatch ].
    ((page asString) = 'main') ifTrue: [ body := self mainBody: model dispatch: dispatch ].
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (self navBar: model dispatch: dispatch);
        add: (NavStackChrome applyToScroll: (ScrollView new
            backgroundColor: '#F6F5FA';
            add: body;
            yourself) model: model);
        yourself
]
