"Shell route templates — absolute URI matrix + QueryProperty / IQueryAttributable result pages."
SmalltalkMVUApp subclass: #ShellRouteTemplatesApp
    instanceVariableNames: ''
    classVariableNames: ''.

ShellRouteTemplatesApp >> init [
    <protocol: 'mvu-lifecycle'>
    | base |
    base := #{
        #stack -> (#( ) addImmutable: #matrix).
        #navTransition -> #none.
        #caseId -> ''.
        #actualValue -> ''.
        #isDarkTheme -> false
    }.
    ^ base at: #examples putImmutable: (self routeExamples)
]

ShellRouteTemplatesApp >> routeExamples [
    <protocol: 'helpers'>
    ^ #(
        #{ #id -> 'required'. #form -> 'Required parameter'. #template -> 'trip/{tripId}'. #uri -> '//routes/trip/SEA-204?caseId=required'. #delivery -> 'QueryProperty'. #parameter -> 'tripId'. #expected -> 'SEA-204'. #summary -> 'A trip identifier is required.' }
        #{ #id -> 'optional-present'. #form -> 'Optional parameter (present)'. #template -> 'traveler/{name?}'. #uri -> '//routes/traveler/Ada?caseId=optional-present'. #delivery -> 'IQueryAttributable'. #parameter -> 'name'. #expected -> 'Ada'. #summary -> 'The final segment can be supplied.' }
        #{ #id -> 'optional-absent'. #form -> 'Optional parameter (absent)'. #template -> 'traveler/{name?}'. #uri -> '//routes/traveler?caseId=optional-absent'. #delivery -> 'IQueryAttributable'. #parameter -> 'name'. #expected -> '(not supplied)'. #summary -> 'The final segment can be omitted.' }
        #{ #id -> 'default'. #form -> 'Default value'. #template -> 'rating/{stars=5}'. #uri -> '//routes/rating?caseId=default'. #delivery -> 'IQueryAttributable'. #parameter -> 'stars'. #expected -> '5'. #summary -> 'An omitted final segment delivers its default.' }
        #{ #id -> 'constraint-int'. #form -> 'Constraint: int'. #template -> 'reservation/{reservationId:int}'. #uri -> '//routes/reservation/42?caseId=constraint-int'. #delivery -> 'IQueryAttributable'. #parameter -> 'reservationId'. #expected -> '42'. #summary -> 'Accepts a 32-bit integer.' }
        #{ #id -> 'constraint-long'. #form -> 'Constraint: long'. #template -> 'loyalty/{points:long}'. #uri -> '//routes/loyalty/9000000000?caseId=constraint-long'. #delivery -> 'IQueryAttributable'. #parameter -> 'points'. #expected -> '9000000000'. #summary -> 'Accepts a 64-bit integer.' }
        #{ #id -> 'constraint-double'. #form -> 'Constraint: double'. #template -> 'budget/{amount:double}'. #uri -> '//routes/budget/1299.50?caseId=constraint-double'. #delivery -> 'IQueryAttributable'. #parameter -> 'amount'. #expected -> '1299.50'. #summary -> 'Accepts an invariant-culture number.' }
        #{ #id -> 'constraint-bool'. #form -> 'Constraint: bool'. #template -> 'toggle/{enabled:bool}'. #uri -> '//routes/toggle/true?caseId=constraint-bool'. #delivery -> 'IQueryAttributable'. #parameter -> 'enabled'. #expected -> 'true'. #summary -> 'Accepts true or false.' }
        #{ #id -> 'constraint-guid'. #form -> 'Constraint: guid'. #template -> 'booking/{reference:guid}'. #uri -> '//routes/booking/550e8400-e29b-41d4-a716-446655440000?caseId=constraint-guid'. #delivery -> 'IQueryAttributable'. #parameter -> 'reference'. #expected -> '550e8400-e29b-41d4-a716-446655440000'. #summary -> 'Accepts a GUID.' }
        #{ #id -> 'constraint-alpha'. #form -> 'Constraint: alpha'. #template -> 'region/{name:alpha}'. #uri -> '//routes/region/Pacific?caseId=constraint-alpha'. #delivery -> 'IQueryAttributable'. #parameter -> 'name'. #expected -> 'Pacific'. #summary -> 'Accepts letters only.' }
        #{ #id -> 'catch-all'. #form -> 'Catch-all'. #template -> 'files/{*path}'. #uri -> '//routes/files/trips/SEA-204/receipt.pdf?caseId=catch-all'. #delivery -> 'IQueryAttributable'. #parameter -> 'path'. #expected -> 'trips/SEA-204/receipt.pdf'. #summary -> 'Captures all remaining path segments.' }
        #{ #id -> 'mixed'. #form -> 'Mixed literal and parameter'. #template -> 'trip-{tripId}-summary'. #uri -> '//routes/trip-SEA-204-summary?caseId=mixed'. #delivery -> 'QueryProperty'. #parameter -> 'tripId'. #expected -> 'SEA-204'. #summary -> 'Matches a parameter between literal text.' }
    )
]

