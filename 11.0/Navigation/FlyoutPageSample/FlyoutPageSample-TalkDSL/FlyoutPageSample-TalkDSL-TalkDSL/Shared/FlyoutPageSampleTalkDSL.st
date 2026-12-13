"Live page for FlyoutPageSample. Colors and type from Resources/Styles."
SmalltalkMVUApp subclass: #FlyoutPageSampleTalkDSLApp
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutPageSampleTalkDSLApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isFlyoutOpen -> false.
        #count -> 0.
        #selectedTitle -> ''
    }
]

FlyoutPageSampleTalkDSLApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: (((model at: #isFlyoutOpen) == true) ifTrue: [ false ] ifFalse: [ true ])
        ].
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #counterClicked -> [
            model at: #count putImmutable: (((model at: #count) asNumber asInteger) + 1)
        ].
        #selectMenuItem -> [
            | next |
            next := model at: #isFlyoutOpen putImmutable: false.
            next := next at: #count putImmutable: 0.
            next at: #selectedTitle putImmutable: ((msg at: #title) asString)
        ].
        #_ -> [ model ]
    }
]

FlyoutPageSampleTalkDSLApp >> counterText: model [
    <protocol: 'mvu-helpers'>
    | count |
    count := (model at: #count) asNumber asInteger.
    (count = 0) ifTrue: [ ^ 'Click me' ].
    (count = 1) ifTrue: [ ^ 'Clicked 1 time' ].
    ^ 'Clicked ' , (count asString) , ' times'
]

FlyoutPageSampleTalkDSLApp >> iconTileColor: color source: source [
    <protocol: 'ui-views'>
    ^ Card new
        width: 44;
        height: 44;
        padding: 10;
        cornerRadius: 12;
        backgroundColor: color;
        borderThickness: 0;
        dock: #left;
        alignment: #center;
        add: (Image new source: source; width: 24; height: 24; aspectFit; yourself);
        yourself
]

FlyoutPageSampleTalkDSLApp >> menuRowTitle: title icon: icon model: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | selected |
    selected := (model at: #selectedTitle) = title.
    ^ Card new
        padding: '20,14';
        cornerRadius: 0;
        backgroundColor: (selected ifTrue: [ '#ECE7FF' ] ifFalse: [ '#FFFFFF' ]);
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectMenuItem. #title -> title } ];
        add: (HorizontalStack new
            spacing: 20;
            add: (Image new source: icon; width: 30; height: 30; aspectFit; yourself);
            add: (Label new
                text: title;
                fontSize: 20;
                fontFamily: 'InterBold';
                color: '#17151F';
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

FlyoutPageSampleTalkDSLApp >> menu: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        backgroundColor: '#FFFFFF';
        add: (VerticalStack new
            spacing: 4;
            padding: '0,36,0,16';
            backgroundColor: '#FFFFFF';
            add: (VerticalStack new
                spacing: 4;
                padding: '20,0,20,20';
                add: (Image new source: 'live_dotnet_bot.png'; width: 116; height: 72; aspectFit; alignment: #start; yourself);
                add: (Label new
                    text: 'FLYOUTPAGE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '#512BD4';
                    yourself);
                add: (Label new text: 'Flyout menu'; fontSize: 22; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'Every item shows MainPage as the detail.';
                    fontSize: 13;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    yourself);
                yourself);
            add: (self menuRowTitle: 'Contacts' icon: 'live_contacts.png' model: model dispatch: dispatch);
            add: (self menuRowTitle: 'TodoList' icon: 'live_todo.png' model: model dispatch: dispatch);
            add: (self menuRowTitle: 'Reminders' icon: 'live_reminders.png' model: model dispatch: dispatch);
            yourself);
        yourself
]

FlyoutPageSampleTalkDSLApp >> detail: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#F6F5FA';
        add: (HorizontalStack new
            padding: '4,8,8,4';
            backgroundColor: '#F6F5FA';
            add: (Hamburger new
                color: '#17151F';
                onTap: [ dispatch value: #toggleFlyout ];
                yourself);
            yourself);
        add: (ScrollView new
            backgroundColor: '#F6F5FA';
            add: (VerticalStack new
                spacing: 16;
                padding: '20,8,20,24';
                add: (Card new
                    padding: 0;
                    cornerRadius: 28;
                    borderThickness: 0;
                    backgroundBrushStart: '#4521C2';
                    backgroundBrushEnd: '#6E3FF3';
                    add: (VerticalStack new
                        spacing: 6;
                        padding: '22,18,18,20';
                        add: (DockPanel new
                            add: (Card new
                                padding: '10,4';
                                cornerRadius: 10;
                                backgroundColor: '#26FFFFFF';
                                borderThickness: 0;
                                dock: #left;
                                alignment: #center;
                                add: (Label new
                                    text: 'FlyoutPage · Detail';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 0.6;
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (Image new
                                source: 'live_dotnet_bot.png';
                                width: 103;
                                height: 64;
                                aspectFit;
                                dock: #right;
                                alignment: #center;
                                yourself);
                            yourself);
                        add: (Label new
                            text: 'Hello, FlyoutPage!';
                            fontSize: 28;
                            fontFamily: 'InterBold';
                            color: '#FFFFFF';
                            yourself);
                        add: (Label new
                            text: 'Open the flyout to switch pages. This page is the detail of the FlyoutPage.';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '#E6FFFFFF';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 20;
                    cornerRadius: 24;
                    backgroundColor: '#FFFFFF';
                    borderColor: '#E3E0EC';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 16;
                        add: (Label new
                            text: 'HOW THIS APP IS BUILT';
                            fontSize: 13;
                            fontFamily: 'InterSemiBold';
                            characterSpacing: 1;
                            color: '#5B5670';
                            yourself);
                        add: (DockPanel new
                            horizontalSpacing: 14;
                            verticalSpacing: 0;
                            add: (self iconTileColor: '#7C5CFF' source: 'live_menu.png');
                            add: (VerticalStack new
                                spacing: 2;
                                verticalAlignment: #center;
                                add: (Label new text: 'Flyout'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Label new
                                    text: 'FlyoutMenuPage, a CollectionView of FlyoutPageItem objects.';
                                    fontSize: 13;
                                    fontFamily: 'InterRegular';
                                    color: '#5B5670';
                                    yourself);
                                yourself);
                            yourself);
                        add: (DockPanel new
                            horizontalSpacing: 14;
                            verticalSpacing: 0;
                            add: (self iconTileColor: '#3B82F6' source: 'live_web.png');
                            add: (VerticalStack new
                                spacing: 2;
                                verticalAlignment: #center;
                                add: (Label new text: 'Detail'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Label new
                                    text: 'A NavigationPage that shows MainPage. Selecting an item replaces it.';
                                    fontSize: 13;
                                    fontFamily: 'InterRegular';
                                    color: '#5B5670';
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 20;
                    cornerRadius: 24;
                    backgroundColor: '#FFFFFF';
                    borderColor: '#E3E0EC';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 12;
                        add: (Label new
                            text: 'COUNTER';
                            fontSize: 13;
                            fontFamily: 'InterSemiBold';
                            characterSpacing: 1;
                            color: '#5B5670';
                            yourself);
                        add: (Label new
                            text: 'Each selection creates a new MainPage, so the count starts again at zero.';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '#5B5670';
                            yourself);
                        add: (Button new
                            text: (self counterText: model);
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
                    yourself);
                yourself);
            yourself);
        yourself
]

FlyoutPageSampleTalkDSLApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Flyout new
        userAppTheme: #light;
        isOpen: ((model at: #isFlyoutOpen) == true);
        paneWidth: 320;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (self menu: model dispatch: dispatch);
        detail: (self detail: model dispatch: dispatch);
        yourself
]
