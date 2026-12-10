"Migrated from MAUI EmployeeListXaml.xaml + PersonViewModel"
SmalltalkMVUApp subclass: #EmployeeListXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

EmployeeListXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #groups -> (self favoriteGroups).
        #route -> #list.
        #query -> ''.
        #selectedName -> ''.
        #selectedTitle -> ''.
        #selectedEmail -> ''.
        #selectedTwitter -> ''.
        #selectedPhoto -> ''.
        #selectedFavorite -> true
    }
]

EmployeeListXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #openPerson -> [
            | next |
            next := model at: #route putImmutable: #detail.
            next := next at: #selectedName putImmutable: (msg at: #name).
            next := next at: #selectedTitle putImmutable: (msg at: #title).
            next := next at: #selectedEmail putImmutable: (msg at: #email).
            next := next at: #selectedTwitter putImmutable: (msg at: #twitter).
            next := next at: #selectedPhoto putImmutable: (msg at: #photo).
            next at: #selectedFavorite putImmutable: ((msg at: #favorite) == true)
        ].
        #showSearch -> [ model at: #route putImmutable: #search ].
        #showList -> [ model at: #route putImmutable: #list ].
        #setQuery -> [ model at: #query putImmutable: (msg at: #value) ].
        #setFavorite -> [
            | on email next |
            on := (msg at: #value) == true.
            ((model at: #selectedFavorite) == on) ifTrue: [ model ] ifFalse: [
                email := (model at: #selectedEmail) asString.
                next := model at: #selectedFavorite putImmutable: on.
                next at: #groups putImmutable: (self groups: (model at: #groups) setFavorite: on email: email)
            ]
        ].
        #_ -> [ model ]
    }
]

EmployeeListXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ((model at: #route) == #detail) ifTrue: [ ^ self detailView: model dispatch: dispatch ].
    ((model at: #route) == #search) ifTrue: [ ^ self searchView: model dispatch: dispatch ].
    ^ self listView: model dispatch: dispatch
]

EmployeeListXamlApp >> favoriteGroups [
    ^ #(
        #{ #letter -> 'B'. #people -> #( #{ #name -> 'Anuj Bhatia'. #title -> 'Customer Success Engineer'. #email -> 'anuj.bhatia@xamarin.com'. #twitter -> ''. #photo -> 'https://www.gravatar.com/avatar/e392bd41bb5ccd426bbc5de5091c2e13.jpg?s=120&d=mm'. #favorite -> true } #{ #name -> 'Jo Ann Buckner'. #title -> 'Marketing'. #email -> 'jo.ann.buckner@xamarin.com'. #twitter -> '@joannbuckner'. #photo -> 'https://www.gravatar.com/avatar/fc014bd3a2fd287023b985384cbc0e67.jpg?s=120&d=mm'. #favorite -> true } ) }
        #{ #letter -> 'D'. #people -> #( #{ #name -> 'Miguel de Icaza'. #title -> 'CTO'. #email -> 'miguel@xamarin.com'. #twitter -> '@migueldeicaza'. #photo -> 'https://www.gravatar.com/avatar/2f3572497f5917ee06610a3ddb4497f1.jpg?s=120&d=mm'. #favorite -> true } ) }
        #{ #letter -> 'F'. #people -> #( #{ #name -> 'Nat Friedman'. #title -> 'CEO'. #email -> 'nat@xamarin.com'. #twitter -> '@natfriedman'. #photo -> 'https://www.gravatar.com/avatar/7ebc299c7938911f0d517bf63b235f31.jpg?s=120&d=mm'. #favorite -> true } ) }
        #{ #letter -> 'H'. #people -> #( #{ #name -> 'Joseph Hill'. #title -> 'COO'. #email -> 'joseph@xamarin.com'. #twitter -> '@josephhill'. #photo -> 'https://www.gravatar.com/avatar/f763ec6935726b7f7715808828e52223.jpg?s=120&d=mm'. #favorite -> true } #{ #name -> 'Chris Hardy'. #title -> 'Support Dude'. #email -> 'chrisntr@xamarin.com'. #twitter -> '@chrisntr'. #photo -> 'https://www.gravatar.com/avatar/ab5dce2365535f6305999e0bdf317142.jpg?s=120&d=mm'. #favorite -> true } ) }
        #{ #letter -> 'M'. #people -> #( #{ #name -> 'Xander A. Monkey'. #title -> 'Mascot'. #email -> 'hello@xamarin.com'. #twitter -> '@xamarinhq'. #photo -> 'https://www.gravatar.com/avatar/70148d964bb389d42547834e1062c886.jpg?s=120&d=mm'. #favorite -> true } ) }
        #{ #letter -> 'S'. #people -> #( #{ #name -> 'Stephanie Schatz'. #title -> 'VP Sales'. #email -> 'stephanie.schatz@xamarin.com'. #twitter -> '@she_travels'. #photo -> 'https://www.gravatar.com/avatar/554f93a5429b1a15d8d227e31f976ff9.jpg?s=120&d=mm'. #favorite -> true } ) }
    )
]

EmployeeListXamlApp >> groups: groups setFavorite: isOn email: email [
    ^ groups collect: [ :group |
        group at: #people putImmutable: ((group at: #people) collect: [ :person |
            (((person at: #email) asString) = email)
                ifTrue: [ person at: #favorite putImmutable: isOn ]
                ifFalse: [ person ]
        ])
    ]
]

EmployeeListXamlApp >> favoriteOnly: groups [
    ^ (groups collect: [ :group |
        group at: #people putImmutable: ((group at: #people) select: [ :person | (person at: #favorite) == true ])
    ]) select: [ :group | ((group at: #people) isEmpty) not ]
]

EmployeeListXamlApp >> titleBar: title back: backMsg dispatch: dispatch [
    | bar |
    bar := Overlay new
        rowWeight: 0;
        add: (Card new
            height: 52;
            padding: 0;
            borderThickness: 0;
            cornerRadius: 0;
            backgroundColor: '#000000';
            add: (Label new text: title; fontSize: 17; bold; color: '#FFFFFF'; alignment: #center; verticalAlignment: #center; yourself);
            yourself);
        yourself.
    (backMsg == nil) ifFalse: [
        bar add: (Button new
            text: '‹';
            fontSize: 28;
            backgroundColor: '#00000000';
            foregroundColor: '#FFFFFF';
            alignment: #start;
            verticalAlignment: #center;
            margin: '8,0,0,0';
            onTap: [ dispatch value: backMsg ];
            yourself)
    ].
    ^ bar
]

EmployeeListXamlApp >> personCard: person dispatch: dispatch [
    ^ Card new
        margin: '16,8';
        padding: 16;
        cornerRadius: 12;
        borderThickness: 0;
        backgroundColor: '#FFFFFF';
        onTap: [ dispatch value: #{ #type -> #openPerson. #name -> (person at: #name). #title -> (person at: #title). #email -> (person at: #email). #twitter -> (person at: #twitter). #photo -> (person at: #photo). #favorite -> (person at: #favorite) } ];
        add: (Grid new
            columns: 3;
            columnWidths: '60,*,auto';
            spacing: 12;
            add: (Card new
                column: 0;
                width: 60;
                height: 60;
                cornerRadius: 30;
                padding: 0;
                borderThickness: 1;
                borderColor: '#D1D1D6';
                backgroundColor: '#F2F2F7';
                add: (Image new source: (person at: #photo); width: 60; height: 60; aspect: #fill; yourself);
                yourself);
            add: (VerticalStack new
                column: 1;
                spacing: 2;
                add: (Label new text: (person at: #name); fontSize: 18; bold; color: '#1D1D1F'; yourself);
                add: (Label new text: (person at: #title); fontSize: 14; color: '#8E8E93'; yourself);
                yourself);
            add: (Label new
                column: 2;
                text: '♥';
                fontSize: 20;
                color: '#0066CC';
                visible: ((person at: #favorite) == true);
                yourself);
            yourself);
        yourself
]

EmployeeListXamlApp >> groupedList: groups dispatch: dispatch [
    ^ groups inject: (VerticalStack new spacing: 0; yourself) into: [ :col :group |
        | withHeader |
        withHeader := col add: (Label new
            text: (group at: #letter);
            bold;
            fontSize: 17;
            margin: '16,16,16,8';
            color: '#0066CC';
            yourself).
        (group at: #people) inject: withHeader into: [ :stack :person |
            stack add: (self personCard: person dispatch: dispatch)
        ]
    ]
]

EmployeeListXamlApp >> listView: model dispatch: dispatch [
    | body |
    body := ScrollView new
        rowWeight: 1;
        add: (self groupedList: (self favoriteOnly: (model at: #groups)) dispatch: dispatch);
        yourself.
    ^ Overlay new
        add: (VerticalStack new
            equalChildren: true;
            spacing: 0;
            backgroundColor: '#F2F2F7';
            add: (self titleBar: 'Employee Directory' back: nil dispatch: dispatch);
            add: body;
            yourself);
        add: (Button new
            text: '🔍';
            fontSize: 22;
            width: 56;
            height: 56;
            cornerRadius: 28;
            margin: 16;
            backgroundColor: '#0066CC';
            foregroundColor: '#FFFFFF';
            alignment: #end;
            verticalAlignment: #bottom;
            onTap: [ dispatch value: #showSearch ];
            yourself);
        yourself
]

EmployeeListXamlApp >> peopleMatching: model [
    | query |
    query := ((model at: #query) asString) asLowercase.
    ^ (model at: #groups) inject: #( ) into: [ :acc :group |
        acc concat: ((group at: #people) select: [ :person |
            (query size = 0) or: [ (((person at: #name) asString) asLowercase) includesSubstring: query ]
        ])
    ]
]

EmployeeListXamlApp >> searchView: model dispatch: dispatch [
    | rows |
    rows := (self peopleMatching: model) inject: (VerticalStack new spacing: 0; yourself) into: [ :col :person |
        col add: (self personCard: person dispatch: dispatch)
    ].
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        backgroundColor: '#F2F2F7';
        add: (self titleBar: 'Search' back: #showList dispatch: dispatch);
        add: (TextField new
            text: (model at: #query) asString;
            placeholder: 'search for';
            margin: 12;
            fontSize: 18;
            rowWeight: 0;
            onChange: [ :val | dispatch value: #{ #type -> #setQuery. #value -> val } ];
            yourself);
        add: (ScrollView new rowWeight: 1; add: rows; yourself);
        yourself
]

EmployeeListXamlApp >> detailView: model dispatch: dispatch [
    | favorite |
    favorite := (model at: #selectedFavorite) == true.
    ^ ScrollView new
        backgroundColor: '#F2F2F7';
        add: (VerticalStack new
            spacing: 0;
            add: (self titleBar: 'Employee' back: #showList dispatch: dispatch);
            add: (VerticalStack new
                spacing: 16;
                margin: 24;
                add: (Card new
                    width: 150;
                    height: 150;
                    cornerRadius: 75;
                    padding: 0;
                    borderThickness: 0;
                    alignment: #center;
                    add: (Image new source: (model at: #selectedPhoto) asString; width: 150; height: 150; aspect: #fill; yourself);
                    yourself);
                add: (Label new text: (model at: #selectedName) asString; fontSize: 24; bold; alignment: #center; color: '#1D1D1F'; yourself);
                add: (Label new text: (model at: #selectedTitle) asString; fontSize: 16; alignment: #center; color: '#8E8E93'; yourself);
                add: (HorizontalStack new
                    spacing: 8;
                    alignment: #center;
                    add: (Label new text: (favorite ifTrue: [ 'Added to favorites' ] ifFalse: [ 'Not in favorites' ]); fontSize: 14; color: '#1D1D1F'; yourself);
                    add: (Label new text: '♥'; fontSize: 20; color: '#0066CC'; visible: favorite; yourself);
                    add: (Switch new isOn: favorite; onChange: [ :val | dispatch value: #{ #type -> #setFavorite. #value -> val } ]; yourself);
                    yourself);
                add: (Label new text: (model at: #selectedEmail) asString; fontSize: 16; color: '#0066CC'; yourself);
                add: (Label new text: (model at: #selectedTwitter) asString; fontSize: 16; color: '#1D1D1F'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EmployeeXaml.xaml + PersonViewModel"
SmalltalkMVUApp subclass: #EmployeeXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

EmployeeXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #favoritesRepository -> ''.
        #person -> ''.
        #propertyGroups -> #( ).
        #personPhoto -> ''.
        #personName -> ''.
        #personTitle -> ''.
        #favoriteStatusText -> ''.
        #isFavorite -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EmployeeXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsFavorite -> [
            model at: #isFavorite putImmutable: (msg at: #value)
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

EmployeeXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: 24;
            spacing: 24;
            add: (Card new
                backgroundColor: #transparent;
                alignment: #center;
                borderColor: '{AppThemeBinding Light=#E5E5EA, Dark=#AEAEB2}';
                borderThickness: 0;
                add: (Image new source: (model at: #personPhoto) asString; width: 150; height: 150; aspect: #fill; yourself);
                yourself);
            add: (Card new
                padding: 20;
                margin: '0,0,0,8';
                backgroundColor: '{AppThemeBinding Light=White, Dark=#48484A}';
                borderColor: '{AppThemeBinding Light=#E5E5EA, Dark=#AEAEB2}';
                borderThickness: 0;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Label new
                        text: (model at: #personName) asString;
                        backgroundColor: #transparent;
                        alignment: #center;
                        fontSize: 24;
                        bold;
                        fontFamily: 'OpenSansRegular';
                        color: '{AppThemeBinding Light=Black, Dark=White}';
                        yourself);
                    add: (Label new
                        text: (model at: #personTitle) asString;
                        backgroundColor: #transparent;
                        alignment: #center;
                        fontSize: 16;
                        fontFamily: 'OpenSansRegular';
                        color: #gray;
                        yourself);
                    add: (HorizontalStack new
                        spacing: 8;
                        alignment: #center;
                        add: (Label new
                            text: (model at: #favoriteStatusText) asString;
                            backgroundColor: #transparent;
                            alignment: #center;
                            fontSize: 14;
                            fontFamily: 'OpenSansRegular';
                            color: '{AppThemeBinding Light=Black, Dark=White}';
                            yourself);
                        add: (Image new source: 'heart.png'; width: 24; height: 24; yourself);
                        add: (Switch new isOn: (model at: #isFavorite); onChange: [ :val | dispatch value: #{ #type -> #setIsFavorite. #value -> val } ]; foregroundColor: '{AppThemeBinding Light=#0066CC, Dark=White}'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (ListView new items: (model at: #propertyGroups); margin: '0,8,0,0'; spacing: 8; yourself);
            yourself);
        yourself
]

"Migrated from MAUI LoginXaml.xaml + LoginXamlViewModel"
SmalltalkMVUApp subclass: #LoginXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

LoginXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #username -> ''.
        #password -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

LoginXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setPassword -> [
            model at: #password putImmutable: (msg at: #value)
        ].
        #setUsername -> [
            model at: #username putImmutable: (msg at: #value)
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

LoginXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Card new
            padding: 24;
            cornerRadius: 16;
            backgroundColor: #white;
            alignment: #center;
            elevation: 4;
            borderColor: '{AppThemeBinding Light=#E5E5EA, Dark=#AEAEB2}';
            borderThickness: 0;
            add: (VerticalStack new
                spacing: 0;
                add: (Label new
                    text: 'Employee Directory';
                    margin: '0,0,0,10';
                    backgroundColor: #transparent;
                    alignment: #center;
                    fontSize: 28;
                    bold;
                    fontFamily: 'OpenSansRegular';
                    color: '{AppThemeBinding Light=Black, Dark=White}';
                    yourself);
                add: (Image new source: 'dotnet_bot.png'; margin: '0,20'; alignment: #center; yourself);
                add: (TextField new
                    text: (model at: #username) asString;
                    margin: '0,10,0,0';
                    backgroundColor: #transparent;
                    onChange: [ :val | dispatch value: #{ #type -> #setUsername. #value -> val } ];
                    placeholder: 'Username';
                    fontSize: 14;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                    placeholderColor: '#888888';
                    borderColor: #transparent;
                    focusBorderColor: '#1C1C1E';
                    yourself);
                add: (TextField new
                    text: (model at: #password) asString;
                    margin: '0,10,0,0';
                    backgroundColor: #transparent;
                    onChange: [ :val | dispatch value: #{ #type -> #setPassword. #value -> val } ];
                    placeholder: 'Password';
                    fontSize: 14;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
                    placeholderColor: '#888888';
                    borderColor: #transparent;
                    focusBorderColor: '#1C1C1E';
                    yourself);
                add: (Button new
                    text: 'Login';
                    padding: '14,10';
                    margin: '0,20,0,0';
                    cornerRadius: 24;
                    height: 48;
                    backgroundColor: '#0078D7';
                    fontSize: 14;
                    bold;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: #white;
                    alignment: #stretch;
                    minimumWidth: 44;
                    yourself);
                add: (Button new
                    text: 'Help';
                    padding: '14,10';
                    margin: '0,10,0,0';
                    cornerRadius: 24;
                    height: 48;
                    backgroundColor: #transparent;
                    fontSize: 14;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: '#0078D7';
                    alignment: #stretch;
                    minimumWidth: 44;
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SearchListXaml.xaml + PersonViewModel"
SmalltalkMVUApp subclass: #SearchListXamlApp
    instanceVariableNames: ''
    classVariableNames: ''.

SearchListXamlApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #favoritesRepository -> ''.
        #person -> ''.
        #propertyGroups -> #( ).
        #searchText -> ''.
        #groups -> #( ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SearchListXamlApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSearchText -> [
            model at: #searchText putImmutable: (msg at: #value)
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

SearchListXamlApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 8;
        padding: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (TextField new
            text: (model at: #searchText) asString;
            margin: '0,0,0,8';
            backgroundColor: #transparent;
            onChange: [ :val | dispatch value: #{ #type -> #setSearchText. #value -> val } ];
            placeholder: 'search for';
            fontSize: 14;
            fontFamily: 'OpenSansRegular';
            foregroundColor: '{AppThemeBinding Light=Black, Dark=White}';
            placeholderColor: '{AppThemeBinding Light=#8E8E93, Dark=#C7C7CC}';
            borderColor: #transparent;
            focusBorderColor: '#1C1C1E';
           ; rowWeight: 0; yourself);
        add: (ListView new items: (model at: #groups); spacing: 8; rowWeight: 1; yourself);
        yourself
]