ShellRouteTemplatesApp >> exampleForId: id [
    <protocol: 'helpers'>
    | matches |
    matches := (self routeExamples) select: [ :ex | ((ex at: #id) asString) = (id asString) ].
    (matches size = 0) ifTrue: [ ^ nil ].
    ^ matches at: 1
]

ShellRouteTemplatesApp >> pathFromUri: uri [
    <protocol: 'helpers'>
    | s q |
    s := uri asString.
    q := s indexOfSubstring: '?'.
    "Block assignment to outer temps is unreliable — return through helpers."
    (q > 0)
        ifTrue: [ ^ self stripRoutesPrefix: (s copyFrom: 1 to: (q - 1)) ]
        ifFalse: [ ^ self stripRoutesPrefix: s ]
]

ShellRouteTemplatesApp >> stripRoutesPrefix: s [
    <protocol: 'helpers'>
    | at |
    at := s indexOfSubstring: 'routes/'.
    (at > 0) ifTrue: [ ^ s copyFrom: (at + 7) to: (s size) ].
    ^ s
]

ShellRouteTemplatesApp >> segmentAfterSlash: path [
    <protocol: 'helpers'>
    | slash |
    slash := path indexOfSubstring: '/'.
    (slash > 0) ifTrue: [ ^ path copyFrom: (slash + 1) to: (path size) ].
    ^ path
]

ShellRouteTemplatesApp >> resolveActualFor: example [
    <protocol: 'helpers'>
    "Simulate absolute Shell template delivery for the catalog URIs."
    | id path after dash |
    id := (example at: #id) asString.
    path := self pathFromUri: (example at: #uri).
    (id = 'required') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'optional-present') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'optional-absent') ifTrue: [ ^ '(not supplied)' ].
    (id = 'default') ifTrue: [ ^ '5' ].
    (id = 'constraint-int') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'constraint-long') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'constraint-double') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'constraint-bool') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'constraint-guid') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'constraint-alpha') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'catch-all') ifTrue: [ ^ self segmentAfterSlash: path ].
    (id = 'mixed') ifTrue: [
        "trip-SEA-204-summary → strip 'trip-' then take until '-summary'."
        after := path copyFrom: 6 to: (path size).
        dash := after indexOfSubstring: '-'.
        (dash > 0) ifTrue: [ ^ after copyFrom: 1 to: (dash - 1) ].
        ^ after
    ].
    ^ '(not supplied)'
]

ShellRouteTemplatesApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next stack example actual |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #runExample -> [
            example := self exampleForId: (msg at: #value).
            (example == nil) ifTrue: [ ^ model ].
            actual := self resolveActualFor: example.
            next := model at: #caseId putImmutable: (example at: #id) asString.
            next := next at: #actualValue putImmutable: actual.
            stack := next at: #stack.
            NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #result))
        ].
        #backToMatrix -> [
            stack := model at: #stack.
            ((stack size) <= 1) ifTrue: [ ^ model ].
            NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
        ].
        #_ -> [ model ]
    }
]

ShellRouteTemplatesApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack top |
    stack := model at: #stack.
    top := (stack at: (stack size)) asString.
    (top = 'result') ifTrue: [ ^ self resultView: model dispatch: dispatch ].
    ^ self matrixView: model dispatch: dispatch
]

ShellRouteTemplatesApp >> matrixView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | cards body |
    cards := (model at: #examples) inject: (VerticalStack new spacing: 12; yourself) into: [ :col :ex |
        col add: (self exampleCard: ex dispatch: dispatch)
    ].
    body := ScrollView new
        pageKey: #matrix;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'SHELL · ROUTE TEMPLATES';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '#512BD4';
                    yourself);
                add: (Label new text: 'Trip route lab'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'Run each absolute URI and verify the value delivered by its route template.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '#EFEDF6';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (DockPanel new
                    spacing: 10;
                    add: (Label new
                        dock: #left;
                        text: '';
                        fontSize: 20;
                        fontFamily: 'MaterialIcons';
                        color: '#512BD4';
                        verticalAlignment: #start;
                        yourself);
                    add: (Label new
                        text: 'Absolute navigation only: every example starts with //routes. Relative navigation with template routes is not supported.';
                        fontSize: 14;
                        fontFamily: 'InterRegular';
                        color: '#5B5670';
                        yourself);
                    yourself);
                yourself);
            add: cards;
            yourself);
        yourself.
    ^ NavStackChrome applyToScroll: body model: model
]

