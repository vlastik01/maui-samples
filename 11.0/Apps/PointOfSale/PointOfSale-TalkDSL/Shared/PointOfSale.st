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
    "AppData noodles, plus a starter ticket so the order column is not empty."
    ^ #{
        #query -> ''.
        #category -> 'Noodles'.
        #orderType -> 'Dine In'.
        #products -> #(
            #{ #title -> 'Japchae'. #price -> 13.99. #image -> 'japchae.png'. #category -> 'Noodles' }
            #{ #title -> 'Jajangmyeon'. #price -> 14.99. #image -> 'jajangmyeon.png'. #category -> 'Noodles' }
            #{ #title -> 'Janchi Guksu'. #price -> 12.99. #image -> 'janchi_guksu.png'. #category -> 'Noodles' }
            #{ #title -> 'Budae Jjigae'. #price -> 14.99. #image -> 'budae_jjigae.png'. #category -> 'Noodles' }
            #{ #title -> 'Naengmyeon'. #price -> 12.99. #image -> 'naengmyeon.png'. #category -> 'Noodles' }
            #{ #title -> 'Soda'. #price -> 2.50. #image -> 'soda.png'. #category -> 'Beverages' }
            #{ #title -> 'Iced Tea'. #price -> 3.50. #image -> 'iced_tea.png'. #category -> 'Beverages' }
            #{ #title -> 'Hot Tea'. #price -> 4.00. #image -> 'tea.png'. #category -> 'Beverages' }
            #{ #title -> 'Coffee'. #price -> 4.00. #image -> 'coffee.png'. #category -> 'Beverages' }
            #{ #title -> 'Milk'. #price -> 5.00. #image -> 'milk.png'. #category -> 'Beverages' }
            #{ #title -> 'Juice'. #price -> 50.00. #image -> 'juice.png'. #category -> 'Beverages' }
        ).
        #cart -> #(
            #{ #title -> 'Japchae'. #price -> 13.99. #image -> 'japchae.png'. #qty -> 1 }
            #{ #title -> 'Jajangmyeon'. #price -> 14.99. #image -> 'jajangmyeon.png'. #qty -> 1 }
        ).
        #status -> ''.
        #isDarkTheme -> true
    }
]

