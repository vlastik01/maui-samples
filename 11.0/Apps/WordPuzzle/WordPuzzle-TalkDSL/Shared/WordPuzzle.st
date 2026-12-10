"Word Puzzle — 4x4 sliding tiles. Letters are '.NET MAUI ROCKS'; a win shows 'CONGRATULATIONS'."
SmalltalkMVUApp subclass: #WordPuzzleApp
    instanceVariableNames: ''
    classVariableNames: ''.

WordPuzzleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #order -> #(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 0).
        #emptyRow -> 4.
        #emptyCol -> 4.
        #playing -> false.
        #won -> false.
        #seconds -> 0.
        #timeText -> '00:00:00'.
        #isDarkTheme -> false
    }
]

WordPuzzleApp >> pad2: n [
    | s |
    s := n asInteger asString.
    (s size < 2) ifTrue: [ ^ '0' , s ] ifFalse: [ ^ s ]
]

WordPuzzleApp >> clock: total [
    ^ self clockH: 0 m: 0 s: (total asInteger)
]

WordPuzzleApp >> clockH: h m: m s: s [
    (s >= 3600) ifTrue: [ ^ self clockH: (h + 1) m: m s: (s - 3600) ].
    (s >= 60) ifTrue: [ ^ self clockH: h m: (m + 1) s: (s - 60) ].
    ^ ((self pad2: h) , ':') , ((self pad2: m) , ':') , (self pad2: s)
]

WordPuzzleApp >> indexAtRow: row col: col [
    ^ ((row asInteger - 1) * 4) + col asInteger
]

WordPuzzleApp >> swap: model row: r1 col: c1 withRow: r2 col: c2 [
    | order a b posA posB next |
    order := model at: #order.
    posA := self indexAtRow: r1 col: c1.
    posB := self indexAtRow: r2 col: c2.
    a := order at: posA.
    b := order at: posB.
    order := order at: posA putImmutable: b.
    order := order at: posB putImmutable: a.
    next := model at: #order putImmutable: order.
    next := next at: #emptyRow putImmutable: r1.
    ^ next at: #emptyCol putImmutable: c1
]

