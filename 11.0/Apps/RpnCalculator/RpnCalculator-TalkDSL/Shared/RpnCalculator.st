"Migrated from MAUI MainPage.xaml + RpnCalculatorViewModel.
Landscape keypad (the wide Mac window). Stack commands from RpnCalculatorViewModel."
SmalltalkMVUApp subclass: #RpnCalculatorApp
    instanceVariableNames: ''
    classVariableNames: ''.

RpnCalculatorApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #entry -> '0'.
        #status -> 'Ready'.
        #stack -> #().
        #yStackValue -> ''.
        #xStackValue -> ''.
        #isDarkTheme -> false
    }
]

RpnCalculatorApp >> showStack: model [
    | stack n x y next |
    stack := model at: #stack.
    (stack == nil) ifTrue: [ stack := #() ].
    n := stack size.
    x := (n > 0) ifTrue: [ (stack at: n) asString ] ifFalse: [ '' ].
    y := (n > 1) ifTrue: [ (stack at: (n - 1)) asString ] ifFalse: [ '' ].
    next := model at: #xStackValue putImmutable: x.
    ^ next at: #yStackValue putImmutable: y
]

RpnCalculatorApp >> applyUnary: op arg: arg [
    (op = 'log10') ifTrue: [ ^ arg log10 ].
    (op = 'log') ifTrue: [ ^ arg ln ].
    (op = 'exp') ifTrue: [ ^ arg exp ].
    (op = 'sqrt') ifTrue: [ ^ arg sqrt ].
    (op = 'sin') ifTrue: [ ^ arg sin ].
    (op = 'cos') ifTrue: [ ^ arg cos ].
    (op = 'tan') ifTrue: [ ^ arg tan ].
    (op = 'invert') ifTrue: [ ^ 1 / arg ].
    (op = 'asin') ifTrue: [ ^ arg asin ].
    (op = 'acos') ifTrue: [ ^ arg acos ].
    (op = 'atan') ifTrue: [ ^ arg atan ].
    (op = 'negate') ifTrue: [ ^ arg negated ].
    (op = 'radians') ifTrue: [ ^ 3.141592653589793 * arg / 180 ].
    (op = 'degrees') ifTrue: [ ^ 180 * arg / 3.141592653589793 ].
    ^ arg
]

RpnCalculatorApp >> applyBinary: op y: y x: x [
    (op = 'divide') ifTrue: [ ^ y / x ].
    (op = 'multiply') ifTrue: [ ^ y * x ].
    (op = 'subtract') ifTrue: [ ^ y - x ].
    (op = 'add') ifTrue: [ ^ y + x ].
    (op = 'pow') ifTrue: [ ^ y raisedTo: x ].
    ^ 0
]

RpnCalculatorApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #clear -> [
            | next |
            next := model at: #stack putImmutable: #().
            next := next at: #entry putImmutable: '0'.
            self showStack: next
        ].
        #clearEntry -> [
            model at: #entry putImmutable: '0'
        ].
        #backspace -> [
            | entry next |
            entry := (model at: #entry) asString.
            next := (entry size > 1)
                ifTrue: [ entry copyFrom: 1 to: (entry size - 1) ]
                ifFalse: [ '0' ].
            model at: #entry putImmutable: next
        ].
        #digit -> [
            | entry arg combined next |
            entry := (model at: #entry) asString.
            arg := (msg at: #value) asString.
            ((arg = '.') and: [ entry includesSubstring: '.' ]) ifTrue: [ ^ model ].
            combined := entry , arg.
            next := ((combined beginsWith: '0') and: [ (combined beginsWith: '0.') not ])
                ifTrue: [ combined copyFrom: 2 to: (combined size) ]
                ifFalse: [ combined ].
            model at: #entry putImmutable: next
        ].
        #enter -> [
            | entry value stack next |
            entry := (model at: #entry) asString.
            value := entry asNumber.
            stack := model at: #stack.
            (stack == nil) ifTrue: [ stack := #() ].
            stack := stack addImmutable: value.
            next := model at: #stack putImmutable: stack.
            next := next at: #entry putImmutable: '0'.
            self showStack: next
        ].
        #unaryOperation -> [
            | stack n arg result next |
            stack := model at: #stack.
            (stack == nil) ifTrue: [ ^ model ].
            n := stack size.
            (n < 1) ifTrue: [ ^ model ].
            arg := stack at: n.
            stack := stack removeAtImmutable: n.
            result := self applyUnary: ((msg at: #value) asString) arg: arg.
            stack := stack addImmutable: result.
            next := model at: #stack putImmutable: stack.
            self showStack: next
        ].
        #binaryOperation -> [
            | stack n x y op next |
            stack := model at: #stack.
            (stack == nil) ifTrue: [ ^ model ].
            n := stack size.
            (n < 2) ifTrue: [ ^ model ].
            x := stack at: n.
            y := stack at: (n - 1).
            stack := stack removeAtImmutable: n.
            stack := stack removeAtImmutable: (n - 1).
            op := (msg at: #value) asString.
            stack := (op = 'swap')
                ifTrue: [ (stack addImmutable: x) addImmutable: y ]
                ifFalse: [ stack addImmutable: (self applyBinary: op y: y x: x) ].
            next := model at: #stack putImmutable: stack.
            self showStack: next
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

RpnCalculatorApp >> key: label row: row column: col span: span bg: bg fg: fg size: size weight: weight opacity: opacity dispatch: dispatch msg: msg [
    ^ Button new
        text: label;
        row: row;
        column: col;
        columnSpan: span;
        padding: 0;
        height: 40;
        cornerRadius: 10;
        borderColor: '#40000000';
        borderThickness: 1;
        backgroundColor: bg;
        foregroundColor: fg;
        fontSize: size;
        fontFamily: weight;
        characterSpacing: ((label = 'ENTER') ifTrue: [ 3 ] ifFalse: [ 0 ]);
        opacity: opacity;
        shadowColor: '#000000';
        shadowOffset: '0,2';
        shadowRadius: 2;
        shadowOpacity: 0.3;
        onTap: [ dispatch value: msg ];
        yourself
]

RpnCalculatorApp >> fn: label row: row column: col opacity: opacity dispatch: dispatch op: op [
    ^ self key: label row: row column: col span: 1
        bg: '{AppThemeBinding Light=#3C3F46, Dark=#34373E}'
        fg: '{AppThemeBinding Light=#F1EEE7, Dark=#E6E3DC}'
        size: 15
        weight: 'InterSemiBold'
        opacity: opacity
        dispatch: dispatch
        msg: #{ #type -> #unaryOperation. #value -> op }
]

RpnCalculatorApp >> bin: label row: row column: col span: span size: size opacity: opacity dispatch: dispatch op: op [
    ^ self key: label row: row column: col span: span
        bg: '{AppThemeBinding Light=#E8962E, Dark=#F2A33A}'
        fg: '#2A1A05'
        size: size
        weight: 'InterBold'
        opacity: opacity
        dispatch: dispatch
        msg: #{ #type -> #binaryOperation. #value -> op }
]

RpnCalculatorApp >> digit: label row: row column: col span: span opacity: opacity dispatch: dispatch value: value [
    ^ self key: label row: row column: col span: span
        bg: '{AppThemeBinding Light=#FBF9F4, Dark=#4A4D55}'
        fg: '{AppThemeBinding Light=#1E1F22, Dark=#FFFFFF}'
        size: 22
        weight: 'InterSemiBold'
        opacity: opacity
        dispatch: dispatch
        msg: #{ #type -> #digit. #value -> value }
]

RpnCalculatorApp >> clearKey: label row: row column: col span: span size: size opacity: opacity dispatch: dispatch msg: msg [
    ^ self key: label row: row column: col span: span
        bg: '{AppThemeBinding Light=#B8463A, Dark=#C9574A}'
        fg: '#FFFFFF'
        size: size
        weight: 'InterBold'
        opacity: opacity
        dispatch: dispatch
        msg: msg
]

RpnCalculatorApp >> display: model [
    | ink dim |
    ink := '{AppThemeBinding Light=#1D2716, Dark=#7DFFA3}'.
    dim := '{AppThemeBinding Light=#5C6A4C, Dark=#56B076}'.
    ^ Card new
        row: 0;
        column: 0;
        rowSpan: 2;
        columnSpan: 4;
        padding: '14,4,14,6';
        cornerRadius: 14;
        borderThickness: 6;
        backgroundColor: '{AppThemeBinding Light=#C5D0AE, Dark=#0D1A12}';
        borderColor: '{AppThemeBinding Light=#4A4A44, Dark=#050607}';
        add: (Grid new
            columns: 4;
            rows: 2;
            rowHeights: 'auto,auto';
            spacing: 0;
            add: (Label new text: 'Y'; row: 0; column: 0; fontFamily: 'ShareTechMono'; fontSize: 15; color: dim; yourself);
            add: (Label new text: (model at: #yStackValue) asString; row: 0; column: 1; alignment: #end; fontFamily: 'ShareTechMono'; fontSize: 22; color: ink; yourself);
            add: (Label new text: 'X'; row: 0; column: 2; fontFamily: 'ShareTechMono'; fontSize: 15; color: dim; yourself);
            add: (Label new text: (model at: #xStackValue) asString; row: 0; column: 3; alignment: #end; fontFamily: 'ShareTechMono'; fontSize: 22; color: ink; yourself);
            add: (Label new text: (model at: #entry) asString; row: 1; column: 0; columnSpan: 4; alignment: #end; fontFamily: 'ShareTechMono'; fontSize: 36; color: ink; yourself);
            yourself);
        yourself
]

RpnCalculatorApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack n entry unaryOn binaryOn dotOn backOn |
    stack := model at: #stack.
    n := (stack == nil) ifTrue: [ 0 ] ifFalse: [ stack size ].
    entry := (model at: #entry) asString.
    unaryOn := (n > 0) ifTrue: [ 1 ] ifFalse: [ 0.5 ].
    binaryOn := (n > 1) ifTrue: [ 1 ] ifFalse: [ 0.5 ].
    dotOn := (entry includesSubstring: '.') ifTrue: [ 0.5 ] ifFalse: [ 1 ].
    backOn := (entry = '0') ifTrue: [ 0.5 ] ifFalse: [ 1 ].
    ^ Grid new
        columns: 8;
        rows: 6;
        rowHeights: 'auto,*,*,*,*,*';
        spacing: 8;
        padding: '14,8,14,14';
        backgroundBrushStart: '{AppThemeBinding Light=#ECE7DD, Dark=#232428}';
        backgroundBrushEnd: '{AppThemeBinding Light=#D9D2C4, Dark=#141517}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (self display: model);
        add: (self key: 'yᵡ' row: 2 column: 0 span: 1 bg: '{AppThemeBinding Light=#3C3F46, Dark=#34373E}' fg: '{AppThemeBinding Light=#F1EEE7, Dark=#E6E3DC}' size: 15 weight: 'InterSemiBold' opacity: binaryOn dispatch: dispatch msg: #{ #type -> #binaryOperation. #value -> 'pow' });
        add: (self fn: 'log' row: 2 column: 1 opacity: unaryOn dispatch: dispatch op: 'log10');
        add: (self fn: 'ln' row: 2 column: 2 opacity: unaryOn dispatch: dispatch op: 'log');
        add: (self fn: 'eᵡ' row: 2 column: 3 opacity: unaryOn dispatch: dispatch op: 'exp');
        add: (self fn: '√' row: 3 column: 0 opacity: unaryOn dispatch: dispatch op: 'sqrt');
        add: (self fn: 'sin' row: 3 column: 1 opacity: unaryOn dispatch: dispatch op: 'sin');
        add: (self fn: 'cos' row: 3 column: 2 opacity: unaryOn dispatch: dispatch op: 'cos');
        add: (self fn: 'tan' row: 3 column: 3 opacity: unaryOn dispatch: dispatch op: 'tan');
        add: (self fn: '1/x' row: 4 column: 0 opacity: unaryOn dispatch: dispatch op: 'invert');
        add: (self fn: 'asin' row: 4 column: 1 opacity: unaryOn dispatch: dispatch op: 'asin');
        add: (self fn: 'acos' row: 4 column: 2 opacity: unaryOn dispatch: dispatch op: 'acos');
        add: (self fn: 'atan' row: 4 column: 3 opacity: unaryOn dispatch: dispatch op: 'atan');
        add: (self fn: '+/–' row: 5 column: 0 opacity: unaryOn dispatch: dispatch op: 'negate');
        add: (self key: 'x⇔y' row: 5 column: 1 span: 1 bg: '{AppThemeBinding Light=#3C3F46, Dark=#34373E}' fg: '{AppThemeBinding Light=#F1EEE7, Dark=#E6E3DC}' size: 15 weight: 'InterSemiBold' opacity: binaryOn dispatch: dispatch msg: #{ #type -> #binaryOperation. #value -> 'swap' });
        add: (self fn: 'rad' row: 5 column: 2 opacity: unaryOn dispatch: dispatch op: 'radians');
        add: (self fn: 'deg' row: 5 column: 3 opacity: unaryOn dispatch: dispatch op: 'degrees');
        add: (self clearKey: 'C' row: 0 column: 4 span: 1 size: 17 opacity: 1 dispatch: dispatch msg: #clear);
        add: (self clearKey: 'CE' row: 0 column: 5 span: 1 size: 17 opacity: 1 dispatch: dispatch msg: #clearEntry);
        add: (self clearKey: '←' row: 0 column: 6 span: 2 size: 24 opacity: backOn dispatch: dispatch msg: #backspace);
        add: (self digit: '7' row: 1 column: 4 span: 1 opacity: 1 dispatch: dispatch value: '7');
        add: (self digit: '8' row: 1 column: 5 span: 1 opacity: 1 dispatch: dispatch value: '8');
        add: (self digit: '9' row: 1 column: 6 span: 1 opacity: 1 dispatch: dispatch value: '9');
        add: (self bin: '/' row: 1 column: 7 span: 1 size: 24 opacity: binaryOn dispatch: dispatch op: 'divide');
        add: (self digit: '4' row: 2 column: 4 span: 1 opacity: 1 dispatch: dispatch value: '4');
        add: (self digit: '5' row: 2 column: 5 span: 1 opacity: 1 dispatch: dispatch value: '5');
        add: (self digit: '6' row: 2 column: 6 span: 1 opacity: 1 dispatch: dispatch value: '6');
        add: (self bin: '×' row: 2 column: 7 span: 1 size: 24 opacity: binaryOn dispatch: dispatch op: 'multiply');
        add: (self digit: '1' row: 3 column: 4 span: 1 opacity: 1 dispatch: dispatch value: '1');
        add: (self digit: '2' row: 3 column: 5 span: 1 opacity: 1 dispatch: dispatch value: '2');
        add: (self digit: '3' row: 3 column: 6 span: 1 opacity: 1 dispatch: dispatch value: '3');
        add: (self bin: '–' row: 3 column: 7 span: 1 size: 24 opacity: binaryOn dispatch: dispatch op: 'subtract');
        add: (self digit: '0' row: 4 column: 4 span: 2 opacity: 1 dispatch: dispatch value: '0');
        add: (self digit: '·' row: 4 column: 6 span: 1 opacity: dotOn dispatch: dispatch value: '.');
        add: (self bin: '+' row: 4 column: 7 span: 1 size: 24 opacity: binaryOn dispatch: dispatch op: 'add');
        add: (self key: 'ENTER' row: 5 column: 4 span: 4 bg: '{AppThemeBinding Light=#E8962E, Dark=#F2A33A}' fg: '#2A1A05' size: 18 weight: 'InterBold' opacity: 1 dispatch: dispatch msg: #enter);
        yourself
]
