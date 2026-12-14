"Modal contact details — PopModalAsync."
SmalltalkMVUApp subclass: #DetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DetailPageApp >> init [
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

DetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #dismissButtonClicked -> [ model at: #page putImmutable: #list ].
        #_ -> [ model ]
    }
]

DetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #detail;
        equalChildren: true;
        spacing: 16;
        padding: '20,16,20,24';
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Card new
                margin: '0,0,0,10';
                cornerRadius: 40;
                width: 80;
                height: 80;
                padding: 0;
                backgroundBrushStart: '#4521C2';
                backgroundBrushEnd: '#2563EB';
                alignment: #start;
                borderThickness: 0;
                add: (Label new
                    text: (model at: #initials) asString;
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 28;
                    fontFamily: 'InterSemiBold';
                    color: '#FFFFFF';
                    yourself);
                yourself);
            add: (Label new
                text: 'MODAL PAGE · POPMODALASYNC';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: (model at: #name) asString; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'This page sits on the modal stack. Tap Dismiss to pop it and return to the list.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (self detailCard: model);
        add: (Spacer new rowWeight: 1; yourself);
        add: (Button new
            text: 'Dismiss';
            padding: '20,12';
            cornerRadius: 14;
            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
            fontSize: 16;
            fontFamily: 'InterSemiBold';
            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
            alignment: #stretch;
            rowWeight: 0;
            onTap: [ dispatch value: #dismissButtonClicked ];
            yourself);
        yourself
]

DetailPageApp >> detailCard: model [
    <protocol: 'ui-views'>
    ^ Card new
        padding: '20,4';
        cornerRadius: 24;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        borderThickness: 1;
        rowWeight: 0;
        add: (VerticalStack new
            spacing: 0;
            add: (self detailRow: 'Age' value: (model at: #age) asString);
            add: (self divider);
            add: (self detailRow: 'Occupation' value: (model at: #occupation) asString);
            add: (self divider);
            add: (self detailRow: 'Country' value: (model at: #country) asString);
            yourself);
        yourself
]

DetailPageApp >> detailRow: label value: value [
    <protocol: 'ui-views'>
    ^ DockPanel new
        height: 52;
        add: (Label new
            text: label;
            dock: #left;
            verticalAlignment: #center;
            fontSize: 16;
            fontFamily: 'InterRegular';
            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
            yourself);
        add: (Label new
            text: value;
            dock: #right;
            alignment: #end;
            verticalAlignment: #center;
            fontSize: 16;
            fontFamily: 'InterSemiBold';
            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
            yourself);
        yourself
]

DetailPageApp >> divider [
    <protocol: 'ui-views'>
    ^ Card new
        height: 1;
        cornerRadius: 0;
        padding: 0;
        borderThickness: 0;
        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        yourself
]

"Contacts list. Tap a row to PushModalAsync the detail page."
SmalltalkMVUApp subclass: #ModalNavigationApp
    instanceVariableNames: ''
    classVariableNames: ''.

ModalNavigationApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #page -> #list.
        #contacts -> (self contacts).
        #initials -> ''.
        #name -> ''.
        #age -> ''.
        #occupation -> ''.
        #country -> ''.
        #isDarkTheme -> false.
        #modalTransition -> #none
    }
]

ModalNavigationApp >> contacts [
    <protocol: 'mvu-lifecycle'>
    | jane john smith kath steve |
    jane := #{ #name -> 'Jane Doe'. #initials -> 'JD'. #age -> 30. #occupation -> 'Developer'. #country -> 'USA' }.
    john := #{ #name -> 'John Doe'. #initials -> 'JD'. #age -> 34. #occupation -> 'Tester'. #country -> 'USA' }.
    smith := #{ #name -> 'John Smith'. #initials -> 'JS'. #age -> 52. #occupation -> 'PM'. #country -> 'UK' }.
    kath := #{ #name -> 'Kath Smith'. #initials -> 'KS'. #age -> 55. #occupation -> 'Business Analyst'. #country -> 'UK' }.
    steve := #{ #name -> 'Steve Smith'. #initials -> 'SS'. #age -> 19. #occupation -> 'Junior Developer'. #country -> 'UK' }.
    ^ (((((#( ) addImmutable: jane) addImmutable: john) addImmutable: smith) addImmutable: kath) addImmutable: steve)
]

ModalNavigationApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #openContact -> [
            | c next |
            c := msg at: #value.
            next := model at: #page putImmutable: #detail.
            next := next at: #name putImmutable: (c at: #name).
            next := next at: #initials putImmutable: (c at: #initials).
            next := next at: #age putImmutable: (c at: #age) asString.
            next := next at: #occupation putImmutable: (c at: #occupation).
            next := next at: #country putImmutable: (c at: #country).
            ModalPageChrome withModal: #push model: next
        ].
        #dismissButtonClicked -> [
            ModalPageChrome withModalPop: model
        ].
        #popModal -> [
            ModalPageChrome withModalPop: model
        ].
        #modalPopFinished -> [
            | next |
            next := model at: #page putImmutable: #list.
            next at: #modalTransition putImmutable: #none
        ].
        #_ -> [ model ]
    }
]

ModalNavigationApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page base |
    "MAUI PushModalAsync keeps the list under the sliding modal page."
    base := self listView: model dispatch: dispatch.
    page := model at: #page.
    ((page asString) = 'detail') ifFalse: [ ^ base ].
    ^ ModalPageChrome
        stackBase: base
        modal: (DetailPageApp new view: model dispatch: dispatch)
        model: model
]

ModalNavigationApp >> listView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | rows |
    rows := (model at: #contacts) inject: (VerticalStack new spacing: 0; yourself) into: [ :col :contact |
        col add: (self contactCard: contact dispatch: dispatch)
    ].
    ^ ScrollView new
        pageKey: #list;
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        userAppTheme: #light;
        add: (VerticalStack new
            spacing: 0;
            add: (VerticalStack new
                spacing: 6;
                padding: '20,16,20,12';
                add: (Label new
                    text: 'MODAL NAVIGATION · PUSHMODALASYNC';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Contacts'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Tap a contact to show its details on a modal page. The app has no NavigationPage: PushModalAsync works from any page.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: rows;
            add: (Card new
                margin: '20,11,20,24';
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Label new
                    text: 'On Android, the system Back button or gesture also closes the modal page.';
                    fontSize: 14;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

ModalNavigationApp >> contactCard: contact dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI Grid ColumnDefinitions=Auto,*,Auto — DockPanel keeps the chevron on the trailing edge."
    ^ Card new
        margin: '20,5,20,5';
        padding: '14,12';
        cornerRadius: 18;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        borderThickness: 1;
        onTap: [ dispatch value: #{ #type -> #openContact. #value -> contact } ];
        add: (DockPanel new
            spacing: 14;
            add: (Card new
                dock: #left;
                cornerRadius: 22;
                width: 44;
                height: 44;
                padding: 0;
                backgroundBrushStart: '#4521C2';
                backgroundBrushEnd: '#2563EB';
                borderThickness: 0;
                add: (Label new
                    text: (contact at: #initials) asString;
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    color: '#FFFFFF';
                    yourself);
                yourself);
            add: (Label new
                dock: #right;
                text: '';
                verticalAlignment: #center;
                fontSize: 24;
                fontFamily: 'MaterialIcons';
                color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                yourself);
            add: (VerticalStack new
                spacing: 2;
                verticalAlignment: #center;
                add: (Label new
                    text: (contact at: #name) asString;
                    fontSize: 17;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                add: (Label new
                    text: (contact at: #occupation) asString;
                    fontSize: 13;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]
