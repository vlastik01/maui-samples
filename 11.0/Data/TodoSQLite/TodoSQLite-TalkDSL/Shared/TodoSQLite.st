"Migrated from MAUI TodoItemPage.xaml + TodoItemPageViewModel"
SmalltalkMVUApp subclass: #TodoItemPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TodoItemPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #name -> ''.
        #notes -> ''.
        #done -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TodoItemPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setDone -> [
            model at: #done putImmutable: (msg at: #value)
        ].
        #setName -> [
            model at: #name putImmutable: (msg at: #value)
        ].
        #setNotes -> [
            model at: #notes putImmutable: (msg at: #value)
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

TodoItemPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 16;
            alignment: #start;
            add: (Card new
                padding: 16;
                cornerRadius: 20;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221C18}';
                borderColor: '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'Name'; fontSize: 14; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                        add: (TextField new
                            text: (model at: #name) asString;
                            backgroundColor: '{AppThemeBinding Light=#F3ECE4, Dark=#2E2621}';
                            onChange: [ :val | dispatch value: #{ #type -> #setName. #value -> val } ];
                            placeholder: 'What needs doing?';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}';
                            placeholderColor: '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}';
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'Notes'; fontSize: 14; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                        add: (TextField new
                            text: (model at: #notes) asString;
                            backgroundColor: '{AppThemeBinding Light=#F3ECE4, Dark=#2E2621}';
                            onChange: [ :val | dispatch value: #{ #type -> #setNotes. #value -> val } ];
                            placeholder: 'Add a note (optional)';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}';
                            placeholderColor: '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '16,14';
                cornerRadius: 20;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221C18}';
                borderColor: '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        equalChildren: true;
                        spacing: 14;
                        add: (VerticalStack new
                            spacing: 2;
                            alignment: #center;
                            add: (Label new text: 'Done'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}'; yourself);
                            add: (Label new text: 'Mark the task as finished'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                            yourself);
                        add: (Switch new isOn: (model at: #done); alignment: #center; onChange: [ :val | dispatch value: #{ #type -> #setDone. #value -> val } ]; foregroundColor: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (VerticalStack new
                margin: '0,8,0,0';
                spacing: 10;
                add: (Button new
                    text: 'Save';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}';
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#3D0C00}';
                    alignment: #stretch;
                    minimumWidth: 48;
                    onTap: [ dispatch value: #saveClicked ];
                    yourself);
                add: (Button new
                    text: 'Delete';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#FDE7EA, Dark=#4A1620}';
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#B4123A, Dark=#FFB3C1}';
                    alignment: #stretch;
                    minimumWidth: 48;
                    onTap: [ dispatch value: #deleteClicked ];
                    yourself);
                add: (Button new
                    text: 'Cancel';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: #transparent;
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}';
                    alignment: #stretch;
                    minimumWidth: 48;
                    onTap: [ dispatch value: #cancelClicked ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TodoListPage.xaml + TodoListPageViewModel"
SmalltalkMVUApp subclass: #TodoListPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TodoListPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( ).
        #nextId -> 1.
        #route -> #list.
        #editId -> 0.
        #name -> ''.
        #notes -> ''.
        #done -> false.
        #error -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TodoListPageApp >> update: msg model: model [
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
        #itemAdded -> [
            | next |
            next := model at: #route putImmutable: #edit.
            next := next at: #editId putImmutable: 0.
            next := next at: #name putImmutable: ''.
            next := next at: #notes putImmutable: ''.
            next := next at: #done putImmutable: false.
            next at: #error putImmutable: ''
        ].
        #openItem -> [
            | next |
            next := model at: #route putImmutable: #edit.
            next := next at: #editId putImmutable: (msg at: #id).
            next := next at: #name putImmutable: (msg at: #name).
            next := next at: #notes putImmutable: (msg at: #notes).
            next := next at: #done putImmutable: ((msg at: #done) == true).
            next at: #error putImmutable: ''
        ].
        #setName -> [
            | next |
            next := model at: #name putImmutable: (msg at: #value).
            next at: #error putImmutable: ''
        ].
        #setNotes -> [ model at: #notes putImmutable: (msg at: #value) ].
        #setDone -> [ model at: #done putImmutable: ((msg at: #value) == true) ].
        #saveClicked -> [ self saveItem: model ].
        #deleteClicked -> [ self deleteItem: model ].
        #cancelClicked -> [ model at: #route putImmutable: #list ].
        #_ -> [ model ]
    }
]

TodoListPageApp >> item: item name: name notes: notes done: done [
    | next |
    next := item at: #name putImmutable: name.
    next := next at: #notes putImmutable: notes.
    next at: #done putImmutable: done
]

TodoListPageApp >> saveItem: model [
    | name |
    name := (model at: #name) asString.
    (name isNullOrWhiteSpace) ifTrue: [
        ^ model at: #error putImmutable: 'Name Required. Please enter a name for the todo item.'
    ].
    ^ self storeItem: model
]

TodoListPageApp >> storeItem: model [
    | id name notes done items nextId stored |
    id := model at: #editId.
    name := (model at: #name) asString.
    notes := (model at: #notes) asString.
    done := (model at: #done) == true.
    items := model at: #items.
    (id = 0) ifTrue: [
        nextId := model at: #nextId.
        stored := items addImmutable: #{ #id -> nextId. #name -> name. #notes -> notes. #done -> done }.
        ^ ((model at: #items putImmutable: stored) at: #nextId putImmutable: (nextId + 1)) at: #route putImmutable: #list
    ].
    stored := items collect: [ :item |
        ((item at: #id) = id)
            ifTrue: [ self item: item name: name notes: notes done: done ]
            ifFalse: [ item ]
    ].
    ^ (model at: #items putImmutable: stored) at: #route putImmutable: #list
]

TodoListPageApp >> deleteItem: model [
    | id |
    id := model at: #editId.
    (id = 0) ifTrue: [ ^ model ].
    ^ (model at: #items putImmutable: ((model at: #items) select: [ :item | ((item at: #id) = id) not ])) at: #route putImmutable: #list
]

TodoListPageApp >> doneCount: items [
    ^ items inject: 0 into: [ :n :item |
        ((item at: #done) == true) ifTrue: [ n + 1 ] ifFalse: [ n ]
    ]
]

TodoListPageApp >> summaryOf: items [
    | total done |
    total := items size.
    (total = 0) ifTrue: [ ^ 'Nothing on your list' ].
    done := self doneCount: items.
    ^ ((done asString) , ' of ') , ((total asString) , ' done')
]

TodoListPageApp >> progressOf: items [
    | total |
    total := items size.
    (total = 0) ifTrue: [ ^ 0 ].
    ^ (self doneCount: items) / total
]

TodoListPageApp >> itemCard: item dispatch: dispatch [
    | done notes |
    done := (item at: #done) == true.
    notes := (item at: #notes) asString.
    ^ Card new
        margin: '20,4';
        padding: 16;
        cornerRadius: 20;
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221C18}';
        borderColor: '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}';
        onTap: [ dispatch value: #{ #type -> #openItem. #id -> (item at: #id). #name -> (item at: #name). #notes -> (item at: #notes). #done -> (item at: #done) } ];
        add: (Grid new
            columns: 3;
            columnWidths: '36,*,auto';
            spacing: 14;
            add: (Card new
                column: 0;
                width: 28;
                height: 28;
                cornerRadius: 14;
                padding: 0;
                borderThickness: 1;
                borderColor: (done ifTrue: [ '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}' ] ifFalse: [ '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}' ]);
                backgroundColor: (done ifTrue: [ '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}' ] ifFalse: [ '#00000000' ]);
                add: (Label new
                    text: '';
                    fontFamily: 'MaterialIconsRound';
                    fontSize: 16;
                    alignment: #center;
                    color: '{AppThemeBinding Light=#FFFFFF, Dark=#3D0C00}';
                    visible: done;
                    yourself);
                yourself);
            add: (VerticalStack new
                column: 1;
                spacing: 2;
                add: (Label new
                    text: (item at: #name) asString;
                    fontSize: 17;
                    fontFamily: 'InterSemiBold';
                    color: (done ifTrue: [ '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}' ] ifFalse: [ '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}' ]);
                    yourself);
                add: (Label new
                    text: notes;
                    fontSize: 14;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}';
                    visible: (notes isEmpty not);
                    yourself);
                yourself);
            add: (Label new
                column: 2;
                text: '';
                fontFamily: 'MaterialIconsRound';
                fontSize: 22;
                color: '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}';
                yourself);
            yourself);
        yourself
]

TodoListPageApp >> listBody: model dispatch: dispatch [
    | items |
    items := model at: #items.
    (items isEmpty) ifTrue: [
        ^ VerticalStack new
            spacing: 10;
            margin: '40,24';
            add: (Image new source: 'memo.png'; width: 112; height: 112; alignment: #center; yourself);
            add: (Label new text: 'Nothing to do yet'; fontSize: 22; fontFamily: 'YoungSerif'; alignment: #center; color: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}'; yourself);
            add: (Label new text: 'Tap Add New Item to write down your first task. It is saved on this device.'; fontSize: 16; fontFamily: 'InterRegular'; alignment: #center; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
            yourself
    ].
    ^ ScrollView new
        add: (items inject: (VerticalStack new spacing: 8; yourself) into: [ :col :item |
            col add: (self itemCard: item dispatch: dispatch)
        ]);
        yourself
]

TodoListPageApp >> listView: model dispatch: dispatch [
    | items |
    items := model at: #items.
    ^ VerticalStack new
        equalChildren: true;
        spacing: 8;
        backgroundColor: '{AppThemeBinding Light=#FAF6F1, Dark=#15110E}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: '20,16,20,14';
            spacing: 4;
            rowWeight: 0;
            add: (HorizontalStack new
                spacing: 6;
                add: (Label new
                    text: '';
                    alignment: #center;
                    fontSize: 16;
                    fontFamily: 'MaterialIconsRound';
                    color: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}';
                    yourself);
                add: (Label new
                    text: 'On this device';
                    alignment: #center;
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}';
                    yourself);
                yourself);
            add: (Label new text: 'Todo'; fontSize: 40; fontFamily: 'YoungSerif'; color: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}'; yourself);
            add: (Label new text: (self summaryOf: items); fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
            add: (ProgressBar new progress: (self progressOf: items); margin: '0,10,0,0'; foregroundColor: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}'; height: 8; yourself);
            yourself);
        add: (self listBody: model dispatch: dispatch);
        add: (Button new
            text: 'Add New Item';
            padding: '20,12';
            margin: '20,8,20,16';
            cornerRadius: 14;
            backgroundColor: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}';
            fontSize: 16;
            fontFamily: 'InterSemiBold';
            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#3D0C00}';
            alignment: #stretch;
            rowWeight: 0;
            onTap: [ dispatch value: #itemAdded ];
            yourself);
        yourself
]

TodoListPageApp >> editView: model dispatch: dispatch [
    | error |
    error := (model at: #error) asString.
    ^ ScrollView new
        backgroundColor: '{AppThemeBinding Light=#FAF6F1, Dark=#15110E}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 16;
            add: (Label new
                text: error;
                fontSize: 14;
                fontFamily: 'InterSemiBold';
                color: '{AppThemeBinding Light=#B4123A, Dark=#FFB3C1}';
                visible: (error isEmpty not);
                yourself);
            add: (Card new
                padding: 16;
                cornerRadius: 20;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221C18}';
                borderColor: '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'Name'; fontSize: 14; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                        add: (TextField new
                            text: (model at: #name) asString;
                            backgroundColor: '{AppThemeBinding Light=#F3ECE4, Dark=#2E2621}';
                            onChange: [ :val | dispatch value: #{ #type -> #setName. #value -> val } ];
                            placeholder: 'What needs doing?';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}';
                            placeholderColor: '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}';
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'Notes'; fontSize: 14; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                        add: (TextField new
                            text: (model at: #notes) asString;
                            backgroundColor: '{AppThemeBinding Light=#F3ECE4, Dark=#2E2621}';
                            onChange: [ :val | dispatch value: #{ #type -> #setNotes. #value -> val } ];
                            placeholder: 'Add a note (optional)';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}';
                            placeholderColor: '{AppThemeBinding Light=#6E6157, Dark=#A89A8E}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '16,14';
                cornerRadius: 20;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#221C18}';
                borderColor: '{AppThemeBinding Light=#ECE3D9, Dark=#3A312A}';
                borderThickness: 1;
                add: (HorizontalStack new
                    spacing: 14;
                    add: (VerticalStack new
                        spacing: 2;
                        add: (Label new text: 'Done'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#221A15, Dark=#F8F1EA}'; yourself);
                        add: (Label new text: 'Mark the task as finished'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; yourself);
                        yourself);
                    add: (Switch new isOn: ((model at: #done) == true); onChange: [ :val | dispatch value: #{ #type -> #setDone. #value -> val } ]; yourself);
                    yourself);
                yourself);
            add: (Button new text: 'Save'; padding: '20,12'; cornerRadius: 14; backgroundColor: '{AppThemeBinding Light=#C93C27, Dark=#FF8A6E}'; fontSize: 16; fontFamily: 'InterSemiBold'; foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#3D0C00}'; alignment: #stretch; onTap: [ dispatch value: #saveClicked ]; yourself);
            add: (Button new text: 'Delete'; padding: '20,12'; cornerRadius: 14; backgroundColor: '{AppThemeBinding Light=#FDE7EA, Dark=#4A1620}'; fontSize: 16; fontFamily: 'InterSemiBold'; foregroundColor: '{AppThemeBinding Light=#B4123A, Dark=#FFB3C1}'; alignment: #stretch; onTap: [ dispatch value: #deleteClicked ]; yourself);
            add: (Button new text: 'Cancel'; padding: '20,12'; cornerRadius: 14; backgroundColor: #transparent; fontSize: 16; fontFamily: 'InterSemiBold'; foregroundColor: '{AppThemeBinding Light=#6A5D53, Dark=#BFB1A5}'; alignment: #stretch; onTap: [ dispatch value: #cancelClicked ]; yourself);
            yourself);
        yourself
]

TodoListPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ((model at: #route) == #edit) ifTrue: [ ^ self editView: model dispatch: dispatch ].
    ^ self listView: model dispatch: dispatch
]
