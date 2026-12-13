"Hierarchical NavigationPage. One model owns the stack: push, pop, insert, and remove."
SmalltalkMVUApp subclass: #Page1XamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

Page1XamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #page1).
        #navTransition -> #none
    }
]

Page1XamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    ^ msgType match: #{
        #pushPage2 -> [
            NavStackChrome withNav: #push model: (model at: #stack putImmutable: (stack addImmutable: #page2))
        ].
        #pushPage3 -> [
            NavStackChrome withNav: #push model: (model at: #stack putImmutable: (stack addImmutable: #page3))
        ].
        #pop -> [
            (stack size > 1)
                ifTrue: [
                    NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                ]
                ifFalse: [ model ]
        ].
        #popToRoot -> [
            NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (#( ) addImmutable: (stack at: 1)))
        ].
        #insertPage2a -> [
            | has2a built |
            has2a := stack inject: false into: [ :acc :page |
                acc or: [ (page asString) = 'page2a' ]
            ].
            has2a ifTrue: [ ^ model ].
            built := stack inject: #( ) into: [ :acc :page |
                ((page asString) = 'page3')
                    ifTrue: [ (acc addImmutable: #page2a) addImmutable: page ]
                    ifFalse: [ acc addImmutable: page ]
            ].
            model at: #stack putImmutable: built
        ].
        #removePage2 -> [
            | built |
            built := stack inject: #( ) into: [ :acc :page |
                ((page asString) = 'page2')
                    ifTrue: [ acc ]
                    ifFalse: [ acc addImmutable: page ]
            ].
            model at: #stack putImmutable: built
        ].
        #_ -> [ model ]
    }
]

Page1XamlApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'page1') ifTrue: [ ^ 'Page 1' ].
    (name = 'page2') ifTrue: [ ^ 'Page 2' ].
    (name = 'page2a') ifTrue: [ ^ 'Page 2a' ].
    ^ 'Page 3'
]

Page1XamlApp >> countText: count [
    <protocol: 'mvu-helpers'>
    (count = 1) ifTrue: [ ^ '1 page' ].
    ^ (count asString) , ' pages'
]

Page1XamlApp >> primaryButton: text msg: msg dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Button new
        text: text;
        padding: '20,12';
        cornerRadius: 14;
        backgroundColor: '#512BD4';
        fontSize: 16;
        fontFamily: 'InterSemiBold';
        foregroundColor: '#FFFFFF';
        alignment: #stretch;
        onTap: [ dispatch value: msg ];
        yourself
]

Page1XamlApp >> tonalButton: text msg: msg dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Button new
        text: text;
        padding: '20,12';
        cornerRadius: 14;
        backgroundColor: '#ECE7FF';
        fontSize: 16;
        fontFamily: 'InterSemiBold';
        foregroundColor: '#2A1077';
        alignment: #stretch;
        onTap: [ dispatch value: msg ];
        yourself
]

Page1XamlApp >> navBar: model dispatch: dispatch [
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
                add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
                add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
                add: title;
                yourself
        ]
]

Page1XamlApp >> stackRowStack: stack index: index [
    <protocol: 'ui-views'>
    | page current root role bg |
    page := stack at: index.
    current := index = (stack size).
    root := index = 1.
    role := ''.
    current ifTrue: [ role := 'Current page' ].
    (root and: [ current not ]) ifTrue: [ role := 'Root page' ].
    bg := current ifTrue: [ '#ECE7FF' ] ifFalse: [ '#00000000' ].
    ^ Card new
        padding: '10,8';
        cornerRadius: 12;
        borderThickness: 0;
        backgroundColor: bg;
        add: (DockPanel new
            horizontalSpacing: 12;
            verticalSpacing: 0;
            add: (Card new
                width: 30;
                height: 30;
                padding: 0;
                cornerRadius: 9;
                borderThickness: 0;
                backgroundColor: '#EFEDF6';
                dock: #left;
                alignment: #center;
                add: (Label new
                    text: (index asString);
                    fontSize: 14;
                    fontFamily: 'InterSemiBold';
                    color: '#5B5670';
                    alignment: #center;
                    yourself);
                yourself);
            add: (Label new
                text: role;
                fontSize: 13;
                fontFamily: 'InterRegular';
                color: '#5B5670';
                dock: #right;
                alignment: #center;
                yourself);
            add: (Label new
                text: (self pageTitle: page);
                fontSize: 17;
                fontFamily: 'InterSemiBold';
                color: '#17151F';
                alignment: #center;
                yourself);
            yourself);
        yourself
]