WordPuzzleApp >> stepsFrom: here to: target [
    (here = target) ifTrue: [ ^ #() ].
    (target > here)
        ifTrue: [ ^ ((here + 1) to: target) ]
        ifFalse: [ ^ ((here - 1) to: target) ]
]

WordPuzzleApp >> shift: model fixed: fixed from: here to: target horizontal: horizontal [
    ^ ((self stepsFrom: here to: target) inject: model into: [ :acc :pos |
        horizontal
            ifTrue: [ self swap: acc row: fixed col: pos withRow: ((acc at: #emptyRow) asInteger) col: ((acc at: #emptyCol) asInteger) ]
            ifFalse: [ self swap: acc row: pos col: fixed withRow: ((acc at: #emptyRow) asInteger) col: ((acc at: #emptyCol) asInteger) ]
    ])
]

WordPuzzleApp >> slide: model row: row col: col [
    | er ec |
    row := row asInteger.
    col := col asInteger.
    er := (model at: #emptyRow) asInteger.
    ec := (model at: #emptyCol) asInteger.
    ((row = er) and: [ col ~= ec ]) ifTrue: [
        ^ self shift: model fixed: row from: ec to: col horizontal: true
    ].
    ((col = ec) and: [ row ~= er ]) ifTrue: [
        ^ self shift: model fixed: col from: er to: row horizontal: false
    ].
    ^ model
]

WordPuzzleApp >> inOrder: order index: i [
    (i > 15) ifTrue: [ ^ ((order at: 16) asInteger) = 0 ].
    (((order at: i) asInteger) = i) ifFalse: [ ^ false ].
    ^ self inOrder: order index: (i + 1)
]

WordPuzzleApp >> scramble: model times: n [
    ^ ((1 to: n) inject: model into: [ :acc :i |
        self slide: acc row: (#(1 2 3 4) atRandom) col: (#(1 2 3 4) atRandom)
    ])
]

WordPuzzleApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #tap -> [
            | row col moved |
            row := (msg at: #row) asInteger.
            col := (msg at: #col) asInteger.
            moved := self slide: model row: row col: col.
            (((model at: #playing) == true) and: [ self inOrder: (moved at: #order) index: 1 ])
                ifTrue: [
                    moved := moved at: #won putImmutable: true.
                    moved at: #playing putImmutable: false
                ]
                ifFalse: [ moved ]
        ].
        #randomize -> [
            | shuffled |
            shuffled := self scramble: model times: 100.
            shuffled := shuffled at: #won putImmutable: false.
            shuffled := shuffled at: #playing putImmutable: true.
            shuffled := shuffled at: #seconds putImmutable: 0.
            shuffled := shuffled at: #timeText putImmutable: '00:00:00'.
            shuffled withCmd: (Cmd delay: 1000 msg: #tick)
        ].
        #tick -> [
            | playing total next |
            playing := (model at: #playing) == true.
            playing ifFalse: [ ^ model ].
            total := ((model at: #seconds) asInteger) + 1.
            next := model at: #seconds putImmutable: total.
            next := next at: #timeText putImmutable: (self clock: total).
            next withCmd: (Cmd delay: 1000 msg: #tick)
        ].
        #_ -> [ model ]
    }
]

WordPuzzleApp >> tileAtRow: row col: col model: model dispatch: dispatch [
    | pos id won letter |
    pos := self indexAtRow: row col: col.
    id := ((model at: #order) at: pos) asInteger.
    (id = 0) ifTrue: [
        ^ Card new
            backgroundColor: '#C28B55';
            padding: 0;
            cornerRadius: 0;
            borderThickness: 0;
            row: (row - 1);
            column: (col - 1);
            yourself
    ].
    won := (model at: #won) == true.
    letter := won
        ifTrue: [ 'CONGRATULATIONS' copyFrom: id to: id ]
        ifFalse: [ '.NET MAUI ROCKS' copyFrom: id to: id ].
    ^ Card new
        backgroundColor: '#FBEFD2';
        cornerRadius: 8;
        margin: '5';
        shadowColor: '#000000';
        shadowOffset: '0,3';
        shadowRadius: 1;
        shadowOpacity: 0.35;
        row: (row - 1);
        column: (col - 1);
        onTap: [ dispatch value: #{ #type -> #tap. #row -> row. #col -> col } ];
        add: (Overlay new
            add: (Label new
                text: letter;
                alignment: #center;
                fontSize: 42;
                fontFamily: 'ArchivoBlack';
                color: '#2E2418';
                yourself);
            add: (Label new
                text: (id asString);
                alignment: #end;
                verticalAlignment: #end;
                fontSize: 13;
                fontFamily: 'InterBold';
                color: '#9C7A4E';
                margin: '0,0,8,6';
                yourself);
            yourself);
        yourself
]

WordPuzzleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ HorizontalStack new
        margin: '16,8,16,16';
        spacing: 28;
        backgroundColor: '#F5F0E6';
        alignment: #center;
        add: (VerticalStack new
            spacing: 12;
            width: 240;
            alignment: #center;
            add: (Label new text: 'Word Puzzle'; alignment: #center; fontSize: 32; fontFamily: 'ArchivoBlack'; color: '#2E2418'; yourself);
            add: (Label new text: 'Solve the puzzle to win!'; alignment: #center; color: '#7B6B55'; yourself);
            add: (Button new
                text: 'Randomize';
                padding: '22,0';
                cornerRadius: 22;
                height: 44;
                backgroundColor: '#C8423A';
                alignment: #center;
                fontSize: 16;
                fontFamily: 'ArchivoBlack';
                foregroundColor: #white;
                onTap: [ dispatch value: #randomize ];
                yourself);
            add: (Card new
                padding: '14,0,18,0';
                cornerRadius: 22;
                height: 44;
                backgroundColor: '#B3FFFFFF';
                alignment: #center;
                borderThickness: 0;
                add: (HorizontalStack new
                    spacing: 8;
                    alignment: #center;
                    add: (Image new source: 'stopwatch.png'; width: 22; height: 22; yourself);
                    add: (Label new text: ((model at: #timeText) asString); alignment: #center; fontSize: 18; fontFamily: 'ArchivoBlack'; color: '#2E2418'; yourself);
                    yourself);
                yourself);
            add: (HorizontalStack new
                spacing: 8;
                alignment: #center;
                add: (Image new source: 'dotnet_bot.png'; height: 22; yourself);
                add: (Label new text: 'Made with .NET MAUI'; alignment: #center; fontSize: 13; color: '#7B6B55'; yourself);
                yourself);
            yourself);
        add: (Card new
            width: 520;
            height: 520;
            padding: 6;
            cornerRadius: 14;
            backgroundColor: '#C28B55';
            alignment: #center;
            borderThickness: 0;
            shadowColor: '#000000';
            shadowOffset: '0,10';
            shadowRadius: 20;
            shadowOpacity: 0.25;
            add: (Grid new
                columns: 4;
                rows: 4;
                spacing: 0;
                width: 500;
                height: 500;
                add: (self tileAtRow: 1 col: 1 model: model dispatch: dispatch);
                add: (self tileAtRow: 1 col: 2 model: model dispatch: dispatch);
                add: (self tileAtRow: 1 col: 3 model: model dispatch: dispatch);
                add: (self tileAtRow: 1 col: 4 model: model dispatch: dispatch);
                add: (self tileAtRow: 2 col: 1 model: model dispatch: dispatch);
                add: (self tileAtRow: 2 col: 2 model: model dispatch: dispatch);
                add: (self tileAtRow: 2 col: 3 model: model dispatch: dispatch);
                add: (self tileAtRow: 2 col: 4 model: model dispatch: dispatch);
                add: (self tileAtRow: 3 col: 1 model: model dispatch: dispatch);
                add: (self tileAtRow: 3 col: 2 model: model dispatch: dispatch);
                add: (self tileAtRow: 3 col: 3 model: model dispatch: dispatch);
                add: (self tileAtRow: 3 col: 4 model: model dispatch: dispatch);
                add: (self tileAtRow: 4 col: 1 model: model dispatch: dispatch);
                add: (self tileAtRow: 4 col: 2 model: model dispatch: dispatch);
                add: (self tileAtRow: 4 col: 3 model: model dispatch: dispatch);
                add: (self tileAtRow: 4 col: 4 model: model dispatch: dispatch);
                yourself);
            yourself);
        yourself
]