HomePageApp >> visibleProducts: model [
    | category query |
    category := (model at: #category) asString.
    query := ((model at: #query) asString) asLowercase.
    ^ (model at: #products) select: [ :item |
        | name ok |
        name := ((item at: #title) asString) asLowercase.
        ok := ((item at: #category) asString) = category.
        (query isEmpty) ifFalse: [ ok := ok and: [ name includesSubstring: query ] ].
        ok
    ]
]

HomePageApp >> dishCard: item dispatch: dispatch [
    ^ Card new
        width: 200;
        height: 230;
        padding: 12;
        cornerRadius: 16;
        borderThickness: 0;
        backgroundColor: '#1F1D2B';
        onTap: [ dispatch value: #{ #type -> #addDish. #value -> item } ];
        add: (VerticalStack new
            spacing: 6;
            alignment: #center;
            add: (Image new source: (item at: #image); width: 140; height: 120; alignment: #center; yourself);
            add: (Label new text: (item at: #title); fontSize: 16; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; alignment: #center; yourself);
            add: (Label new text: ((item at: #price) asCurrency); fontSize: 14; color: '#FFFFFF'; alignment: #center; yourself);
            yourself);
        yourself
]

HomePageApp >> dishes: model dispatch: dispatch [
    ^ (self visibleProducts: model) inject: (WrapStack new spacing: 20; yourself) into: [ :wrap :item |
        wrap add: (self dishCard: item dispatch: dispatch).
        wrap
    ]
]

HomePageApp >> categoryTab: name model: model dispatch: dispatch [
    | selected color |
    selected := ((model at: #category) asString) = name.
    color := selected ifTrue: [ '#EA7C69' ] ifFalse: [ '#FFFFFF' ].
    ^ VerticalStack new
        spacing: 4;
        onTap: [ dispatch value: #{ #type -> #setCategory. #value -> name } ];
        add: (Label new text: name; fontSize: 16; color: color; yourself);
        add: (Card new height: 4; width: 48; cornerRadius: 0; borderThickness: 0; backgroundColor: (selected ifTrue: [ '#EA7C69' ] ifFalse: [ '#00000000' ]); yourself);
        yourself
]

HomePageApp >> cartRow: item [
    ^ Grid new
        columns: 3;
        columnWidths: '*,50,70';
        spacing: 8;
        add: (HorizontalStack new
            spacing: 8;
            column: 0;
            add: (Image new source: (item at: #image); width: 40; height: 40; yourself);
            add: (VerticalStack new
                spacing: 0;
                add: (Label new text: (item at: #title); fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; yourself);
                add: (Label new text: ((item at: #price) asCurrency); fontSize: 12; color: '#ABBBC2'; yourself);
                yourself);
            yourself);
        add: (Label new text: ((item at: #qty) asString); fontSize: 16; color: '#FFFFFF'; alignment: #center; column: 1; yourself);
        add: (Label new text: ((item at: #price) asCurrency); fontSize: 14; color: '#FFFFFF'; alignment: #end; column: 2; yourself);
        yourself
]

HomePageApp >> orderCart: model dispatch: dispatch [
    | rows |
    rows := (model at: #cart) inject: (VerticalStack new spacing: 12; yourself) into: [ :col :item |
        col add: (self cartRow: item).
        col
    ].
    ^ VerticalStack new
        spacing: 0;
        backgroundColor: '#1F1D2B';
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 16;
                padding: 24;
                add: (Label new text: 'Order #4773'; fontSize: 20; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; yourself);
                add: (HorizontalStack new
                    spacing: 8;
                    add: (self orderType: 'Dine In' model: model dispatch: dispatch);
                    add: (self orderType: 'Carry Out' model: model dispatch: dispatch);
                    add: (self orderType: 'Delivery' model: model dispatch: dispatch);
                    yourself);
                add: (Grid new
                    columns: 3;
                    columnWidths: '*,50,70';
                    add: (Label new text: 'Item'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; column: 0; yourself);
                    add: (Label new text: 'Qty'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; column: 1; yourself);
                    add: (Label new text: 'Price'; fontSize: 14; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; column: 2; alignment: #end; yourself);
                    yourself);
                add: (Spacer new height: 2; backgroundColor: '#393C49'; yourself);
                add: rows;
                yourself);
            yourself);
        add: (Button new
            text: 'Place Order';
            margin: 24;
            padding: 14;
            cornerRadius: 8;
            backgroundColor: '#EA7C69';
            foregroundColor: '#FFFFFF';
            onTap: [ dispatch value: #placeOrder ];
            yourself);
        yourself
]

HomePageApp >> orderType: name model: model dispatch: dispatch [
    | selected bg |
    selected := ((model at: #orderType) asString) = name.
    bg := selected ifTrue: [ '#EA7C69' ] ifFalse: [ '#252836' ].
    ^ Button new
        text: name;
        padding: '12,8';
        cornerRadius: 8;
        borderThickness: 1;
        borderColor: '#393C49';
        backgroundColor: bg;
        foregroundColor: '#FFFFFF';
        onTap: [ dispatch value: #{ #type -> #setOrderType. #value -> name } ];
        yourself
]

HomePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setQuery -> [ model at: #query putImmutable: ((msg at: #value) asString) ].
        #setCategory -> [ model at: #category putImmutable: ((msg at: #value) asString) ].
        #setOrderType -> [ model at: #orderType putImmutable: ((msg at: #value) asString) ].
        #addDish -> [
            | item cart |
            item := msg at: #value.
            cart := (model at: #cart) addImmutable: #{
                #title -> (item at: #title).
                #price -> (item at: #price).
                #image -> (item at: #image).
                #qty -> 1
            }.
            model at: #cart putImmutable: cart
        ].
        #placeOrder -> [ model at: #status putImmutable: 'Order placed' ].
        #preferences -> [ model at: #status putImmutable: 'preferences fired' ].
        #_ -> [ model ]
    }
]

HomePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
        columns: 2;
        columnWidths: '*,400';
        backgroundColor: '#252836';
        userAppTheme: #dark;
        add: (VerticalStack new
            spacing: 8;
            padding: '24,16,16,16';
            column: 0;
            add: (Grid new
                columns: 2;
                columnWidths: '*,300';
                height: 72;
                add: (VerticalStack new
                    spacing: 2;
                    column: 0;
                    add: (Label new text: 'Main Menu'; fontSize: 30; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; yourself);
                    add: (Label new text: ('' todayDateString); fontSize: 14; color: '#ABBBC2'; yourself);
                    yourself);
                add: (TextField new
                    column: 1;
                    text: (model at: #query);
                    placeholder: 'Search for food, coffee, etc.';
                    placeholderColor: '#ABBBC2';
                    foregroundColor: '#FFFFFF';
                    backgroundColor: '#252836';
                    borderColor: '#393C49';
                    cornerRadius: 8;
                    fontSize: 14;
                    height: 48;
                    onChange: [ :text | dispatch value: #{ #type -> #setQuery. #value -> text } ];
                    yourself);
                yourself);
            add: (HorizontalStack new
                spacing: 20;
                add: (self categoryTab: 'Noodles' model: model dispatch: dispatch);
                add: (self categoryTab: 'Rice' model: model dispatch: dispatch);
                add: (self categoryTab: 'Appetizers' model: model dispatch: dispatch);
                add: (self categoryTab: 'Desserts' model: model dispatch: dispatch);
                add: (self categoryTab: 'Beverages' model: model dispatch: dispatch);
                yourself);
            add: (Label new text: 'Choose Dishes'; fontSize: 20; fontFamily: 'OpenSansSemiBold'; color: '#FFFFFF'; yourself);
            add: (ScrollView new
                rowWeight: 1;
                add: (self dishes: model dispatch: dispatch);
                yourself);
            yourself);
        add: ((self orderCart: model dispatch: dispatch) column: 1);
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

"Locked icon rail from AppShell.xaml. A Grid column, not an overlay Flyout."
SmalltalkMVUApp subclass: #PointOfSaleShellApp
    instanceVariableNames: ''
    classVariableNames: ''.

PointOfSaleShellApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #route -> #home.
        #pageModel -> (HomePageApp new init)
    }
]

PointOfSaleShellApp >> pageFor: route [
    (route == #home) ifTrue: [ ^ HomePageApp new init ].
    (route == #dashboard) ifTrue: [ ^ DashboardPageApp new init ].
    (route == #settings) ifTrue: [ ^ SettingsPageApp new init ].
    ^ EmptyPageApp new init
]

PointOfSaleShellApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType route page pageModel |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    (msgType == #openRoute) ifTrue: [
        route := msg at: #value.
        page := self pageFor: route.
        ^ (model at: #route putImmutable: route) at: #pageModel putImmutable: page
    ].
    page := self pageFor: (model at: #route).
    pageModel := page update: msg model: (model at: #pageModel).
    ^ model at: #pageModel putImmutable: pageModel
]

PointOfSaleShellApp >> railButton: route icon: icon model: model dispatch: dispatch [
    | selected bg |
    selected := (model at: #route) == route.
    bg := selected ifTrue: [ '#252836' ] ifFalse: [ '#00000000' ].
    ^ Card new
        width: 88;
        height: 70;
        cornerRadius: 12;
        borderThickness: 0;
        backgroundColor: bg;
        onTap: [ dispatch value: #{ #type -> #openRoute. #value -> route } ];
        add: (Image new source: icon; width: 28; height: 28; alignment: #center; yourself);
        yourself
]

PointOfSaleShellApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route page |
    route := model at: #route.
    page := self pageFor: route.
    ^ Grid new
        columns: 2;
        columnWidths: '104,*';
        backgroundColor: '#252836';
        userAppTheme: #dark;
        add: (VerticalStack new
            spacing: 8;
            padding: '0,12,0,12';
            backgroundColor: '#1F1D2B';
            column: 0;
            add: (Image new source: 'logo.svg'; width: 56; height: 56; alignment: #center; yourself);
            add: (self railButton: #home icon: 'home.svg' model: model dispatch: dispatch);
            add: (self railButton: #dashboard icon: 'graph.svg' model: model dispatch: dispatch);
            add: (self railButton: #settings icon: 'setting.svg' model: model dispatch: dispatch);
            add: (self railButton: #discount icon: 'discount.svg' model: model dispatch: dispatch);
            add: (self railButton: #message icon: 'message.svg' model: model dispatch: dispatch);
            add: (self railButton: #notification icon: 'notification.svg' model: model dispatch: dispatch);
            add: (Image new source: 'logout.svg'; width: 28; height: 28; alignment: #center; yourself);
            yourself);
        add: ((page view: (model at: #pageModel) dispatch: dispatch) column: 1);
        yourself
]