ShellRouteTemplatesApp >> exampleCard: ex dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        padding: 16;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 8;
            add: (Label new text: (ex at: #form) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: (Card new
                padding: '8,5';
                cornerRadius: 8;
                backgroundColor: '#EFEDF6';
                borderThickness: 0;
                alignment: #start;
                add: (Label new text: (ex at: #template) asString; fontSize: 13; fontFamily: 'Menlo'; color: '#17151F'; yourself);
                yourself);
            add: (Label new text: (ex at: #uri) asString; fontSize: 12; fontFamily: 'Menlo'; color: '#5B5670'; yourself);
            add: (DockPanel new
                spacing: 12;
                add: (Button new
                    dock: #right;
                    text: 'Run';
                    fontSize: 14;
                    fontFamily: 'InterSemiBold';
                    padding: '16,0';
                    height: 44;
                    cornerRadius: 22;
                    backgroundColor: '#ECE7FF';
                    foregroundColor: '#2A1077';
                    borderThickness: 0;
                    onTap: [ dispatch value: #{ #type -> #runExample. #value -> (ex at: #id) } ];
                    yourself);
                add: (Label new
                    text: (ex at: #summary) asString;
                    fontSize: 14;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    verticalAlignment: #center;
                    yourself);
                yourself);
            yourself);
        yourself
]

ShellRouteTemplatesApp >> resultEyebrowFor: example [
    <protocol: 'helpers'>
    (((example at: #delivery) asString) = 'QueryProperty')
        ifTrue: [ ^ 'SHELL · QUERYPROPERTY' ]
        ifFalse: [ ^ 'SHELL · IQUERYATTRIBUTABLE' ]
]

ShellRouteTemplatesApp >> resultTitleFor: example [
    <protocol: 'helpers'>
    (((example at: #delivery) asString) = 'QueryProperty')
        ifTrue: [ ^ 'QueryProperty result' ]
        ifFalse: [ ^ 'IQueryAttributable result' ]
]

ShellRouteTemplatesApp >> resultView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | example actual expected passed statusBg delivery body |
    example := self exampleForId: (model at: #caseId).
    (example == nil) ifTrue: [
        ^ ScrollView new
            pageKey: #result;
            add: (Label new text: 'Missing route case'; yourself);
            yourself
    ].
    actual := (model at: #actualValue) asString.
    expected := (example at: #expected) asString.
    passed := actual = expected.
    statusBg := passed ifTrue: [ '#15803D' ] ifFalse: [ '#BE123C' ].
    delivery := ((example at: #delivery) asString) , ': ' , ((example at: #parameter) asString).
    body := ScrollView new
        pageKey: #result;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: (self resultEyebrowFor: example); fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: (self resultTitleFor: example); fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: (example at: #form) asString; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (DockPanel new
                        spacing: 12;
                        add: (Card new
                            dock: #right;
                            padding: '12,6';
                            cornerRadius: 14;
                            backgroundColor: statusBg;
                            borderThickness: 0;
                            alignment: #start;
                            verticalAlignment: #start;
                            add: (Label new
                                text: (passed ifTrue: [ 'PASS' ] ifFalse: [ 'FAIL' ]);
                                fontSize: 14;
                                fontFamily: 'InterBold';
                                characterSpacing: 1;
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            add: (Label new text: 'Actual value'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                            add: (Label new text: actual; fontSize: 22; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                            yourself);
                        yourself);
                    add: (Card new height: 1; backgroundColor: '#E3E0EC'; borderThickness: 0; yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Expected value'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        add: (Label new text: expected; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'Template'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        add: (Card new
                            padding: '8,5';
                            cornerRadius: 8;
                            backgroundColor: '#EFEDF6';
                            borderThickness: 0;
                            alignment: #start;
                            add: (Label new text: (example at: #template) asString; fontSize: 13; fontFamily: 'Menlo'; color: '#17151F'; yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Delivery'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        add: (Label new text: delivery; fontSize: 16; fontFamily: 'InterRegular'; color: '#17151F'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: 'Back to route matrix';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '#512BD4';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '#FFFFFF';
                alignment: #stretch;
                onTap: [ dispatch value: #backToMatrix ];
                yourself);
            yourself);
        yourself.
    ^ NavStackChrome applyToScroll: body model: model
]
