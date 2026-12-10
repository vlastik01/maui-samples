"Migrated from MAUI MainPage.xaml + MainPage.xaml.cs (Calculator sample)"
SmalltalkMVUApp subclass: #CalculatorApp
    instanceVariableNames: ''
    classVariableNames: ''.

CalculatorApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #currentCalculation -> ''.
        #resultText -> '0'.
        #currentEntry -> ''.
        #currentState -> 1.
        #mathOperator -> ''.
        #firstNumber -> 0.0.
        #secondNumber -> 0.0.
        #decimalFormat -> 'N0'.
        #status -> 'Ready'
    }
]

CalculatorApp >> calcParse: raw [
    | n |
    (raw == nil) ifTrue: [ ^ 0.0 ].
    n := (raw asString) tryParseFloat.
    ^ (n == nil) ifTrue: [ 0.0 ] ifFalse: [ n ]
]

CalculatorApp >> calcFormat: value format: fmt [
    | n |
    n := self calcParse: value.
    (fmt = 'N0') ifTrue: [ ^ (n asInteger) asString ].
    ^ n asString
]

CalculatorApp >> calcOperate: a op: op b: b [
    (op = '÷') ifTrue: [ ^ a / b ].
    (op = '×') ifTrue: [ ^ a * b ].
    (op = '+') ifTrue: [ ^ a + b ].
    (op = '-') ifTrue: [ ^ a - b ].
    ^ 0.0
]

