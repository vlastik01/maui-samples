"Migrated from MAUI DashboardPage.xaml + DashboardViewModel"
SmalltalkMVUApp subclass: #DashboardPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DashboardPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

DashboardPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #viewAll -> [
            "TODO (MAUI line 8): await App.Current.Windows[0].Page.DisplayAlertAsync('Not Implemented', 'Wouldn't it be nice tho?'..."
            model at: #status putImmutable: 'viewAll fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

DashboardPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 24;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (DockPanel new
            equalChildren: true;
            spacing: 8;
            rowWeight: 0;
            add: (VerticalStack new
                margin: '0,24,0,0';
                add: (Label new text: 'Dashboard'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                add: (Label new text: ((model at: #value) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                add: (Spacer new margin: '0,24,0,0'; height: 2; height: 2; minLength: 2; yourself);
                yourself);
            add: (VerticalStack new
                equalChildren: true;
                spacing: 24;
                add: (Card new
                    backgroundColor: '#1F1D2B';
                    borderColor: #transparent;
                    borderThickness: 1;
                    rowWeight: 1;
                    add: (VerticalStack new
                        equalChildren: true;
                        spacing: 20;
                        add: (Overlay new
                            rowWeight: 0;
                            add: (Label new
                                text: 'Most Ordered';
                                alignment: #center;
                                fontSize: 20;
                                fontFamily: 'OpenSansSemiBold';
                                color: '#1C1C1E';
                                yourself);
                            add: (Card new
                                cornerRadius: 8;
                                backgroundColor: #transparent;
                                alignment: #end;
                                borderColor: '#393C49';
                                borderThickness: 1;
                                onTap: [ dispatch value: #viewAll ];
                                add: (HorizontalStack new
                                    margin: '14,12';
                                    spacing: 12;
                                    add: (Label new
                                        text: '{x:Static a:IconFont.ChevronDown}';
                                        alignment: #center;
                                        fontSize: 14;
                                        fontFamily: 'FontAwesome';
                                        color: '#ABBBC2';
                                        yourself);
                                    add: (Label new text: 'Today'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                    yourself);
                                yourself);
                        yourself);
                        add: (Spacer new height: 2; height: 2; minLength: 2; rowWeight: 0; yourself);
                        add: (VerticalStack new
                            spacing: 12;
                           ; rowWeight: 1; yourself);
                        add: (Button new
                            text: 'View All';
                            margin: '0,24,0,0';
                            cornerRadius: 8;
                            backgroundColor: #transparent;
                            alignment: #stretch;
                            foregroundColor: '#EA7C69';
                            padding: 8;
                            onTap: [ dispatch value: #viewAll ];
                           ; rowWeight: 0; yourself);
                        yourself);
                    yourself);
                add: (Card new
                    backgroundColor: '#1F1D2B';
                    borderColor: #transparent;
                    borderThickness: 1;
                    rowWeight: 1;
                    add: (VerticalStack new
                        equalChildren: true;
                        spacing: 20;
                        add: (Overlay new
                            rowWeight: 0;
                            add: (Label new
                                text: 'Order Types';
                                alignment: #center;
                                fontSize: 20;
                                fontFamily: 'OpenSansSemiBold';
                                color: '#1C1C1E';
                                yourself);
                            add: (Card new
                                cornerRadius: 8;
                                backgroundColor: #transparent;
                                alignment: #end;
                                borderColor: '#393C49';
                                borderThickness: 1;
                                onTap: [ dispatch value: #viewAll ];
                                add: (HorizontalStack new
                                    margin: '14,12';
                                    spacing: 12;
                                    add: (Label new
                                        text: '{x:Static a:IconFont.ChevronDown}';
                                        alignment: #center;
                                        fontSize: 14;
                                        fontFamily: 'FontAwesome';
                                        color: '#ABBBC2';
                                        yourself);
                                    add: (Label new text: 'Today'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                    yourself);
                                yourself);
                        yourself);
                        add: (Spacer new height: 2; height: 2; minLength: 2; rowWeight: 0; yourself);
                        add: (Label new text: '[Unsupported MAUI control: ChartView]'; fontSize: 13; color: #gray; rowWeight: 1; yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        add: (ScrollView new
            margin: '0,24,0,24';
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 24;
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 24;
                    rowWeight: 0;
                    add: (Card new
                        backgroundColor: '#1F1D2B';
                        borderColor: #transparent;
                        borderThickness: 1;
                        add: (VerticalStack new
                            equalChildren: true;
                            spacing: 8;
                            add: (HorizontalStack new
                                spacing: 12;
                                rowWeight: 0;
                                add: (Card new
                                    width: 38;
                                    height: 38;
                                    backgroundColor: '#252836';
                                    alignment: #center;
                                    borderColor: #transparent;
                                    borderThickness: 1;
                                    add: (Image new source: 'coin.png'; alignment: #center; yourself);
                                    yourself);
                                add: (Label new text: '+32.40%'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                add: (Image new source: 'arrow_up.png'; alignment: #center; yourself);
                                yourself);
                            add: (Label new text: '$10,482'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 1; yourself);
                            add: (Label new text: 'Total Revenue'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 0; yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        backgroundColor: '#1F1D2B';
                        borderColor: #transparent;
                        borderThickness: 1;
                        add: (VerticalStack new
                            equalChildren: true;
                            spacing: 8;
                            add: (HorizontalStack new
                                spacing: 12;
                                rowWeight: 0;
                                add: (Card new
                                    width: 38;
                                    height: 38;
                                    backgroundColor: '#252836';
                                    alignment: #center;
                                    borderColor: #transparent;
                                    borderThickness: 1;
                                    add: (Image new source: 'order.png'; alignment: #center; yourself);
                                    yourself);
                                add: (Label new text: '-12.40%'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                add: (Image new source: 'arrow_down.png'; alignment: #center; yourself);
                                yourself);
                            add: (Label new text: '23,456'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 1; yourself);
                            add: (Label new text: 'Total Orders'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 0; yourself);
                            yourself);
                        yourself);
                    add: (Card new
                        backgroundColor: '#1F1D2B';
                        borderColor: #transparent;
                        borderThickness: 1;
                        add: (VerticalStack new
                            equalChildren: true;
                            spacing: 8;
                            add: (HorizontalStack new
                                spacing: 12;
                                rowWeight: 0;
                                add: (Card new
                                    width: 38;
                                    height: 38;
                                    backgroundColor: '#252836';
                                    alignment: #center;
                                    borderColor: #transparent;
                                    borderThickness: 1;
                                    add: (Image new source: 'customer.png'; alignment: #center; yourself);
                                    yourself);
                                add: (Label new text: '+2.40%'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                add: (Image new source: 'arrow_up.png'; alignment: #center; yourself);
                                yourself);
                            add: (Label new text: '1,234'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 1; yourself);
                            add: (Label new text: 'Total Customers'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 0; yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    backgroundColor: '#1F1D2B';
                    borderColor: #transparent;
                    borderThickness: 1;
                    rowWeight: 1;
                    add: (VerticalStack new
                        equalChildren: true;
                        spacing: 8;
                        add: (Overlay new
                            rowWeight: 0;
                            add: (Label new text: 'Order Report'; fontSize: 20; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                            add: (Card new
                                cornerRadius: 8;
                                backgroundColor: #transparent;
                                alignment: #end;
                                borderColor: '#393C49';
                                borderThickness: 1;
                                onTap: [ dispatch value: #viewAll ];
                                add: (HorizontalStack new
                                    margin: '14,12';
                                    spacing: 12;
                                    add: (Image new source: 'filter.png'; alignment: #center; yourself);
                                    add: (Label new text: 'Filter'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                    yourself);
                                yourself);
                        yourself);
                        add: (ScrollView new
                            rowWeight: 1;
                            add: (VerticalStack new
                                spacing: 16;
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 8;
                                        add: (Label new text: 'Customer'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                        add: (Label new text: 'Menu'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                        add: (Label new text: 'Payment'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                        add: (Label new text: 'Status'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                        yourself);
                                    yourself);
                                add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 8;
                                        add: (Label new text: 'David Ortinau'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Spicy Noodles'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: '$5.95'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Completed'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        yourself);
                                    yourself);
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 8;
                                        add: (Label new text: 'David Ortinau'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Spicy Noodles'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: '$5.95'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Completed'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        yourself);
                                    yourself);
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 8;
                                        add: (Label new text: 'David Ortinau'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Spicy Noodles'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: '$5.95'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Completed'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        yourself);
                                    yourself);
                                add: (VerticalStack new
                                    spacing: 8;
                                    add: (DockPanel new
                                        equalChildren: true;
                                        spacing: 8;
                                        add: (Label new text: 'David Ortinau'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Spicy Noodles'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: '$5.95'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        add: (Label new text: 'Completed'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                        yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EmptyPage.xaml + EmptyPageViewModel"
SmalltalkMVUApp subclass: #EmptyPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EmptyPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EmptyPageApp >> update: msg model: model [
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

EmptyPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 24;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            margin: '0,24,0,0';
            rowWeight: 0;
            add: (Label new text: 'Empty'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: ((model at: #value) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
            add: (Spacer new margin: '0,24,0,0'; height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (ScrollView new
            margin: '0,24,0,24';
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 24;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MobileLoginPage.xaml + MobileLoginViewModel"
SmalltalkMVUApp subclass: #MobileLoginPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MobileLoginPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> ''
    }
]

MobileLoginPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #login -> [
            "TODO (MAUI line 9): await Shell.Current.GoToAsync('//orders');"
            model at: #status putImmutable: 'login fired'
        ].
        #_ -> [ model ]
    }
]

MobileLoginPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 20;
        add: (Image new source: 'jajangmyeon.png'; alignment: #center; rowWeight: 1; yourself);
        add: (Button new
            text: 'Login';
            padding: '14,10';
            cornerRadius: 8;
            alignment: #center;
            fontFamily: 'OpenSansRegular';
            foregroundColor: '#FFFAFA';
            backgroundColor: '#00000000';
            minimumWidth: 240;
            onTap: [ dispatch value: #login ];
           ; rowWeight: 0; yourself);
        yourself
]

"Migrated from MAUI OrderDetailsPage.xaml + OrderDetailsViewModel"
SmalltalkMVUApp subclass: #OrderDetailsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

OrderDetailsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> ''.
        #added -> ''.
        #status -> 'Light theme'.
        #orderTable -> ''.
        #orderItems -> #( ).
        #isDarkTheme -> false
    }
]

OrderDetailsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #pay -> [
            "TODO (MAUI line 18): var navigationParameter = new Dictionary<string, object>             {                 { 'Order',..."
            "TODO (MAUI line 22): await Shell.Current.GoToAsync($'{nameof(TipPage)}', navigationParameter);"
            model at: #status putImmutable: 'pay fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

OrderDetailsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            alignment: #start;
            add: (Label new text: 'Current Order'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: ('TABLE ', (model at: #orderTable) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (ListView new items: (model at: #orderItems); backgroundColor: #transparent; spacing: 8; yourself);
        add: (VerticalStack new
            spacing: 8;
            add: (Button new
                text: 'Pay';
                padding: '14,10';
                cornerRadius: 8;
                alignment: #stretch;
                fontFamily: 'OpenSansRegular';
                foregroundColor: '#FFFAFA';
                backgroundColor: '#00000000';
                onTap: [ dispatch value: #pay ];
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI OrdersPage.xaml + OrdersViewModel"
SmalltalkMVUApp subclass: #OrdersPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

OrdersPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #orders -> #( ).
        #displayName -> ''.
        #displayEmail -> ''.
        #profilePhoto -> ''.
        #pageCurrentState -> 'Loading'.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

OrdersPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #logOut -> [
            "TODO (MAUI line 28): var result = await App.Current.Windows[0].Page.DisplayAlertAsync('', 'Do you want to logout?', 'Y..."
            "TODO (MAUI line 29): if (!result)             return;"
            "TODO (MAUI line 32): await Shell.Current.GoToAsync('//login');"
            model at: #status putImmutable: 'logOut fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

OrdersPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 4;
            alignment: #start;
            rowWeight: 0;
            add: (Label new text: 'Orders'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: ('Date: ', (model at: #value) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (VerticalStack new
            spacing: 8;
           ; rowWeight: 1; yourself);
        add: (HorizontalStack new
        spacing: 8;
        rowWeight: 0;
        add: (Image new source: 'home.png'; alignment: #center; yourself);
        add: (ImageButton new source: 'logout.png'; yourself);
        yourself);
        yourself
]

"Migrated from MAUI PayPage.xaml + PayViewModel"
SmalltalkMVUApp subclass: #PayPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PayPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> ''.
        #status -> 'Light theme'.
        #orderTotal -> ''.
        #isDarkTheme -> false
    }
]

PayPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #pay -> [
            "TODO (MAUI line 12): var navigationParameter = new Dictionary<string, object>         {             { 'Order', Order }..."
            "TODO (MAUI line 16): await Shell.Current.GoToAsync($'{nameof(SignaturePage)}', navigationParameter);"
            model at: #status putImmutable: 'pay fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

PayPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            alignment: #start;
            rowWeight: 0;
            add: (Label new text: 'Insert, Tap, Swipe'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (VerticalStack new
            spacing: 30;
            rowWeight: 1;
            add: (Label new
                text: ('$', (model at: #orderTotal) asString);
                alignment: #center;
                fontSize: 30;
                fontFamily: 'OpenSansSemiBold';
                color: '#1C1C1E';
                yourself);
            add: (Label new text: '[Unsupported MAUI control: SKLottieView]'; fontSize: 13; color: #gray; yourself);
            yourself);
        yourself
]

"Migrated from MAUI ReceiptPage.xaml + ReceiptViewModel"
SmalltalkMVUApp subclass: #ReceiptPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ReceiptPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> ''.
        #status -> 'Light theme'.
        #orderTotal -> ''.
        #orderSignatureData -> ''.
        #isDarkTheme -> false
    }
]

ReceiptPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #done -> [
            "TODO (MAUI line 12): await Shell.Current.GoToAsync('///orders');"
            model at: #status putImmutable: 'done fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

ReceiptPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            alignment: #start;
            rowWeight: 0;
            add: (Label new text: 'Payment Successful'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: ('Your Bill: $', (model at: #orderTotal) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (Image new source: (model at: #orderSignatureData) asString; backgroundColor: '#FFFAFA'; alignment: #center; rowWeight: 0; yourself);
        add: (Label new text: 'How would you like your receipt?'; alignment: #center; fontSize: 14; color: '#ABBBC2'; rowWeight: 0; yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 0;
            add: (RadioButton new isChecked: false; yourself);
            add: (RadioButton new isChecked: false; yourself);
            yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 0;
            add: (RadioButton new isChecked: false; yourself);
            add: (RadioButton new isChecked: false; yourself);
            yourself);
        add: (Button new
            text: 'Done';
            padding: '14,10';
            cornerRadius: 8;
            alignment: #stretch;
            fontFamily: 'OpenSansRegular';
            foregroundColor: '#FFFAFA';
            backgroundColor: '#00000000';
            onTap: [ dispatch value: #done ];
           ; rowWeight: 1; yourself);
        yourself
]

"Migrated from MAUI ScanPage.xaml + ScanPageViewModel"
SmalltalkMVUApp subclass: #ScanPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ScanPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{ }
]

ScanPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #_ -> [ model ]
    }
]

ScanPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        add: (Overlay new
            add: (Label new text: '[Unsupported MAUI control: CameraBarcodeReaderView]'; fontSize: 13; color: #gray; yourself);
            add: (Card new
                cornerRadius: 12;
                width: 240;
                height: 240;
                alignment: #center;
                borderColor: '#FFFAFA';
                borderThickness: 3;
                yourself);
            add: (ImageButton new width: 60; height: 60; alignment: #start; yourself);
        yourself);
        yourself
]

"Migrated from MAUI SignaturePage.xaml + SignatureViewModel"
SmalltalkMVUApp subclass: #SignaturePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SignaturePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

SignaturePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #done -> [
            "TODO (MAUI line 15): WeakReferenceMessenger.Default.Send<SaveSignatureMessage>(             new SaveSignatureMessage(O..."
            "TODO (MAUI line 19): var navigationParameter = new Dictionary<string, object>         {             { 'Order', Order }..."
            "TODO (MAUI line 23): await Shell.Current.GoToAsync($'{nameof(ReceiptPage)}', navigationParameter);"
            model at: #status putImmutable: 'done fired'
        ].
        #clear -> [
            "TODO (MAUI line 29): WeakReferenceMessenger.Default.Send<ClearSignatureMessage>(             new ClearSignatureMessage..."
            "TODO (MAUI line 33): return Task.CompletedTask;"
            model at: #status putImmutable: 'clear fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

SignaturePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            alignment: #start;
            rowWeight: 0;
            add: (Label new text: 'Add Signature'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (Label new text: '[Unsupported MAUI control: BlazorWebView]'; fontSize: 13; color: #gray; rowWeight: 0; yourself);
        add: (Label new text: 'This signature is probably not the same one you use normally, and to be honest you could pretty much scribble nonsense.'; alignment: #center; fontSize: 12; color: '#ABBBC2'; rowWeight: 0; yourself);
        add: (VerticalStack new
            spacing: 8;
            rowWeight: 1;
            add: (DockPanel new
                equalChildren: true;
                spacing: 20;
                add: (Button new
                    text: 'Clear';
                    cornerRadius: 8;
                    backgroundColor: #transparent;
                    alignment: #stretch;
                    foregroundColor: '#EA7C69';
                    padding: 8;
                    onTap: [ dispatch value: #clear ];
                    yourself);
                add: (Button new
                    text: 'Done';
                    padding: '14,10';
                    cornerRadius: 8;
                    alignment: #stretch;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: '#FFFAFA';
                    backgroundColor: '#00000000';
                    onTap: [ dispatch value: #done ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TipPage.xaml + TipViewModel"
SmalltalkMVUApp subclass: #TipPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TipPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> ''.
        #tip -> 0.0.
        #status -> 'Light theme'.
        #orderTotal -> ''.
        #isDarkTheme -> false
    }
]

TipPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #continue -> [
            "TODO (MAUI line 21): var navigationParameter = new Dictionary<string, object>         {             { 'Order', Order }..."
            "TODO (MAUI line 25): await Shell.Current.GoToAsync($'{nameof(PayPage)}', navigationParameter);"
            model at: #status putImmutable: 'continue fired'
        ].
        #add -> [
            "TODO (MAUI line 31): await Shell.Current.GoToAsync($'{nameof(ScanPage)}');"
            model at: #status putImmutable: 'add fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

TipPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 20;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            alignment: #start;
            rowWeight: 0;
            add: (Label new text: 'Add a Tip'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
            add: (Label new text: ('Your Bill: $', (model at: #orderTotal) asString); alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
            add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
            yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 0;
            add: (RadioButton new isChecked: false; yourself);
            add: (RadioButton new isChecked: false; yourself);
            yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 0;
            add: (RadioButton new isChecked: false; yourself);
            add: (RadioButton new isChecked: false; yourself);
            yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 0;
            add: (RadioButton new isChecked: false; yourself);
            add: (RadioButton new isChecked: false; yourself);
            yourself);
        add: (DockPanel new
            equalChildren: true;
            spacing: 20;
            rowWeight: 1;
            add: (Button new
                text: 'Add Coupon';
                padding: 4;
                cornerRadius: 8;
                backgroundColor: #transparent;
                alignment: #stretch;
                foregroundColor: '#EA7C69';
                onTap: [ dispatch value: #add ];
                yourself);
            add: (Button new
                text: 'Continue';
                padding: '14,10';
                cornerRadius: 8;
                alignment: #stretch;
                fontFamily: 'OpenSansRegular';
                foregroundColor: '#FFFAFA';
                backgroundColor: '#00000000';
                onTap: [ dispatch value: #continue ];
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI HomePage.xaml + HomeViewModel"
SmalltalkMVUApp subclass: #HomePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

HomePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #products -> #( ).
        #category -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

HomePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #preferences -> [
            "TODO (MAUI line 33): await Shell.Current.GoToAsync($'{nameof(SettingsPage)}?sub=appearance');"
            model at: #status putImmutable: 'preferences fired'
        ].
        #addProduct -> [
            "TODO (MAUI line 39): WeakReferenceMessenger.Default.Send<AddProductMessage>(new AddProductMessage(true));"
            model at: #status putImmutable: 'addProduct fired'
        ].
        #gesture_DropGestureRecognizer -> [
            "TODO (MAUI line 185): // hoisted from DropGestureRecognizer"
            model at: #status putImmutable: 'gesture_DropGestureRecognizer fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

HomePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 10;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (DockPanel new
            equalChildren: true;
            spacing: 8;
            rowWeight: 0;
            add: (Spacer new margin: -24; opacity: 0; alignment: #stretch; minLength: 12; yourself);
            add: (Label new text: '[Unsupported MAUI control: OrderCartView]'; fontSize: 13; color: #gray; yourself);
            add: (Label new text: ''; yourself);
            add: (Label new text: ''; yourself);
            yourself);
        add: (VerticalStack new
            spacing: 8;
            rowWeight: 0;
            add: (Overlay new
                add: (Spacer new
                    margin: '0,0,0,0';
                    height: 2;
                    alignment: #end;
                    height: 2;
                    minLength: 2;
                    yourself);
                add: (HorizontalStack new
                    spacing: 20;
                    alignment: #end;
                    yourself);
            yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (Label new text: 'Choose Dishes'; fontSize: 20; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; rowWeight: 0; yourself);
                add: (Label new text: '[Unsupported MAUI control: HorizontalWrapLayout]'; fontSize: 13; color: #gray; rowWeight: 1; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SettingsPage.xaml + SettingsViewModel"
SmalltalkMVUApp subclass: #SettingsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SettingsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #products -> #( ).
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

SettingsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #notImplemented -> [
            "TODO (MAUI line 18): await App.Current.Windows[0].Page.DisplayAlertAsync('Not Implemented', 'Wouldn't it be nice tho?'..."
            model at: #status putImmutable: 'notImplemented fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

SettingsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            equalChildren: true;
            spacing: 8;
            padding: 24;
            add: (Label new text: 'Settings'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; rowWeight: 0; yourself);
            add: (DockPanel new
                equalChildren: true;
                spacing: 24;
                rowWeight: 1;
                add: (Card new
                    cornerRadius: 12;
                    backgroundColor: '#1F1D2B';
                    borderColor: '#1F1D2B';
                    borderThickness: 1;
                    add: (VerticalStack new
                        padding: '0,12';
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'heart.png'; alignment: #start; yourself);
                                add: (Label new text: 'Appearance'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (Label new text: 'Dark and Light mode, Font size'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'store.png'; alignment: #start; yourself);
                                add: (Label new text: 'Your Restaurant'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (Label new text: 'Lorem ipsum dolor sit amet'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            backgroundColor: '#42EA7C69';
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'discount.png'; alignment: #start; yourself);
                                add: (Label new text: 'Products Management'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#EA7C69'; yourself);
                                yourself);
                            add: (Label new text: 'Manage your products, pricing...'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'notification.png'; alignment: #start; yourself);
                                add: (Label new text: 'Notifications'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (Label new text: 'Customize your notifications'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'unlock.png'; alignment: #start; yourself);
                                add: (Label new text: 'Security'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (Label new text: 'Configure password, PIN...'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            padding: 26;
                            add: (DockPanel new
                                equalChildren: true;
                                spacing: 8;
                                add: (Image new source: 'info.png'; alignment: #start; yourself);
                                add: (Label new text: 'About Us'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#1C1C1E'; yourself);
                                yourself);
                            add: (Label new text: 'Lorem ipsum dolor sit amet'; fontSize: 12; color: '#ABBBC2'; yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    cornerRadius: 12;
                    backgroundColor: '#1F1D2B';
                    borderColor: '#1F1D2B';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (VerticalStack new
                            spacing: 8;
                            add: (Overlay new
                                add: (Label new text: 'Products Management'; alignment: #center; fontSize: 14; color: '#ABBBC2'; yourself);
                                add: (Button new
                                    text: 'Manage Categories';
                                    padding: '14,10';
                                    cornerRadius: 8;
                                    alignment: #end;
                                    fontFamily: 'OpenSansRegular';
                                    foregroundColor: '#FFFAFA';
                                    backgroundColor: '#00000000';
                                    onTap: [ dispatch value: #notImplemented ];
                                    yourself);
                            yourself);
                            yourself);
                        add: (Label new
                            text: 'All Products';
                            margin: '24,8';
                            fontSize: 14;
                            fontFamily: 'OpenSansSemiBold';
                            color: '#EA7C69';
                            yourself);
                        add: (Spacer new height: 2; height: 2; minLength: 2; yourself);
                        add: (ScrollView new
                            add: (Label new text: '[Unsupported MAUI control: HorizontalWrapLayout]'; fontSize: 13; color: #gray; yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