Page1XamlApp >> stackCard: model [
    <protocol: 'ui-views'>
    | stack n rows |
    stack := model at: #stack.
    n := stack size.
    rows := VerticalStack new spacing: 4; yourself.
    (n >= 1) ifTrue: [ rows add: (self stackRowStack: stack index: n) ].
    (n >= 2) ifTrue: [ rows add: (self stackRowStack: stack index: (n - 1)) ].
    (n >= 3) ifTrue: [ rows add: (self stackRowStack: stack index: (n - 2)) ].
    (n >= 4) ifTrue: [ rows add: (self stackRowStack: stack index: (n - 3)) ].
    ^ Card new
        padding: '16,14';
        cornerRadius: 18;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 10;
            add: (DockPanel new
                horizontalSpacing: 8;
                verticalSpacing: 0;
                add: (Image new source: 'layers.png'; width: 18; height: 18; aspectFit; dock: #left; alignment: #center; yourself);
                add: (Label new
                    text: (self countText: n);
                    fontSize: 13;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    dock: #right;
                    alignment: #center;
                    yourself);
                add: (Label new
                    text: 'NAVIGATION STACK';
                    fontSize: 13;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1;
                    color: '#5B5670';
                    alignment: #center;
                    yourself);
                yourself);
            add: rows;
            yourself);
        yourself
]

Page1XamlApp >> eyebrow: text [
    <protocol: 'ui-views'>
    ^ Label new
        text: text;
        fontSize: 12;
        fontFamily: 'InterSemiBold';
        characterSpacing: 1.2;
        color: '#512BD4';
        yourself
]

Page1XamlApp >> lead: text [
    <protocol: 'ui-views'>
    ^ Label new
        text: text;
        fontSize: 16;
        fontFamily: 'InterRegular';
        color: '#5B5670';
        yourself
]

Page1XamlApp >> pageChrome: eyebrow title: title lead: lead buttons: buttons [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 16;
        padding: '20,8,20,24';
        add: (VerticalStack new
            spacing: 6;
            add: (self eyebrow: eyebrow);
            add: (Label new text: title; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
            add: (self lead: lead);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            add: buttons;
            yourself);
        yourself
]

Page1XamlApp >> pageBody: page dispatch: dispatch [
    <protocol: 'ui-views'>
    | name |
    name := page asString.
    (name = 'page1') ifTrue: [
        ^ self pageChrome: 'NAVIGATIONPAGE · PUSHASYNC'
            title: 'Page 1'
            lead: 'This is the root page of the NavigationPage. Tap Next Page to push Page 2 onto the navigation stack.'
            buttons: (self primaryButton: 'Next Page' msg: #pushPage2 dispatch: dispatch)
    ].
    (name = 'page2') ifTrue: [
        ^ self pageChrome: 'NAVIGATIONPAGE · PUSHASYNC · POPASYNC'
            title: 'Page 2'
            lead: 'Tap Next Page to push Page 3, or Previous Page to pop this page and return to Page 1.'
            buttons: (VerticalStack new
                spacing: 12;
                add: (self primaryButton: 'Next Page' msg: #pushPage3 dispatch: dispatch);
                add: (self tonalButton: 'Previous Page' msg: #pop dispatch: dispatch);
                yourself)
    ].
    (name = 'page2a') ifTrue: [
        ^ self pageChrome: 'NAVIGATIONPAGE · INSERTPAGEBEFORE'
            title: 'Page 2a'
            lead: 'Page 3 inserted this page into the stack with InsertPageBefore. Tap Next Page to push Page 3, or Previous Page to pop this page.'
            buttons: (VerticalStack new
                spacing: 12;
                add: (self primaryButton: 'Next Page' msg: #pushPage3 dispatch: dispatch);
                add: (self tonalButton: 'Previous Page' msg: #pop dispatch: dispatch);
                yourself)
    ].
    ^ self pageChrome: 'NAVIGATIONPAGE · MANIPULATE THE STACK'
        title: 'Page 3'
        lead: 'Pop back with PopAsync or PopToRootAsync, or change the pages below this one with InsertPageBefore and RemovePage.'
        buttons: (VerticalStack new
            spacing: 12;
            add: (Label new text: 'POP'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
            add: (self tonalButton: 'Previous Page' msg: #pop dispatch: dispatch);
            add: (self tonalButton: 'Return to Root Page' msg: #popToRoot dispatch: dispatch);
            add: (Label new text: 'CHANGE THE STACK'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
            add: (self primaryButton: 'Insert Page 2a Before Page 3' msg: #insertPage2a dispatch: dispatch);
            add: (self primaryButton: 'Remove Page 2' msg: #removePage2 dispatch: dispatch);
            yourself)
]

Page1XamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page |
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (self navBar: model dispatch: dispatch);
        add: (NavStackChrome applyToScroll: (ScrollView new
            backgroundColor: '#F6F5FA';
            add: (VerticalStack new
                spacing: 16;
                padding: '0,0,0,8';
                add: (self pageBody: page dispatch: dispatch);
                add: (self stackCard: model);
                yourself);
            yourself) model: model);
        yourself
]