CalculatorApp >> lockNumber: model [
    "Do not assign outer temps inside ifTrue: blocks — interpreter block envs are copies."
    | number state withNumber |
    number := self calcParse: (model at: #resultText).
    state := model at: #currentState.
    withNumber := (state = 1)
        ifTrue: [ model at: #firstNumber putImmutable: number ]
        ifFalse: [ model at: #secondNumber putImmutable: number ].
    ^ withNumber at: #currentEntry putImmutable: ''
]

CalculatorApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #clear -> [
            | next |
            next := model at: #firstNumber putImmutable: 0.0.
            next := next at: #secondNumber putImmutable: 0.0.
            next := next at: #currentState putImmutable: 1.
            next := next at: #decimalFormat putImmutable: 'N0'.
            next := next at: #resultText putImmutable: '0'.
            next := next at: #currentEntry putImmutable: ''.
            next := next at: #currentCalculation putImmutable: ''.
            next at: #mathOperator putImmutable: ''
        ].
        #selectNumber -> [
            | pressed entry state result next replace fmt flipped |
            pressed := (msg at: #value) asString.
            entry := ((model at: #currentEntry) asString) , pressed.
            state := model at: #currentState.
            result := (model at: #resultText) asString.
            fmt := model at: #decimalFormat.
            "Avoid chained or: (broken) and := inside blocks (block env is a copy)."
            flipped := (state < 0) ifTrue: [ state * -1 ] ifFalse: [ state ].
            replace := (state < 0)
                ifTrue: [ true ]
                ifFalse: [
                    ((result = '0') and: [ pressed = '0' ])
                        ifTrue: [ true ]
                        ifFalse: [
                            (((entry size) <= 1) and: [ pressed ~= '0' ])
                                ifTrue: [ true ]
                                ifFalse: [ false ] ] ].
            next := model at: #currentEntry putImmutable: entry.
            next := next at: #currentState putImmutable: flipped.
            next := replace
                ifTrue: [ next at: #resultText putImmutable: pressed ]
                ifFalse: [ next at: #resultText putImmutable: (result , pressed) ].
            ((pressed = '.') and: [ fmt ~= 'N2' ])
                ifTrue: [ next at: #decimalFormat putImmutable: 'N2' ]
                ifFalse: [ next ]
        ].
        #selectOperator -> [
            | next |
            next := self lockNumber: model.
            next := next at: #currentState putImmutable: -2.
            next at: #mathOperator putImmutable: (msg at: #value) asString
        ].
        #calculate -> [
            | state locked first second op result fmt next |
            state := model at: #currentState.
            (state = 2) ifFalse: [ ^ model ].
            locked := ((self calcParse: (model at: #secondNumber)) = 0.0)
                ifTrue: [ self lockNumber: model ]
                ifFalse: [ model ].
            first := self calcParse: (locked at: #firstNumber).
            second := self calcParse: (locked at: #secondNumber).
            op := (locked at: #mathOperator) asString.
            result := self calcOperate: first op: op b: second.
            fmt := locked at: #decimalFormat.
            next := locked at: #currentCalculation putImmutable: ((first asString) , ' ' , op , ' ' , (second asString)).
            next := next at: #resultText putImmutable: (self calcFormat: result format: fmt).
            next := next at: #firstNumber putImmutable: result.
            next := next at: #secondNumber putImmutable: 0.0.
            next := next at: #currentState putImmutable: -1.
            next at: #currentEntry putImmutable: ''
        ].
        #negative -> [
            | state next |
            state := model at: #currentState.
            (state = 1) ifFalse: [ ^ model ].
            next := model at: #secondNumber putImmutable: -1.0.
            next := next at: #mathOperator putImmutable: '×'.
            next := next at: #currentState putImmutable: 2.
            self update: #{ #type -> #calculate } model: next
        ].
        #percentage -> [
            | state next |
            state := model at: #currentState.
            (state = 1) ifFalse: [ ^ model ].
            next := self lockNumber: model.
            next := next at: #decimalFormat putImmutable: 'N2'.
            next := next at: #secondNumber putImmutable: 0.01.
            next := next at: #mathOperator putImmutable: '×'.
            next := next at: #currentState putImmutable: 2.
            self update: #{ #type -> #calculate } model: next
        ].
        #_ -> [ model ]
    }
]

CalculatorApp >> calcButton: label action: actionSymbol value: value dispatch: dispatch [
    ^ Button new
        text: label;
        padding: 0;
        cornerRadius: 0;
        backgroundColor: #transparent;
        borderThickness: 0;
        fontSize: 32;
        fontFamily: 'OpenSansRegular';
        foregroundColor: '#b9aaee';
        alignment: #stretch;
        onTap: [
            (value == nil)
                ifTrue: [ dispatch value: actionSymbol ]
                ifFalse: [ dispatch value: #{ #type -> actionSymbol. #value -> value } ] ];
        yourself
]

CalculatorApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#2B0B98';
        padding: 16;
        add: (Overlay new
            dock: #top;
            height: 168;
            add: (Label new
                text: (model at: #currentCalculation);
                fontSize: 22;
                fontFamily: 'OpenSansRegular';
                color: '#b9aaee';
                alignment: #end;
                verticalAlignment: #start;
                yourself);
            add: (Label new
                text: (model at: #resultText);
                fontSize: 64;
                bold: true;
                fontFamily: 'OpenSansRegular';
                color: '#b9aaee';
                alignment: #end;
                verticalAlignment: #end;
                yourself);
            add: (Spacer new
                height: 1;
                backgroundColor: '#E5E5E1';
                alignment: #stretch;
                verticalAlignment: #end;
                yourself);
            yourself);
        add: (VerticalStack new
            equalChildren: true;
            spacing: 2;
            add: (DockPanel new
                equalChildren: true;
                spacing: 2;
                add: (self calcButton: 'C' action: #clear value: nil dispatch: dispatch);
                add: (self calcButton: '+/-' action: #negative value: nil dispatch: dispatch);
                add: (self calcButton: '%' action: #percentage value: nil dispatch: dispatch);
                add: (self calcButton: '÷' action: #selectOperator value: '÷' dispatch: dispatch);
                yourself);
            add: (DockPanel new
                equalChildren: true;
                spacing: 2;
                add: (self calcButton: '7' action: #selectNumber value: '7' dispatch: dispatch);
                add: (self calcButton: '8' action: #selectNumber value: '8' dispatch: dispatch);
                add: (self calcButton: '9' action: #selectNumber value: '9' dispatch: dispatch);
                add: (self calcButton: '×' action: #selectOperator value: '×' dispatch: dispatch);
                yourself);
            add: (DockPanel new
                equalChildren: true;
                spacing: 2;
                add: (self calcButton: '4' action: #selectNumber value: '4' dispatch: dispatch);
                add: (self calcButton: '5' action: #selectNumber value: '5' dispatch: dispatch);
                add: (self calcButton: '6' action: #selectNumber value: '6' dispatch: dispatch);
                add: (self calcButton: '-' action: #selectOperator value: '-' dispatch: dispatch);
                yourself);
            add: (DockPanel new
                equalChildren: true;
                spacing: 2;
                add: (self calcButton: '1' action: #selectNumber value: '1' dispatch: dispatch);
                add: (self calcButton: '2' action: #selectNumber value: '2' dispatch: dispatch);
                add: (self calcButton: '3' action: #selectNumber value: '3' dispatch: dispatch);
                add: (self calcButton: '+' action: #selectOperator value: '+' dispatch: dispatch);
                yourself);
            add: (DockPanel new
                equalChildren: true;
                spacing: 2;
                add: (self calcButton: '00' action: #selectNumber value: '00' dispatch: dispatch);
                add: (self calcButton: '0' action: #selectNumber value: '0' dispatch: dispatch);
                add: (self calcButton: '.' action: #selectNumber value: '.' dispatch: dispatch);
                add: (self calcButton: '=' action: #calculate value: nil dispatch: dispatch);
                yourself);
            yourself);
        yourself
]
