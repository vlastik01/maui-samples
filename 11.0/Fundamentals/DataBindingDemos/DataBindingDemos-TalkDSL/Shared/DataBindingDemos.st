"Migrated from MAUI AlternativeCodeBindingPage.xaml + AlternativeCodeBindingPageViewModel"
SmalltalkMVUApp subclass: #AlternativeCodeBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AlternativeCodeBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #sliderValue -> 1.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

AlternativeCodeBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSliderValue -> [
            model at: #sliderValue putImmutable: (msg at: #value)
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

AlternativeCodeBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #alternativeCodeBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BASIC BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Code binding with a source'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'SetBinding passes the Slider as the source, so no BindingContext is needed. The Label''s Scale follows the Slider, from -2 to 2, starting at 1. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: '200,auto';
                    spacing: 8;
                    add: (Label new
                        text: 'TEXT';
                        scale: (model at: #sliderValue);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 40;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Slider new
                        value: (model at: #sliderValue);
                        row: 1;
                        column: 0;
                        onChange: [ :val | dispatch value: #{ #type -> #setSliderValue. #value -> val } ];
                        sliderKey: #sliderValue;
                        min: -2;
                        max: 2;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI AlternativeXamlBindingPage.xaml + AlternativeXamlBindingPageViewModel"
SmalltalkMVUApp subclass: #AlternativeXamlBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AlternativeXamlBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #sliderValue -> 1.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

AlternativeXamlBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSliderValue -> [
            model at: #sliderValue putImmutable: (msg at: #value)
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

AlternativeXamlBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #alternativeXamlBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BASIC BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'XAML binding with a source'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The binding sets Source to the Slider with x:Reference, so no BindingContext is needed. The Label''s Scale follows the Slider, from -2 to 2, starting at 1. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: '200,auto';
                    spacing: 8;
                    add: (Label new
                        text: 'TEXT';
                        scale: (model at: #sliderValue);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 40;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Slider new
                        value: (model at: #sliderValue);
                        row: 1;
                        column: 0;
                        onChange: [ :val | dispatch value: #{ #type -> #setSliderValue. #value -> val } ];
                        sliderKey: #sliderValue;
                        min: -2;
                        max: 2;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BasicCodeBindingPage.xaml + BasicCodeBindingPageViewModel"
SmalltalkMVUApp subclass: #BasicCodeBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BasicCodeBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #sliderValue -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BasicCodeBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSliderValue -> [
            model at: #sliderValue putImmutable: (msg at: #value)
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

BasicCodeBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #basicCodeBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BASIC BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Code binding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The code-behind sets the Label''s BindingContext to the Slider, then calls SetBinding to bind Rotation to the Slider''s Value. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: '260,auto';
                    spacing: 8;
                    add: (Label new
                        text: 'TEXT';
                        rotation: (model at: #sliderValue);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 80;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Slider new
                        value: (model at: #sliderValue);
                        row: 1;
                        column: 0;
                        onChange: [ :val | dispatch value: #{ #type -> #setSliderValue. #value -> val } ];
                        sliderKey: #sliderValue;
                        min: 0;
                        max: 360;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BasicXamlBindingPage.xaml + BasicXamlBindingPageViewModel"
SmalltalkMVUApp subclass: #BasicXamlBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BasicXamlBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #sliderValue -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BasicXamlBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSliderValue -> [
            model at: #sliderValue putImmutable: (msg at: #value)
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

BasicXamlBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #basicXamlBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BASIC BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'XAML binding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The Label''s BindingContext is the Slider, set with x:Reference, and its Rotation binds to the Slider''s Value. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: '260,auto';
                    spacing: 8;
                    add: (Label new
                        text: 'TEXT';
                        rotation: (model at: #sliderValue);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 80;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Slider new
                        value: (model at: #sliderValue);
                        row: 1;
                        column: 0;
                        onChange: [ :val | dispatch value: #{ #type -> #setSliderValue. #value -> val } ];
                        sliderKey: #sliderValue;
                        min: 0;
                        max: 360;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BetterColorSelectorPage.xaml + HslColorViewModel"
SmalltalkMVUApp subclass: #BetterColorSelectorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BetterColorSelectorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #color -> '#A0522D'.
        #name -> 'Sienna'.
        #hue -> 0.0536231883.
        #saturation -> 0.560975671.
        #luminosity -> 0.40196079.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BetterColorSelectorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setHue -> [
            | next color |
            color := ('' hexFromHsl: (msg at: #value) saturation: (model at: #saturation) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setLuminosity -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (model at: #saturation) luminosity: (msg at: #value)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setSaturation -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (msg at: #value) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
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

BetterColorSelectorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #betterColorSelector;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'STRING FORMATTING';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Better color selector'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each Label binds to the same view model property as its Slider and formats the value with StringFormat=''Hue = {0:F2}''. Drag a slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Card new
                        cornerRadius: 16;
                        height: 160;
                        backgroundColor: (model at: #color);
                        borderThickness: 0;
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Label new
                            text: (model at: #name) asString;
                            alignment: #center;
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #hue);
                            onChange: [ :val | dispatch value: #{ #type -> #setHue. #value -> val } ];
                            sliderKey: #hue;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Hue = ', (model at: #hue) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #saturation);
                            onChange: [ :val | dispatch value: #{ #type -> #setSaturation. #value -> val } ];
                            sliderKey: #saturation;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Saturation = ', (model at: #saturation) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #luminosity);
                            onChange: [ :val | dispatch value: #{ #type -> #setLuminosity. #value -> val } ];
                            sliderKey: #luminosity;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Luminosity = ', (model at: #luminosity) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BindingContextInheritancePage.xaml + BindingContextInheritancePageViewModel"
SmalltalkMVUApp subclass: #BindingContextInheritancePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BindingContextInheritancePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #sliderValue -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BindingContextInheritancePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSliderValue -> [
            model at: #sliderValue putImmutable: (msg at: #value)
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

BindingContextInheritancePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #bindingContextInheritance;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BASIC BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'BindingContext inheritance'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The layout''s BindingContext is the Slider. Its children inherit it, so the Label and the BoxView both bind Rotation to Value. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 0;
                    add: (Grid new
                        columns: 1;
                        rows: 2;
                        columnWidths: '*';
                        rowHeights: '200,100';
                        spacing: 8;
                        add: (Label new
                            text: 'TEXT';
                            rotation: (model at: #sliderValue);
                            alignment: #center;
                            verticalAlignment: #end;
                            fontSize: 80;
                            fontFamily: 'InterBold';
                            color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Card new
                            width: 180;
                            height: 40;
                            opacity: 0.5;
                            rotation: (model at: #sliderValue);
                            backgroundColor: '#3B82F6';
                            alignment: #center;
                            verticalAlignment: #start;
                            row: 1;
                            column: 0;
                            padding: 0;
                            borderThickness: 0;
                            yourself);
                        yourself);
                    add: (Slider new
                        value: (model at: #sliderValue);
                        onChange: [ :val | dispatch value: #{ #type -> #setSliderValue. #value -> val } ];
                        sliderKey: #sliderValue;
                        min: 0;
                        max: 360;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI CompiledColorListPage.xaml + CompiledColorListPageViewModel"
SmalltalkMVUApp subclass: #CompiledColorListPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CompiledColorListPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> '' mauiNamedColorCatalog.
        #color -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

CompiledColorListPageApp >> update: msg model: model [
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
        #collectionViewSelectionChanged -> [
            | next item |
            item := msg at: #value.
            next := model.
            next := next at: #color putImmutable: (((item at: #color) ifNil: [ (item at: #hex) ]) asString).
            next
        ].
        #_ -> [ model ]
    }
]

CompiledColorListPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
        pageKey: #compiledColorList;
        columns: 1;
        rows: 3;
        columnWidths: '*';
        rowHeights: 'auto,2*,*';
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'COMPILED BINDINGS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Compiled color list'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'x:DataType on the DataTemplate compiles the item bindings. The BoxView below binds to the SelectedItem as a NamedColor. Select a color.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (ScrollView new
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #items) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 2;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Card new
                backgroundColor: (model at: #color);
                borderThickness: 0;
                yourself);
            yourself);
        yourself
]

CompiledColorListPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

CompiledColorListPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
                    spacing: 8;
                    padding: '16,8';
                    add: (DockPanel new
                        spacing: 14;
                        add: (Card new
                            dock: #left;
                            cornerRadius: 8;
                            width: 32;
                            height: 32;
                            verticalAlignment: #center;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#6E6982}';
                            borderThickness: 1;
                            padding: 0;
                            add: (Card new
                                backgroundColor: (item at: #color);
                                borderThickness: 0;
                                yourself);
                            yourself);
                        add: (Label new
                            text: (item at: #friendlyName) asString;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);                        yourself);
                    onTap: [ dispatch value: #{ #type -> #collectionViewSelectionChanged. #value -> item } ]; yourself
]

"Migrated from MAUI CompiledColorSelectorPage.xaml + HslColorViewModel"
SmalltalkMVUApp subclass: #CompiledColorSelectorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CompiledColorSelectorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #color -> '#A0522D'.
        #name -> 'Sienna'.
        #hue -> 0.0536231883.
        #saturation -> 0.560975671.
        #luminosity -> 0.40196079.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

CompiledColorSelectorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setHue -> [
            | next color |
            color := ('' hexFromHsl: (msg at: #value) saturation: (model at: #saturation) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setLuminosity -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (model at: #saturation) luminosity: (msg at: #value)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setSaturation -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (msg at: #value) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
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

CompiledColorSelectorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #compiledColorSelector;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'COMPILED BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Compiled color selector'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'x:DataType on the page names the view model type, so every binding is compiled. A binding to a property that doesn''t exist is a build error. Drag a slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Card new
                        cornerRadius: 16;
                        height: 160;
                        backgroundColor: (model at: #color);
                        borderThickness: 0;
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Label new
                            text: (model at: #name) asString;
                            alignment: #center;
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #hue);
                            onChange: [ :val | dispatch value: #{ #type -> #setHue. #value -> val } ];
                            sliderKey: #hue;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Hue = ', (model at: #hue) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #saturation);
                            onChange: [ :val | dispatch value: #{ #type -> #setSaturation. #value -> val } ];
                            sliderKey: #saturation;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Saturation = ', (model at: #saturation) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #luminosity);
                            onChange: [ :val | dispatch value: #{ #type -> #setLuminosity. #value -> val } ];
                            sliderKey: #luminosity;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Luminosity = ', (model at: #luminosity) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI DecimalKeypadPage.xaml + DecimalKeypadViewModel"
SmalltalkMVUApp subclass: #DecimalKeypadPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DecimalKeypadPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #entry -> '0'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

DecimalKeypadPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #clear -> [
            model at: #entry putImmutable: '0'
        ].
        #backspace -> [
            | next |
            next := model.
            next := next at: #entry putImmutable: ((((next at: #entry)) asString) copyFrom: ((0) + 1) to: ((0) + (((((next at: #entry)) size) - 1)))).
            next := ((((next at: #entry) == '')) ifTrue: [ | branch | branch := next. branch := branch at: #entry putImmutable: '0'. branch ] ifFalse: [ next ]).
            next
        ].
        #digit -> [
            | next |
            next := model.
            next := next at: #entry putImmutable: (((next at: #entry) asString) , (((msg at: #value)) asString)).
            next := ((((((((next at: #entry)) asString) beginsWith: (('0') asString))) and: [ (((((next at: #entry)) asString) beginsWith: (('0.') asString))) not ])) ifTrue: [ | branch | branch := next. branch := branch at: #entry putImmutable: ((((branch at: #entry)) asString) copyFrom: ((1) + 1) to: ((((branch at: #entry)) asString) size)). branch ] ifFalse: [ next ]).
            next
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

DecimalKeypadPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #decimalKeypad;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'COMMANDING';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Decimal keypad'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The digit buttons share DigitCommand, and CommandParameter says which key was tapped. CanExecute disables backspace when there is nothing to remove, and the decimal point once it''s used.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 3;
                    rows: 6;
                    columnWidths: '*,*,*';
                    rowHeights: 'auto,auto,auto,auto,auto,auto';
                    spacing: 10;
                    add: (Label new
                        text: (model at: #entry) asString;
                        margin: '0,0,8,8';
                        alignment: #end;
                        verticalAlignment: #center;
                        row: 0;
                        column: 0;
                        columnSpan: 3;
                        fontSize: 40;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Button new
                        text: 'CLEAR';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 1;
                        column: 0;
                        columnSpan: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        minimumWidth: 48;
                        onTap: [ dispatch value: #clear ];
                        yourself);
                    add: (Button new
                        text: '';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 1;
                        column: 2;
                        fontSize: 28;
                        fontFamily: 'MaterialIcons';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((((model at: #entry)) size) > 1)) or: [ ((model at: #entry) ~= '0') ]);
                        minimumWidth: 48;
                        onTap: [ dispatch value: #backspace ];
                        yourself);
                    add: (Button new
                        text: '7';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 2;
                        column: 0;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('7' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '7' } ];
                        yourself);
                    add: (Button new
                        text: '8';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 2;
                        column: 1;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('8' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '8' } ];
                        yourself);
                    add: (Button new
                        text: '9';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 2;
                        column: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('9' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '9' } ];
                        yourself);
                    add: (Button new
                        text: '4';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 3;
                        column: 0;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('4' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '4' } ];
                        yourself);
                    add: (Button new
                        text: '5';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 3;
                        column: 1;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('5' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '5' } ];
                        yourself);
                    add: (Button new
                        text: '6';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 3;
                        column: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('6' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '6' } ];
                        yourself);
                    add: (Button new
                        text: '1';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 4;
                        column: 0;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('1' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '1' } ];
                        yourself);
                    add: (Button new
                        text: '2';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 4;
                        column: 1;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('2' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '2' } ];
                        yourself);
                    add: (Button new
                        text: '3';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 4;
                        column: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('3' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '3' } ];
                        yourself);
                    add: (Button new
                        text: '0';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 5;
                        column: 0;
                        columnSpan: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('0' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '0' } ];
                        yourself);
                    add: (Button new
                        text: '·';
                        padding: 0;
                        cornerRadius: 14;
                        height: 64;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        row: 5;
                        column: 2;
                        fontSize: 28;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((((('.' == '.')) and: [ ((((model at: #entry)) asString) includesSubstring: (('.') asString)) ]))) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #digit. #value -> '.' } ];
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EnableButtonsPage.xaml + EnableButtonsPageViewModel"
SmalltalkMVUApp subclass: #EnableButtonsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EnableButtonsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #textLength -> true.
        #entry1 -> ''.
        #entry2 -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EnableButtonsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setEntry1 -> [
            model at: #entry1 putImmutable: (msg at: #value)
        ].
        #setEntry2 -> [
            model at: #entry2 putImmutable: (msg at: #value)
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

EnableButtonsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #enableButtons;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'VALUE CONVERTERS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Enable buttons'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each Button binds IsEnabled to the Text.Length of its Entry. IntToBoolConverter turns 0 into false and any other length into true. Type in an entry.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (TextField new
                        text: (model at: #entry1) asString;
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setEntry1. #value -> val } ];
                        focusKey: #entry1;
                        placeholder: 'enter search term';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Search';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        enabled: ((((model at: #entry1) asString) size) asIntToBool);
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        minimumWidth: 48;
                        yourself);
                    add: (TextField new
                        text: (model at: #entry2) asString;
                        margin: '0,12,0,0';
                        minHeight: 44;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        onChange: [ :val | dispatch value: #{ #type -> #setEntry2. #value -> val } ];
                        focusKey: #entry2;
                        placeholder: 'enter destination';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                        yourself);
                    add: (Button new
                        text: 'Submit';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        enabled: ((((model at: #entry2) asString) size) asIntToBool);
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        minimumWidth: 48;
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #groups -> #( #{ #name -> 'Basic bindings'. #count -> 5. #accent -> '#3B82F6'. #demos -> #( #{ #title -> 'Code binding'. #description -> 'SetBinding with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicCodeBinding. #pageName -> 'BasicCodeBindingPage' } #{ #title -> 'XAML binding'. #description -> '{Binding} with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicXamlBinding. #pageName -> 'BasicXamlBindingPage' } #{ #title -> 'Code binding with a source'. #description -> 'SetBinding with a source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeCodeBinding. #pageName -> 'AlternativeCodeBindingPage' } #{ #title -> 'XAML binding with a source'. #description -> 'Binding with a Source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeXamlBinding. #pageName -> 'AlternativeXamlBindingPage' } #{ #title -> 'BindingContext inheritance'. #description -> 'Children inherit the BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #bindingContextInheritance. #pageName -> 'BindingContextInheritancePage' } ) } #{ #name -> 'Binding mode'. #count -> 2. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Reverse binding'. #description -> 'Bind the source to the target'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #reverseBinding. #pageName -> 'ReverseBindingPage' } #{ #title -> 'Simple color selector'. #description -> 'TwoWay bindings to a view model'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #simpleColorSelector. #pageName -> 'SimpleColorSelectorPage' } ) } #{ #name -> 'String formatting'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'StringFormat with .NET format strings'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #stringFormatting. #pageName -> 'StringFormattingPage' } #{ #title -> 'Better color selector'. #description -> 'Format slider values with StringFormat'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #betterColorSelector. #pageName -> 'BetterColorSelectorPage' } ) } #{ #name -> 'Binding path'. #count -> 1. #accent -> '#0284C7'. #demos -> #( #{ #title -> 'Path variations'. #description -> 'Sub-properties, indexers, and collections'. #glyph -> ''. #accent -> '#0284C7'. #category -> 'Binding path'. #page -> #pathVariations. #pageName -> 'PathVariationsPage' } ) } #{ #name -> 'Value converters'. #count -> 3. #accent -> '#EA580C'. #demos -> #( #{ #title -> 'Enable buttons'. #description -> 'Convert an int to a bool'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #enableButtons. #pageName -> 'EnableButtonsPage' } #{ #title -> 'Switch indicators'. #description -> 'Convert a bool to text, a color, or a style'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #switchIndicators. #pageName -> 'SwitchIndicatorsPage' } #{ #title -> 'RGB color selector'. #description -> 'Use a ConverterParameter'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #rgbColorSelector. #pageName -> 'RgbColorSelectorPage' } ) } #{ #name -> 'Relative bindings'. #count -> 3. #accent -> '#16A34A'. #demos -> #( #{ #title -> 'Self'. #description -> 'Bind to a property of the same element'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceSelf. #pageName -> 'RelativeSourceSelfPage' } #{ #title -> 'FindAncestor'. #description -> 'Bind to the view model of a parent'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceFindAncestor. #pageName -> 'RelativeSourceFindAncestorPage' } #{ #title -> 'TemplatedParent'. #description -> 'Bind to the control a template is applied to'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceTemplatedParent. #pageName -> 'RelativeSourceTemplatedParentPage' } ) } #{ #name -> 'Binding fallbacks'. #count -> 1. #accent -> '#F43F5E'. #demos -> #( #{ #title -> 'FallbackValue and TargetNullValue'. #description -> 'Replace missing and null values'. #glyph -> ''. #accent -> '#F43F5E'. #category -> 'Binding fallbacks'. #page -> #monkeys. #pageName -> 'MonkeysPage' } ) } #{ #name -> 'Multi-bindings'. #count -> 7. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'Combine values with StringFormat'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormat. #pageName -> 'MultiBindingStringFormatPage' } #{ #title -> 'String formatting in code'. #description -> 'Create a MultiBinding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormatCode. #pageName -> 'MultiBindingStringFormatCodePage' } #{ #title -> 'Multi-value converter'. #description -> 'Combine values with an IMultiValueConverter'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverter. #pageName -> 'MultiBindingConverterPage' } #{ #title -> 'Multi-value converter in code'. #description -> 'Create the converter binding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverterCode. #pageName -> 'MultiBindingConverterCodePage' } #{ #title -> 'Nested multi-bindings'. #description -> 'A MultiBinding inside a MultiBinding'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #nestedMultiBinding. #pageName -> 'NestedMultiBindingPage' } #{ #title -> 'Fallback values'. #description -> 'FallbackValue and TargetNullValue'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingFallbackValue. #pageName -> 'MultiBindingFallbackValuePage' } #{ #title -> 'RelativeSource multi-binding'. #description -> 'Bind to a templated parent'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #relativeSourceMultiBinding. #pageName -> 'RelativeSourceMultiBindingPage' } ) } #{ #name -> 'Commanding'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'Person entry'. #description -> 'Commands that enable and disable buttons'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #personEntry. #pageName -> 'PersonEntryPage' } #{ #title -> 'Decimal keypad'. #description -> 'Commands with a CommandParameter'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #decimalKeypad. #pageName -> 'DecimalKeypadPage' } ) } #{ #name -> 'Compiled bindings'. #count -> 3. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Compiled color selector'. #description -> 'x:DataType on the page'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorSelector. #pageName -> 'CompiledColorSelectorPage' } #{ #title -> 'Compiled color list'. #description -> 'x:DataType in a DataTemplate'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorList. #pageName -> 'CompiledColorListPage' } #{ #title -> 'Compiled and classic bindings'. #description -> 'Mix compiled and classic bindings'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #mixedBindings. #pageName -> 'MixedBindingsPage' } ) } ).
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'Basic bindings' } #{ #name -> 'Binding mode' } #{ #name -> 'String formatting' } #{ #name -> 'Binding path' } #{ #name -> 'Value converters' } #{ #name -> 'Relative bindings' } #{ #name -> 'Binding fallbacks' } #{ #name -> 'Multi-bindings' } #{ #name -> 'Commanding' } #{ #name -> 'Compiled bindings' } ).
        #demoCount -> 29.
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'Basic bindings'. #count -> 5. #accent -> '#3B82F6'. #demos -> #( #{ #title -> 'Code binding'. #description -> 'SetBinding with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicCodeBinding. #pageName -> 'BasicCodeBindingPage' } #{ #title -> 'XAML binding'. #description -> '{Binding} with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicXamlBinding. #pageName -> 'BasicXamlBindingPage' } #{ #title -> 'Code binding with a source'. #description -> 'SetBinding with a source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeCodeBinding. #pageName -> 'AlternativeCodeBindingPage' } #{ #title -> 'XAML binding with a source'. #description -> 'Binding with a Source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeXamlBinding. #pageName -> 'AlternativeXamlBindingPage' } #{ #title -> 'BindingContext inheritance'. #description -> 'Children inherit the BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #bindingContextInheritance. #pageName -> 'BindingContextInheritancePage' } ) } #{ #name -> 'Binding mode'. #count -> 2. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Reverse binding'. #description -> 'Bind the source to the target'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #reverseBinding. #pageName -> 'ReverseBindingPage' } #{ #title -> 'Simple color selector'. #description -> 'TwoWay bindings to a view model'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #simpleColorSelector. #pageName -> 'SimpleColorSelectorPage' } ) } #{ #name -> 'String formatting'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'StringFormat with .NET format strings'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #stringFormatting. #pageName -> 'StringFormattingPage' } #{ #title -> 'Better color selector'. #description -> 'Format slider values with StringFormat'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #betterColorSelector. #pageName -> 'BetterColorSelectorPage' } ) } #{ #name -> 'Binding path'. #count -> 1. #accent -> '#0284C7'. #demos -> #( #{ #title -> 'Path variations'. #description -> 'Sub-properties, indexers, and collections'. #glyph -> ''. #accent -> '#0284C7'. #category -> 'Binding path'. #page -> #pathVariations. #pageName -> 'PathVariationsPage' } ) } #{ #name -> 'Value converters'. #count -> 3. #accent -> '#EA580C'. #demos -> #( #{ #title -> 'Enable buttons'. #description -> 'Convert an int to a bool'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #enableButtons. #pageName -> 'EnableButtonsPage' } #{ #title -> 'Switch indicators'. #description -> 'Convert a bool to text, a color, or a style'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #switchIndicators. #pageName -> 'SwitchIndicatorsPage' } #{ #title -> 'RGB color selector'. #description -> 'Use a ConverterParameter'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #rgbColorSelector. #pageName -> 'RgbColorSelectorPage' } ) } #{ #name -> 'Relative bindings'. #count -> 3. #accent -> '#16A34A'. #demos -> #( #{ #title -> 'Self'. #description -> 'Bind to a property of the same element'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceSelf. #pageName -> 'RelativeSourceSelfPage' } #{ #title -> 'FindAncestor'. #description -> 'Bind to the view model of a parent'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceFindAncestor. #pageName -> 'RelativeSourceFindAncestorPage' } #{ #title -> 'TemplatedParent'. #description -> 'Bind to the control a template is applied to'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceTemplatedParent. #pageName -> 'RelativeSourceTemplatedParentPage' } ) } #{ #name -> 'Binding fallbacks'. #count -> 1. #accent -> '#F43F5E'. #demos -> #( #{ #title -> 'FallbackValue and TargetNullValue'. #description -> 'Replace missing and null values'. #glyph -> ''. #accent -> '#F43F5E'. #category -> 'Binding fallbacks'. #page -> #monkeys. #pageName -> 'MonkeysPage' } ) } #{ #name -> 'Multi-bindings'. #count -> 7. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'Combine values with StringFormat'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormat. #pageName -> 'MultiBindingStringFormatPage' } #{ #title -> 'String formatting in code'. #description -> 'Create a MultiBinding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormatCode. #pageName -> 'MultiBindingStringFormatCodePage' } #{ #title -> 'Multi-value converter'. #description -> 'Combine values with an IMultiValueConverter'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverter. #pageName -> 'MultiBindingConverterPage' } #{ #title -> 'Multi-value converter in code'. #description -> 'Create the converter binding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverterCode. #pageName -> 'MultiBindingConverterCodePage' } #{ #title -> 'Nested multi-bindings'. #description -> 'A MultiBinding inside a MultiBinding'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #nestedMultiBinding. #pageName -> 'NestedMultiBindingPage' } #{ #title -> 'Fallback values'. #description -> 'FallbackValue and TargetNullValue'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingFallbackValue. #pageName -> 'MultiBindingFallbackValuePage' } #{ #title -> 'RelativeSource multi-binding'. #description -> 'Bind to a templated parent'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #relativeSourceMultiBinding. #pageName -> 'RelativeSourceMultiBindingPage' } ) } #{ #name -> 'Commanding'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'Person entry'. #description -> 'Commands that enable and disable buttons'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #personEntry. #pageName -> 'PersonEntryPage' } #{ #title -> 'Decimal keypad'. #description -> 'Commands with a CommandParameter'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #decimalKeypad. #pageName -> 'DecimalKeypadPage' } ) } #{ #name -> 'Compiled bindings'. #count -> 3. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Compiled color selector'. #description -> 'x:DataType on the page'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorSelector. #pageName -> 'CompiledColorSelectorPage' } #{ #title -> 'Compiled color list'. #description -> 'x:DataType in a DataTemplate'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorList. #pageName -> 'CompiledColorListPage' } #{ #title -> 'Compiled and classic bindings'. #description -> 'Mix compiled and classic bindings'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #mixedBindings. #pageName -> 'MixedBindingsPage' } ) } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

MainPageApp >> update: msg model: model [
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
        #searchDemos -> [
            | next |
            next := model at: #searchText putImmutable: (((msg at: #value) asString) trim).
            self applyDemoFilter: next
        ].
        #selectDemoFilter -> [
            | next |
            next := model at: #selectedFilter putImmutable: ((msg at: #value) asString).
            self applyDemoFilter: next
        ].
        #filterSelectionChanged -> [
            | next item |
            item := msg at: #value.
            next := model.
            next
        ].
        #_ -> [ model ]
    }
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #main;
        equalChildren: true;
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 8;
            padding: '20,12,20,0';
            rowWeight: 0;
            add: (Card new
                padding: 0;
                cornerRadius: 28;
                backgroundBrushStart: '#4521C2';
                backgroundBrushMid: '#6E3FF3';
                backgroundBrushEnd: '#2563EB';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 0;
                add: (VerticalStack new
                    spacing: 8;
                    add: (Overlay new
                    add: (Ellipse new width: 240; height: 240; fill: '#1AFFFFFF'; alignment: #end; verticalAlignment: #start; margin: '0,-110,-80,0'; yourself);
                    add: (Ellipse new width: 160; height: 160; fill: '#12FFFFFF'; alignment: #start; verticalAlignment: #end; margin: '-60,0,0,-90'; yourself);
                    add: (Grid new
                            columns: 2;
                            rows: 3;
                            columnWidths: '*,auto';
                            rowHeights: 'auto,auto,auto';
                            spacing: 4;
                            padding: '22,16,18,18';
                            add: (Card new
                                padding: '10,4';
                                cornerRadius: 10;
                                backgroundColor: '#26FFFFFF';
                                alignment: #start;
                                verticalAlignment: #center;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                add: (Label new
                                    text: '.NET MAUI';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 0.6;
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (Image new
                                source: 'dotnet_bot.png';
                                height: 64;
                                row: 0;
                                column: 1;
                                aspectFit;
                                yourself);
                            add: (Label new
                                text: 'Data binding';
                                row: 1;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 28;
                                fontFamily: 'InterBold';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: ((model at: #demoCount) asString, ' demos of bindings, converters, commands, and more.');
                                row: 2;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '#E6FFFFFF';
                                yourself);
                            yourself);
                    yourself);
                    yourself);
                yourself);
            yourself);
        add: (VerticalStack new
            padding: '20,14,20,0';
            spacing: 10;
            row: 1;
            column: 0;
            rowWeight: 0;
            add: (TextField new
                text: (model at: #searchText) asString;
                backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                searchBar;
                onChange: [ :val | dispatch value: #{ #type -> #searchDemos. #value -> val } ];
                focusKey: #searchText;
                placeholder: 'Search demos';
                fontSize: 16;
                fontFamily: 'InterRegular';
                foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                yourself);
            add: (ScrollView new
                orientation: #horizontal;
                horizontalScrollBarVisibility: #never;
                margin: '-20,0';
                height: 44;
                add: (HorizontalStack new
                    spacing: 8;
                    add: (Card new
                        width: 20;
                        backgroundColor: #transparent;
                        borderThickness: 0;
                        yourself);
                    add: (self demoFilterChips: model dispatch: dispatch);
                    add: (Card new
                        width: 20;
                        backgroundColor: #transparent;
                        borderThickness: 0;
                        yourself);
                    yourself);
                yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            rowWeight: 1;
            add: (self demoGallery: model dispatch: dispatch);
            add: (Card new
                height: 24;
                backgroundColor: #transparent;
                borderThickness: 0;
                yourself);
            yourself);
        yourself
]

MainPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (HorizontalStack new spacing: 8; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

MainPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
                    padding: '18,0';
                    cornerRadius: 22;
                    height: 44;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (Label new
                        text: (item at: #name) asString;
                        verticalAlignment: #center;
                        fontSize: 14;
                        fontFamily: 'InterMedium';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    onTap: [ dispatch value: #{ #type -> #filterSelectionChanged. #value -> item } ]; yourself
]

MainPageApp >> applyDemoFilter: model [
    <protocol: 'mvu-lifecycle'>
    | q selected groups |
    q := (((model at: #searchText) asString) asLowercase).
    selected := (model at: #selectedFilter) asString.
    groups := (model at: #demoCatalog) inject: #( ) into: [ :acc :group |
        | demos |
        ((selected == 'All') or: [ selected == ((group at: #name) asString) ])
            ifTrue: [
                demos := (group at: #demos) select: [ :d |
                    (q size == 0) or: [
                        ((((d at: #title) asString) asLowercase) includesSubstring: q) or: [
                            ((((d at: #description) asString) asLowercase) includesSubstring: q) or: [
                                (((d at: #pageName) asString) asLowercase) includesSubstring: q
                            ]
                        ]
                    ]
                ].
                ((demos size) > 0)
                    ifTrue: [ acc addImmutable: (#{ #name -> (group at: #name). #count -> (demos size). #accent -> (group at: #accent). #demos -> demos }) ]
                    ifFalse: [ acc ]
            ]
            ifFalse: [ acc ]
    ].
    ^ model at: #groups putImmutable: groups
]

MainPageApp >> demoFilterChips: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (model at: #filterOptions) inject: (HorizontalStack new spacing: 8; yourself) into: [ :row :item |
        | selected |
        selected := (((item at: #name) asString) == ((model at: #selectedFilter) asString)).
        row add: (Card new
            padding: '18,0';
            cornerRadius: 22;
            height: 44;
            backgroundColor: (selected ifTrue: [ '{AppThemeBinding Light=#512BD4, Dark=#A893FF}' ] ifFalse: [ '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}' ]);
            borderColor: (selected ifTrue: [ '{AppThemeBinding Light=#512BD4, Dark=#A893FF}' ] ifFalse: [ '{AppThemeBinding Light=#E3E0EC, Dark=#353146}' ]);
            borderThickness: 1;
            onTap: [ dispatch value: #{ #type -> #selectDemoFilter. #value -> ((item at: #name) asString) } ];
            add: (Label new
                text: (item at: #name) asString;
                verticalAlignment: #center;
                fontSize: 14;
                fontFamily: 'InterMedium';
                color: (selected ifTrue: [ '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}' ] ifFalse: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ]);
                yourself);
            yourself)
    ]
]

MainPageApp >> demoGallery: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | groups |
    groups := model at: #groups.
    ((groups size) == 0) ifTrue: [
        ^ VerticalStack new
            padding: '24,48';
            spacing: 8;
            add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 40; alignment: #center; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
            add: (Label new text: 'No demos found'; fontSize: 17; fontFamily: 'InterSemiBold'; alignment: #center; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Try a different name or category.'; fontSize: 13; fontFamily: 'InterRegular'; alignment: #center; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself
    ].
    ^ groups inject: (VerticalStack new spacing: 0; yourself) into: [ :col :group |
        col add: (Grid new
            columns: 3;
            columnWidths: 'auto,*,auto';
            padding: '24,20,24,8';
            spacing: 10;
            add: (Ellipse new width: 8; height: 8; fill: ((group at: #accent) asString); verticalAlignment: #center; yourself);
            add: (Label new text: (((group at: #name) asString) asUppercase); column: 1; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; verticalAlignment: #center; yourself);
            add: (Label new text: ((group at: #count) asString); column: 2; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; verticalAlignment: #center; yourself);
            yourself).
        col := (group at: #demos) inject: col into: [ :stack :demo |
            stack add: (VerticalStack new
                spacing: 0;
                padding: '20,5';
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    onTap: [ dispatch value: #{ #type -> #pushPage. #value -> (demo at: #page) } ];
                    add: (Grid new
                        columns: 3;
                        columnWidths: 'auto,*,auto';
                        spacing: 14;
                        add: (Card new
                            width: 44;
                            height: 44;
                            cornerRadius: 12;
                            padding: 0;
                            borderThickness: 0;
                            verticalAlignment: #center;
                            backgroundColor: ((demo at: #accent) asString);
                            add: (Label new text: ((demo at: #glyph) asString); fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 2;
                            column: 1;
                            verticalAlignment: #center;
                            add: (Label new text: ((demo at: #title) asString); fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            add: (Label new text: ((demo at: #description) asString); fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                        yourself);
                    yourself);
                yourself)
        ].
        col
    ]
]

MainPageApp >> itemRows2: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow2: item dispatch: dispatch)
    ]
]

MainPageApp >> itemRow2: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
                spacing: 8;
                padding: '20,5';
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: (item at: #glyph) asString;
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 22;
                                    fontFamily: 'MaterialIcons';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (Label new
                                dock: #right;
                                text: '';
                                alignment: #center;
                                verticalAlignment: #center;
                                row: 0;
                                column: 2;
                                fontSize: 22;
                                fontFamily: 'MaterialIcons';
                                color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                verticalAlignment: #center;
                                row: 0;
                                column: 1;
                                add: (Label new text: (item at: #title) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: (item at: #description) asString; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);                            yourself);
                        yourself);
                    yourself);
                yourself
]

"Migrated from MAUI MixedBindingsPage.xaml + HslColorViewModel"
SmalltalkMVUApp subclass: #MixedBindingsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MixedBindingsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #color -> '#A0522D'.
        #name -> 'Sienna'.
        #hue -> 0.0536231883.
        #saturation -> 0.560975671.
        #luminosity -> 0.40196079.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

MixedBindingsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setHue -> [
            | next color |
            color := ('' hexFromHsl: (msg at: #value) saturation: (model at: #saturation) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setLuminosity -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (model at: #saturation) luminosity: (msg at: #value)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setSaturation -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (msg at: #value) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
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

MixedBindingsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #mixedBindings;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'COMPILED BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Compiled and classic bindings'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'x:DataType on the page compiles these bindings. Set x:DataType="{x:Null}" on a layout to make the bindings inside it classic bindings again. Drag a slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Card new
                        cornerRadius: 16;
                        height: 160;
                        backgroundColor: (model at: #color);
                        borderThickness: 0;
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Label new
                            text: (model at: #name) asString;
                            alignment: #center;
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #hue);
                            onChange: [ :val | dispatch value: #{ #type -> #setHue. #value -> val } ];
                            sliderKey: #hue;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Hue = ', (model at: #hue) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #saturation);
                            onChange: [ :val | dispatch value: #{ #type -> #setSaturation. #value -> val } ];
                            sliderKey: #saturation;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Saturation = ', (model at: #saturation) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #luminosity);
                            onChange: [ :val | dispatch value: #{ #type -> #setLuminosity. #value -> val } ];
                            sliderKey: #luminosity;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Luminosity = ', (model at: #luminosity) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MonkeyDetailsPage.xaml + MonkeyDetailsPageViewModel"
SmalltalkMVUApp subclass: #MonkeyDetailsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MonkeyDetailsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #imageUrl -> ''.
        #name -> ''.
        #location -> ''.
        #population -> ''.
        #details -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

MonkeyDetailsPageApp >> update: msg model: model [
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

MonkeyDetailsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #monkeyDetails;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BINDING FALLBACKS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Monkey details'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Monkey has no Population property, so that binding fails and shows its FallbackValue. Null values show their TargetNullValue.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Image new
                        source: ((((model at: #imageUrl) == nil) or: [ (((model at: #imageUrl) asString) size) = 0 ]) ifTrue: [ 'red_question_mark.png' ] ifFalse: [ (model at: #imageUrl) asString ]);
                        margin: '0,0,0,12';
                        width: 128;
                        height: 128;
                        alignment: #center;
                        yourself);
                    add: (Label new
                        text: (model at: #name) asString;
                        alignment: #center;
                        fontSize: 22;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ((((model at: #location) == nil) or: [ (((model at: #location) asString) size) = 0 ]) ifTrue: [ 'Location unknown' ] ifFalse: [ (model at: #location) asString ]);
                        alignment: #center;
                        fontSize: 16;
                        italic;
                        fontFamily: 'InterItalic';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: ((((model at: #population) == nil) or: [ (((model at: #population) asString) size) = 0 ]) ifTrue: [ 'Population size unknown' ] ifFalse: [ (model at: #population) asString ]);
                        alignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new text: (model at: #details) asString; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ((((model at: #isMischievous) == nil) or: [ (((model at: #isMischievous) asString) size) = 0 ]) ifTrue: [ 'Unknown' ] ifFalse: [ (model at: #isMischievous) asString ]); fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MonkeysPage.xaml + MonkeysViewModel"
SmalltalkMVUApp subclass: #MonkeysPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MonkeysPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #monkeys -> #( #{ #details -> 'Baboons are African and Arabian Old World monkeys belonging to the genus Papio, part of the subfamily Cercopithecinae.'. #imageUrl -> 'monkey_face.png'. #isMischievous -> false. #location -> 'Africa & Asia'. #name -> 'Baboon' } #{ #details -> 'This monkey is laid back and relaxed, and likes to watch the world go by. It doesn''t make a lot of noise, often smiles mysteriously, and sleeps sitting up.'. #isMischievous -> false. #name -> 'Seated Monkey' } #{ #details -> 'The capuchin monkeys are New World monkeys of the subfamily Cebinae. Prior to 2011, the subfamily contained only a single genus, Cebus.'. #imageUrl -> 'monkey.png'. #location -> 'Central & South America'. #name -> 'Capuchin Monkey' } #{ #details -> 'The blue monkey or diademed monkey is a species of Old World monkey native to Central and East Africa, ranging from the upper Congo River basin east to the East African Rift and south to northern Angola and Zambia'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Central and East Africa'. #name -> 'Blue Monkey' } #{ #details -> 'The squirrel monkeys are the New World monkeys of the genus Saimiri. They are the only genus in the subfamily Saimirinae. The name of the genus Saimiri is of Tupi origin, and was also used as an English name by early researchers.'. #imageUrl -> 'hear_no_evil_monkey.png'. #isMischievous -> true. #location -> 'Central & South America'. #name -> 'Squirrel Monkey' } #{ #details -> 'This monkey reacts appropriately to ridiculous assertions and actions. It''s cynical but not unfriendly, has seven varities of grimaces, and doesn''t laugh at your jokes.'. #isMischievous -> true. #name -> 'Face-Palm Monkey' } #{ #details -> 'The golden lion tamarin also known as the golden marmoset, is a small New World monkey of the family Callitrichidae.'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Brazil'. #name -> 'Golden Lion Tamarin' } #{ #details -> 'Howler monkeys are among the largest of the New World monkeys. Fifteen species are currently recognised. Previously classified in the family Cebidae, they are now placed in the family Atelidae.'. #imageUrl -> 'monkey_face.png'. #location -> 'South America'. #name -> 'Howler Monkey' } #{ #details -> 'The Japanese macaque, is a terrestrial Old World monkey species native to Japan. They are also sometimes known as the snow monkey because they live in areas where snow covers the ground for months each'. #imageUrl -> 'monkey.png'. #isMischievous -> true. #location -> 'Japan'. #name -> 'Japanese Macaque' } #{ #details -> 'The mandrill is a primate of the Old World monkey family, closely related to the baboons and even more closely to the drill. It is found in southern Cameroon, Gabon, Equatorial Guinea, and Congo.'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Southern Cameroon, Gabon, Equatorial Guinea, and Congo'. #name -> 'Mandrill' } #{ #details -> 'The proboscis monkey or long-nosed monkey, known as the bekantan in Malay, is a reddish-brown arboreal Old World monkey that is endemic to the south-east Asian island of Borneo.'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Borneo'. #name -> 'Proboscis Monkey' } #{ #details -> 'The red-shanked douc is a species of Old World monkey, among the most colourful of all primates. This monkey is sometimes called the \'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Vietnam, Laos'. #name -> 'Red-shanked Douc' } #{ #details -> 'The gray-shanked douc langur is a douc species native to the Vietnamese provinces of Quảng Nam, Quảng Ngãi, Bình Định, Kon Tum, and Gia Lai. The total population is estimated at 550 to 700 individuals. In 2016, Dr Benjamin Rawson, Country Director of Fauna & Flora International - Vietnam Programme, announced a discovery of an additional population of more than 500 individuals found in Central Vietnam, bringing the total population up to approximately 1000 individuals.'. #imageUrl -> 'monkey_face.png'. #location -> 'Vietnam'. #name -> 'Gray-shanked Douc' } #{ #details -> 'The golden snub-nosed monkey is an Old World monkey in the Colobinae subfamily. It is endemic to a small area in temperate, mountainous forests of central and Southwest China. They inhabit these mountainous forests of Southwestern China at elevations of 1,500-3,400 m above sea level. The Chinese name is Sichuan golden hair monkey. It is also widely referred to as the Sichuan snub-nosed monkey. Of the three species of snub-nosed monkeys in China, the golden snub-nosed monkey is the most widely distributed throughout China.'. #imageUrl -> 'monkey.png'. #location -> 'China'. #name -> 'Golden Snub-nosed Monkey' } #{ #details -> 'The black snub-nosed monkey, also known as the Yunnan snub-nosed monkey, is an endangered species of primate in the family Cercopithecidae. It is endemic to China, where it is known to the locals as the Yunnan golden hair monkey and the black golden hair monkey. It is threatened by habitat loss. It was named after Bishop Félix Biet.'. #imageUrl -> 'see_no_evil_monkey.png'. #location -> 'China'. #name -> 'Black Snub-nosed Monkey' } #{ #details -> 'The Tonkin snub-nosed monkey or Dollman''s snub-nosed monkey is a slender-bodied arboreal Old World monkey, endemic to northern Vietnam. It is a black and white monkey with a pink nose and lips and blue patches round the eyes. It is found at altitudes of 200 to 1,200 m (700 to 3,900 ft) on fragmentary patches of forest on craggy limestone areas. First described in 1912, the monkey was rediscovered in 1990 but is exceedingly rare. In 2008, fewer than 250 individuals were thought to exist, and the species was the subject of intense conservation effort. The main threats faced by these monkeys is habitat loss and hunting, and the International Union for Conservation of Nature has rated the species as \'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Vietnam'. #name -> 'Tonkin Snub-nosed Monkey' } #{ #details -> 'Thomas''s langur is a species of primate in the family Cercopithecidae. It is endemic to North Sumatra, Indonesia. Its natural habitat is subtropical or tropical dry forests. It is threatened by habitat loss. Its native names are reungkah in Acehnese and kedih in Alas.'. #imageUrl -> 'speak_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Indonesia'. #name -> 'Thomas''s Langur' } #{ #details -> 'The purple-faced langur, also known as the purple-faced leaf monkey, is a species of Old World monkey that is endemic to Sri Lanka. The animal is a long-tailed arboreal species, identified by a mostly brown appearance, dark face (with paler lower face) and a very shy nature. The species was once highly prevalent, found in suburban Colombo and the \'. #imageUrl -> 'monkey_face.png'. #location -> 'Sri Lanka'. #name -> 'Purple-faced Langur' } #{ #details -> 'The gelada, sometimes called the bleeding-heart monkey or the gelada baboon, is a species of Old World monkey found only in the Ethiopian Highlands, with large populations in the Semien Mountains. Theropithecus is derived from the Greek root words for \'. #imageUrl -> 'monkey.png'. #location -> 'Ethiopia'. #name -> 'Gelada' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

MonkeysPageApp >> update: msg model: model [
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
        #collectionViewSelectionChanged -> [
            | next item |
            item := msg at: #value.
            next := model.
            next := next at: #imageUrl putImmutable: (item at: #imageUrl).
            next := next at: #name putImmutable: (item at: #name).
            next := next at: #location putImmutable: (item at: #location).
            next := next at: #population putImmutable: (item at: #population).
            next := next at: #details putImmutable: (item at: #details).
            next := next at: #isMischievous putImmutable: (item at: #isMischievous).
            | stack |
            stack := next at: #stack.
            NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #monkeyDetails))
        ].
        #_ -> [ model ]
    }
]

MonkeysPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #monkeys;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'BINDING FALLBACKS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'FallbackValue and TargetNullValue'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'When ImageUrl or Location is null, TargetNullValue shows a placeholder instead. Select a monkey to see a FallbackValue.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (ScrollView new
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #monkeys) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

MonkeysPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

MonkeysPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
                    columns: 2;
                    rows: 2;
                    columnWidths: 'auto,*';
                    rowHeights: 'auto,auto';
                    spacing: 14;
                    padding: '16,10';
                    add: (Image new
                        source: ((((item at: #imageUrl) == nil) or: [ (((item at: #imageUrl) asString) size) = 0 ]) ifTrue: [ 'red_question_mark.png' ] ifFalse: [ (item at: #imageUrl) asString ]);
                        width: 48;
                        height: 48;
                        row: 0;
                        column: 0;
                        rowSpan: 2;
                        yourself);
                    add: (Label new
                        text: (item at: #name) asString;
                        verticalAlignment: #end;
                        row: 0;
                        column: 1;
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ((((item at: #location) == nil) or: [ (((item at: #location) asString) size) = 0 ]) ifTrue: [ 'Location unknown' ] ifFalse: [ (item at: #location) asString ]);
                        row: 1;
                        column: 1;
                        fontSize: 13;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    onTap: [ dispatch value: #{ #type -> #collectionViewSelectionChanged. #value -> item } ]; yourself
]

"Migrated from MAUI MultiBindingConverterPage.xaml + GroupViewModel"
SmalltalkMVUApp subclass: #MultiBindingConverterPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MultiBindingConverterPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #status -> 'Light theme'.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #employee1FullName -> ''.
        #isChecked -> false.
        #employee2FullName -> ''.
        #employee3FullName -> ''.
        #employee4FullName -> ''.
        #employee5FullName -> ''.
        #isDarkTheme -> false
    }
]

MultiBindingConverterPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsChecked -> [
            model at: #isChecked putImmutable: (msg at: #value)
        ].
        #trigger_DataTrigger -> [
    | sum |
    sum := (model at: #x0) + (model at: #x1) + (model at: #x2).
    model at: #status putImmutable: ('DataTrigger: sum is ' , sum asString)
].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #hideCardVisible1 -> [
            model at: #cardVisible1 putImmutable: false
        ].
        #hideCardVisible2 -> [
            model at: #cardVisible2 putImmutable: false
        ].
        #hideCardVisible3 -> [
            model at: #cardVisible3 putImmutable: false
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

MultiBindingConverterPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #multiBindingConverter;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTI-BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Multi-value converter'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'AllTrueMultiConverter, an IMultiValueConverter, checks the box only when an employee is over 16, has passed the test, and isn''t suspended. InverterConverter inverts IsSuspended first.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 2;
                    rows: 6;
                    columnWidths: '*,96';
                    rowHeights: 'auto,auto,auto,auto,auto,auto';
                    spacing: 4;
                    add: (Label new
                        text: 'EMPLOYEE';
                        verticalAlignment: #center;
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'CAN DRIVE?';
                        alignment: #center;
                        verticalAlignment: #center;
                        row: 0;
                        column: 1;
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee1FullName) asString;
                        verticalAlignment: #center;
                        row: 1;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 1;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee2FullName) asString;
                        verticalAlignment: #center;
                        row: 2;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 2;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee3FullName) asString;
                        verticalAlignment: #center;
                        row: 3;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 3;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee4FullName) asString;
                        verticalAlignment: #center;
                        row: 4;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 4;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee5FullName) asString;
                        verticalAlignment: #center;
                        row: 5;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 5;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MultiBindingFallbackValuePage.xaml + GroupViewModel"
SmalltalkMVUApp subclass: #MultiBindingFallbackValuePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MultiBindingFallbackValuePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #status -> 'Light theme'.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #isDarkTheme -> false
    }
]

MultiBindingFallbackValuePageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #trigger_DataTrigger -> [
    | sum |
    sum := (model at: #x0) + (model at: #x1) + (model at: #x2).
    model at: #status putImmutable: ('DataTrigger: sum is ' , sum asString)
].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #hideCardVisible1 -> [
            model at: #cardVisible1 putImmutable: false
        ].
        #hideCardVisible2 -> [
            model at: #cardVisible2 putImmutable: false
        ].
        #hideCardVisible3 -> [
            model at: #cardVisible3 putImmutable: false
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

MultiBindingFallbackValuePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #multiBindingFallbackValue;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTI-BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Fallback values'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The second and last bindings can''t be resolved, so StringConcatenationConverter returns UnsetValue and each MultiBinding shows its FallbackValue, "Name unavailable".'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new
                        text: 'EMPLOYEES';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (Label new text: ''; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI MultiBindingStringFormatPage.xaml + GroupViewModel"
SmalltalkMVUApp subclass: #MultiBindingStringFormatPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MultiBindingStringFormatPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #status -> 'Light theme'.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #isDarkTheme -> false
    }
]

MultiBindingStringFormatPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #trigger_DataTrigger -> [
    | sum |
    sum := (model at: #x0) + (model at: #x1) + (model at: #x2).
    model at: #status putImmutable: ('DataTrigger: sum is ' , sum asString)
].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #hideCardVisible1 -> [
            model at: #cardVisible1 putImmutable: false
        ].
        #hideCardVisible2 -> [
            model at: #cardVisible2 putImmutable: false
        ].
        #hideCardVisible3 -> [
            model at: #cardVisible3 putImmutable: false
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

MultiBindingStringFormatPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #multiBindingStringFormat;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTI-BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'String formatting'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each Label combines three bindings with a MultiBinding, and StringFormat="{}{0} {1} {2}" formats them as a full name.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Label new
                        text: 'EMPLOYEE';
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: '';
                        row: 1;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: '';
                        row: 2;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: '';
                        row: 3;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: '';
                        row: 4;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: '';
                        row: 5;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI NestedMultiBindingPage.xaml + GroupViewModel"
SmalltalkMVUApp subclass: #NestedMultiBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

NestedMultiBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #status -> 'Light theme'.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #employee1FullName -> ''.
        #isChecked -> false.
        #employee2FullName -> ''.
        #employee3FullName -> ''.
        #employee4FullName -> ''.
        #employee5FullName -> ''.
        #isDarkTheme -> false
    }
]

NestedMultiBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsChecked -> [
            model at: #isChecked putImmutable: (msg at: #value)
        ].
        #trigger_DataTrigger -> [
    | sum |
    sum := (model at: #x0) + (model at: #x1) + (model at: #x2).
    model at: #status putImmutable: ('DataTrigger: sum is ' , sum asString)
].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #hideCardVisible1 -> [
            model at: #cardVisible1 putImmutable: false
        ].
        #hideCardVisible2 -> [
            model at: #cardVisible2 putImmutable: false
        ].
        #hideCardVisible3 -> [
            model at: #cardVisible3 putImmutable: false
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

NestedMultiBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #nestedMultiBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTI-BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Nested multi-bindings'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The outer MultiBinding uses AnyTrueMultiConverter on two values: the inner MultiBinding from the previous demo, and IsMonarch. So a monarch can always drive.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (Grid new
                    columns: 2;
                    rows: 6;
                    columnWidths: '*,96';
                    rowHeights: 'auto,auto,auto,auto,auto,auto';
                    spacing: 4;
                    add: (Label new
                        text: 'EMPLOYEE';
                        verticalAlignment: #center;
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'CAN DRIVE?';
                        alignment: #center;
                        verticalAlignment: #center;
                        row: 0;
                        column: 1;
                        fontSize: 13;
                        fontFamily: 'InterSemiBold';
                        characterSpacing: 1;
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: (model at: #employee1FullName) asString;
                        verticalAlignment: #center;
                        row: 1;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 1;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        enabled: false;
                        yourself);
                    add: (Label new
                        text: (model at: #employee2FullName) asString;
                        verticalAlignment: #center;
                        row: 2;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 2;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        enabled: false;
                        yourself);
                    add: (Label new
                        text: (model at: #employee3FullName) asString;
                        verticalAlignment: #center;
                        row: 3;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 3;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        enabled: false;
                        yourself);
                    add: (Label new
                        text: (model at: #employee4FullName) asString;
                        verticalAlignment: #center;
                        row: 4;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 4;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        enabled: false;
                        yourself);
                    add: (Label new
                        text: (model at: #employee5FullName) asString;
                        verticalAlignment: #center;
                        row: 5;
                        column: 0;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (CheckBox new
                        isChecked: (model at: #isChecked);
                        minHeight: 44;
                        alignment: #center;
                        row: 5;
                        column: 1;
                        onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        enabled: false;
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PathVariationsPage.xaml + PathVariationsPageViewModel"
SmalltalkMVUApp subclass: #PathVariationsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PathVariationsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #selectedTime -> '12:00:00 AM'.
        #timeTotalSeconds -> ''.
        #childrenCount -> ''.
        #dateTimeFormatDayNames3 -> ''.
        #textLength -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PathVariationsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSelectedTime -> [
            model at: #selectedTime putImmutable: (msg at: #value)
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

PathVariationsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #pathVariations;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BINDING PATH';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Path variations'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'A Path can reach sub-properties, such as Time.TotalSeconds, collection members, such as Children.Count, and indexed items, such as DayNames[3]. Select a time.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new text: 'Select a time:'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (TimePicker new value: (model at: #selectedTime) asString; minHeight: 44; backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}'; onChange: [ :val | dispatch value: #{ #type -> #setSelectedTime. #value -> val } ]; yourself);
                    add: (Label new
                        text: ((model at: #timeTotalSeconds) asString, ' total seconds');
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ('There are ', (model at: #childrenCount) asString, ' children in this VerticalStackLayout');
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ('The middle day of the week is ', (model at: #dateTimeFormatDayNames3) asString);
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ('The middle day of the week in French is ', (model at: #dateTimeFormatDayNames3) asString);
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ('The second Label has ', (model at: #textLength) asString, ' characters');
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PersonEntryPage.xaml + PersonCollectionViewModel"
SmalltalkMVUApp subclass: #PersonEntryPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PersonEntryPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isEditing -> false.
        #personEdit -> ''.
        #persons -> #( ).
        #name -> ''.
        #age -> 0.
        #skills -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PersonEntryPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setAge -> [
            model at: #age putImmutable: (msg at: #value)
        ].
        #setName -> [
            model at: #name putImmutable: (msg at: #value)
        ].
        #setSkills -> [
            model at: #skills putImmutable: (msg at: #value)
        ].
        #new -> [
            | next |
            next := model.
            next := next at: #personEdit putImmutable: #{ #name -> ''. #age -> 0.0. #skills -> '' }.
            next := next at: #name putImmutable: ''.
            next := next at: #age putImmutable: 0.0.
            next := next at: #skills putImmutable: ''.
            next := next at: #isEditing putImmutable: true.
            next
        ].
        #submit -> [
            | next |
            next := model.
            next := next at: #persons putImmutable: ((next at: #persons) addImmutable: #{ #name -> (next at: #name). #age -> (next at: #age). #skills -> (next at: #skills) }).
            next := next at: #personEdit putImmutable: nil.
            next := next at: #isEditing putImmutable: false.
            next
        ].
        #cancel -> [
            | next |
            next := model.
            next := next at: #personEdit putImmutable: nil.
            next := next at: #isEditing putImmutable: false.
            next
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

PersonEntryPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #personEntry;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'COMMANDING';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Person entry'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The buttons bind to NewCommand, SubmitCommand, and CancelCommand. Each command''s CanExecute enables or disables its button. Tap New, enter a name and an age, then tap Submit.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Button new
                        text: 'New';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        alignment: #start;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                        disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                        enabled: ((model at: #isEditing)) not;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #new ];
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        enabled: (model at: #isEditing);
                        add: (VerticalStack new
                            spacing: 8;
                            add: (DockPanel new
                                spacing: 12;
                                add: (Label new
                                    dock: #left;
                                    text: 'Name';
                                    verticalAlignment: #center;
                                    fontSize: 13;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                    yourself);
                                add: (TextField new
                                    text: (model at: #name) asString;
                                    minHeight: 44;
                                    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                    row: 0;
                                    column: 1;
                                    onChange: [ :val | dispatch value: #{ #type -> #setName. #value -> val } ];
                                    focusKey: #name;
                                    fontSize: 16;
                                    fontFamily: 'InterRegular';
                                    foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                    yourself);                                yourself);
                            add: (DockPanel new
                                spacing: 12;
                                add: (Label new
                                    dock: #left;
                                    text: 'Age';
                                    verticalAlignment: #center;
                                    row: 1;
                                    column: 0;
                                    fontSize: 13;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                    yourself);
                                add: (HorizontalStack new
                                    spacing: 12;
                                    row: 1;
                                    column: 1;
                                    add: (Stepper new
                                        value: (model at: #age);
                                        verticalAlignment: #center;
                                        onChange: [ :val | dispatch value: #{ #type -> #setAge. #value -> val } ];
                                        min: 0;
                                        max: 100;
                                        increment: 1;
                                        yourself);
                                    add: (Label new
                                        text: ((model at: #age) asString, ' years old');
                                        verticalAlignment: #center;
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        yourself);
                                    yourself);                                yourself);
                            add: (DockPanel new
                                spacing: 12;
                                add: (Label new
                                    dock: #left;
                                    text: 'Skills';
                                    verticalAlignment: #center;
                                    row: 2;
                                    column: 0;
                                    fontSize: 13;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                    yourself);
                                add: (TextField new
                                    text: (model at: #skills) asString;
                                    minHeight: 44;
                                    backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                    row: 2;
                                    column: 1;
                                    onChange: [ :val | dispatch value: #{ #type -> #setSkills. #value -> val } ];
                                    focusKey: #skills;
                                    fontSize: 16;
                                    fontFamily: 'InterRegular';
                                    foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                    yourself);                                yourself);
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 12;
                            add: (Button new
                                text: 'Submit';
                                padding: '20,12';
                                cornerRadius: 14;
                                minHeight: 48;
                                backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                                alignment: #stretch;
                                disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                                enabled: ((((((((model at: #personEdit) ~= nil)) and: [ ((model at: #name) ~= nil) ])) and: [ ((((model at: #name)) size) > 1) ])) and: [ ((model at: #age) > 0) ]);
                                minimumWidth: 48;
                                onTap: [ dispatch value: #submit ];
                                yourself);
                            add: (Button new
                                text: 'Cancel';
                                padding: '20,12';
                                cornerRadius: 14;
                                minHeight: 48;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                row: 0;
                                column: 1;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                alignment: #stretch;
                                disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                                enabled: (model at: #isEditing);
                                minimumWidth: 48;
                                onTap: [ dispatch value: #cancel ];
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    add: (self bindableRows: (model at: #persons) dispatch: dispatch);
                    add: (Label new text: 'People you submit appear here.'; padding: '16'; fontSize: 13; visible: ((((model at: #persons) size) = 0)); yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

PersonEntryPageApp >> bindableRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 20; yourself) into: [ :col :item |
        col add: (self bindableRow: item dispatch: dispatch)
    ]
]

PersonEntryPageApp >> bindableRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Label new
                            text: (item at: #name) asString , (', age ' , (item at: #age) asString);
                            padding: '16,12';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself
]

"Migrated from MAUI RelativeSourceFindAncestorPage.xaml + PeopleViewModel"
SmalltalkMVUApp subclass: #RelativeSourceFindAncestorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeSourceFindAncestorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employees -> #( #{ #forename -> 'John'. #surname -> 'Doe' } #{ #forename -> 'Jane'. #surname -> 'Doe' } #{ #forename -> 'Xamarin'. #surname -> 'Monkey' } ).
        #fullname -> 'John Doe'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RelativeSourceFindAncestorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #deleteEmployee -> [
            model at: #employees putImmutable: ((model at: #employees) select: [ :row | (row = ((msg at: #value))) not ])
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

RelativeSourceFindAncestorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #relativeSourceFindAncestor;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'RELATIVE BINDINGS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'FindAncestor'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Each Delete button binds its Command to the DeleteEmployeeCommand of an ancestor''s PeopleViewModel, found with RelativeSource AncestorType. Tap Delete.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            verticalAlignment: #start;
            row: 1;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (ScrollView new
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #employees) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

RelativeSourceFindAncestorPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

RelativeSourceFindAncestorPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
                    spacing: 8;
                    padding: '16,8';
                    add: (DockPanel new
                        spacing: 12;
                        add: (Button new
                            dock: #right;
                            text: 'Delete';
                            padding: '20,12';
                            cornerRadius: 14;
                            minHeight: 48;
                            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                            row: 0;
                            column: 1;
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                            alignment: #stretch;
                            disabledBackgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            disabledForegroundColor: '{AppThemeBinding Light=#B3AEC2, Dark=#5A566B}';
                            minimumWidth: 48;
                            onTap: [ dispatch value: #{ #type -> #deleteEmployee. #value -> item } ];
                            yourself);
                        add: (Label new
                            text: (item at: #fullname) asString;
                            verticalAlignment: #center;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);                        yourself);
                    yourself
]

"Migrated from MAUI RelativeSourceMultiBindingPage.xaml + GroupViewModel"
SmalltalkMVUApp subclass: #RelativeSourceMultiBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeSourceMultiBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #status -> 'Light theme'.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #isDarkTheme -> false
    }
]

RelativeSourceMultiBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #trigger_DataTrigger -> [
    | sum |
    sum := (model at: #x0) + (model at: #x1) + (model at: #x2).
    model at: #status putImmutable: ('DataTrigger: sum is ' , sum asString)
].
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #hideCardVisible1 -> [
            model at: #cardVisible1 putImmutable: false
        ].
        #hideCardVisible2 -> [
            model at: #cardVisible2 putImmutable: false
        ].
        #hideCardVisible3 -> [
            model at: #cardVisible3 putImmutable: false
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

RelativeSourceMultiBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #relativeSourceMultiBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'MULTI-BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'RelativeSource multi-binding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each card''s IsVisible is a MultiBinding of IsExpanded and IsEnabled on its templated parent, combined with AllTrueMultiConverter. Tap a card to collapse it, and it vanishes.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 12;
                row: 1;
                column: 0;
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: 'auto,auto';
                    spacing: 8;
                    visible: ((model at: #cardVisible1) == true);
                    onTap: [ dispatch value: #hideCardVisible1 ];
                    add: (Overlay new
                        row: 0;
                        column: 0;
                        rowSpan: 2;
                        add: (Card new
                            cornerRadius: 18;
                            visible: ((model at: #cardVisible1) == true);
                            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                            row: 0;
                            column: 0;
                            rowSpan: 2;
                            borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            borderThickness: 1;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '16,16,16,0';
                            visible: ((model at: #cardVisible1) == true);
                            add: (DockPanel new
                                spacing: 14;
                                add: (Label new
                                    dock: #right;
                                    text: '';
                                    visible: ((model at: #cardVisible1) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    row: 0;
                                    column: 1;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);
                                add: (Label new
                                    text: 'John Doe';
                                    visible: ((model at: #cardVisible1) == true);
                                    verticalAlignment: #center;
                                    fontSize: 17;
                                    fontFamily: 'InterSemiBold';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);                                yourself);
                            yourself);
                    yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        padding: '16,12,16,16';
                        visible: ((model at: #cardVisible1) == true);
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 24;
                                width: 48;
                                height: 48;
                                visible: ((model at: #cardVisible1) == true);
                                backgroundColor: '#7C5CFF';
                                verticalAlignment: #start;
                                borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    width: 28;
                                    height: 28;
                                    visible: ((model at: #cardVisible1) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontFamily: 'MaterialIcons';
                                    color: #white;
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.';
                                visible: ((model at: #cardVisible1) == true);
                                row: 0;
                                column: 1;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);                            yourself);
                        yourself);
                    yourself);
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: 'auto,auto';
                    spacing: 8;
                    visible: ((model at: #cardVisible2) == true);
                    onTap: [ dispatch value: #hideCardVisible2 ];
                    add: (Overlay new
                        row: 0;
                        column: 0;
                        rowSpan: 2;
                        add: (Card new
                            cornerRadius: 18;
                            visible: ((model at: #cardVisible2) == true);
                            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                            row: 0;
                            column: 0;
                            rowSpan: 2;
                            borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            borderThickness: 1;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '16,16,16,0';
                            visible: ((model at: #cardVisible2) == true);
                            add: (DockPanel new
                                spacing: 14;
                                add: (Label new
                                    dock: #right;
                                    text: '';
                                    visible: ((model at: #cardVisible2) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    row: 0;
                                    column: 1;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);
                                add: (Label new
                                    text: 'Jane Doe';
                                    visible: ((model at: #cardVisible2) == true);
                                    verticalAlignment: #center;
                                    fontSize: 17;
                                    fontFamily: 'InterSemiBold';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);                                yourself);
                            yourself);
                    yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        padding: '16,12,16,16';
                        visible: ((model at: #cardVisible2) == true);
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 24;
                                width: 48;
                                height: 48;
                                visible: ((model at: #cardVisible2) == true);
                                backgroundColor: '#0D9488';
                                verticalAlignment: #start;
                                borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    width: 28;
                                    height: 28;
                                    visible: ((model at: #cardVisible2) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontFamily: 'MaterialIcons';
                                    color: #white;
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.';
                                visible: ((model at: #cardVisible2) == true);
                                row: 0;
                                column: 1;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);                            yourself);
                        yourself);
                    yourself);
                add: (Grid new
                    columns: 1;
                    rows: 2;
                    columnWidths: '*';
                    rowHeights: 'auto,auto';
                    spacing: 8;
                    visible: ((model at: #cardVisible3) == true);
                    onTap: [ dispatch value: #hideCardVisible3 ];
                    add: (Overlay new
                        row: 0;
                        column: 0;
                        rowSpan: 2;
                        add: (Card new
                            cornerRadius: 18;
                            visible: ((model at: #cardVisible3) == true);
                            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                            row: 0;
                            column: 0;
                            rowSpan: 2;
                            borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            borderThickness: 1;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '16,16,16,0';
                            visible: ((model at: #cardVisible3) == true);
                            add: (DockPanel new
                                spacing: 14;
                                add: (Label new
                                    dock: #right;
                                    text: '';
                                    visible: ((model at: #cardVisible3) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    row: 0;
                                    column: 1;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);
                                add: (Label new
                                    text: 'Monkey';
                                    visible: ((model at: #cardVisible3) == true);
                                    verticalAlignment: #center;
                                    fontSize: 17;
                                    fontFamily: 'InterSemiBold';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);                                yourself);
                            yourself);
                    yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        padding: '16,12,16,16';
                        visible: ((model at: #cardVisible3) == true);
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 24;
                                width: 48;
                                height: 48;
                                visible: ((model at: #cardVisible3) == true);
                                backgroundColor: '#EA580C';
                                verticalAlignment: #start;
                                borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    width: 28;
                                    height: 28;
                                    visible: ((model at: #cardVisible3) == true);
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontFamily: 'MaterialIcons';
                                    color: #white;
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.';
                                visible: ((model at: #cardVisible3) == true);
                                row: 0;
                                column: 1;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RelativeSourceSelfPage.xaml + RelativeSourceSelfPageViewModel"
SmalltalkMVUApp subclass: #RelativeSourceSelfPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeSourceSelfPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #fullname -> 'John Doe'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RelativeSourceSelfPageApp >> update: msg model: model [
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

RelativeSourceSelfPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #relativeSourceSelf;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'RELATIVE BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Self'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'RelativeSource Self binds to a property of the same element. The BoxView''s HeightRequest binds to its own WidthRequest, and the page''s BindingContext binds to its own Person property.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Card new
                        width: 200;
                        height: 200;
                        backgroundColor: '#F43F5E';
                        alignment: #center;
                        padding: 0;
                        borderThickness: 0;
                        yourself);
                    add: (Card new
                        height: 1;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        yourself);
                    add: (Label new
                        text: ('Name: ', (model at: #fullname) asString);
                        alignment: #center;
                        fontSize: 18;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RelativeSourceTemplatedParentPage.xaml + RelativeSourceTemplatedParentPageViewModel"
SmalltalkMVUApp subclass: #RelativeSourceTemplatedParentPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeSourceTemplatedParentPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RelativeSourceTemplatedParentPageApp >> update: msg model: model [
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

RelativeSourceTemplatedParentPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #relativeSourceTemplatedParent;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'RELATIVE BINDINGS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'TemplatedParent'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Each card is a CardView with a ControlTemplate. Inside the template, RelativeSource TemplatedParent binds to the CardView''s CardTitle, CardDescription, and icon properties.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 12;
                row: 1;
                column: 0;
                add: (Card new
                    padding: 16;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                    borderThickness: 1;
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: 'auto,*';
                        rowHeights: 'auto,auto,auto';
                        spacing: 12;
                        add: (Card new
                            cornerRadius: 24;
                            width: 48;
                            height: 48;
                            backgroundColor: '#7C5CFF';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                width: 28;
                                height: 28;
                                alignment: #center;
                                verticalAlignment: #center;
                                fontFamily: 'MaterialIcons';
                                color: #white;
                                yourself);
                            yourself);
                        add: (Label new
                            text: 'John Doe';
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 1;
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.';
                            row: 2;
                            column: 0;
                            columnSpan: 2;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 16;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                    borderThickness: 1;
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: 'auto,*';
                        rowHeights: 'auto,auto,auto';
                        spacing: 12;
                        add: (Card new
                            cornerRadius: 24;
                            width: 48;
                            height: 48;
                            backgroundColor: '#0D9488';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                width: 28;
                                height: 28;
                                alignment: #center;
                                verticalAlignment: #center;
                                fontFamily: 'MaterialIcons';
                                color: #white;
                                yourself);
                            yourself);
                        add: (Label new
                            text: 'Jane Doe';
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 1;
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.';
                            row: 2;
                            column: 0;
                            columnSpan: 2;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 16;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                    borderThickness: 1;
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: 'auto,*';
                        rowHeights: 'auto,auto,auto';
                        spacing: 12;
                        add: (Card new
                            cornerRadius: 24;
                            width: 48;
                            height: 48;
                            backgroundColor: '#EA580C';
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            padding: 0;
                            add: (Label new
                                text: '';
                                width: 28;
                                height: 28;
                                alignment: #center;
                                verticalAlignment: #center;
                                fontFamily: 'MaterialIcons';
                                color: #white;
                                yourself);
                            yourself);
                        add: (Label new
                            text: 'Xamarin Monkey';
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 17;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 1;
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.';
                            row: 2;
                            column: 0;
                            columnSpan: 2;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ReverseBindingPage.xaml + ReverseBindingPageViewModel"
SmalltalkMVUApp subclass: #ReverseBindingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ReverseBindingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #opacity -> 1.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ReverseBindingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setOpacity -> [
            model at: #opacity putImmutable: (msg at: #value)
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

ReverseBindingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #reverseBinding;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BINDING MODE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Reverse binding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The binding is set on the Slider, the target, with the Label''s Opacity as the source. Because Slider.Value binds TwoWay by default, the Slider starts at 1 and then sets the Opacity. Drag the slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Label new
                        text: 'TEXT';
                        opacity: (model at: #opacity);
                        alignment: #center;
                        verticalAlignment: #center;
                        fontSize: 80;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    add: (Slider new
                        value: (model at: #opacity);
                        onChange: [ :val | dispatch value: #{ #type -> #setOpacity. #value -> val } ];
                        sliderKey: #opacity;
                        min: 0;
                        max: 1;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RgbColorSelectorPage.xaml + RgbColorViewModel"
SmalltalkMVUApp subclass: #RgbColorSelectorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RgbColorSelectorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #color -> '#808080'.
        #name -> 'Gray'.
        #red -> 0.501960814.
        #green -> 0.501960814.
        #blue -> 0.501960814.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RgbColorSelectorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setBlue -> [
            | next color |
            color := ('' hexFromRgb: (model at: #red) green: (model at: #green) blue: (msg at: #value)).
            next := model at: #red putImmutable: (color rgbRed).
            next := next at: #green putImmutable: (color rgbGreen).
            next := next at: #blue putImmutable: (color rgbBlue).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setGreen -> [
            | next color |
            color := ('' hexFromRgb: (model at: #red) green: (msg at: #value) blue: (model at: #blue)).
            next := model at: #red putImmutable: (color rgbRed).
            next := next at: #green putImmutable: (color rgbGreen).
            next := next at: #blue putImmutable: (color rgbBlue).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setRed -> [
            | next color |
            color := ('' hexFromRgb: (msg at: #value) green: (model at: #green) blue: (model at: #blue)).
            next := model at: #red putImmutable: (color rgbRed).
            next := next at: #green putImmutable: (color rgbGreen).
            next := next at: #blue putImmutable: (color rgbBlue).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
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

RgbColorSelectorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #rgbColorSelector;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'VALUE CONVERTERS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'RGB color selector'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'FloatToIntConverter multiplies each 0 to 1 component by its ConverterParameter, 255, and StringFormat shows the result in hexadecimal. Drag a slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Card new
                        cornerRadius: 16;
                        height: 160;
                        backgroundColor: (model at: #color);
                        borderThickness: 0;
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Label new
                            text: (model at: #name) asString;
                            alignment: #center;
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #red);
                            onChange: [ :val | dispatch value: #{ #type -> #setRed. #value -> val } ];
                            sliderKey: #red;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Red = ', ((((model at: #red) asNumber) doubleToIntRatio: 255)) asHex2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #green);
                            onChange: [ :val | dispatch value: #{ #type -> #setGreen. #value -> val } ];
                            sliderKey: #green;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Green = ', ((((model at: #green) asNumber) doubleToIntRatio: 255)) asHex2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Slider new
                            value: (model at: #blue);
                            onChange: [ :val | dispatch value: #{ #type -> #setBlue. #value -> val } ];
                            sliderKey: #blue;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('Blue = ', ((((model at: #blue) asNumber) doubleToIntRatio: 255)) asHex2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SimpleColorSelectorPage.xaml + HslColorViewModel"
SmalltalkMVUApp subclass: #SimpleColorSelectorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SimpleColorSelectorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #color -> '#48D1CC'.
        #name -> 'MediumTurquoise'.
        #hue -> 0.493917257.
        #saturation -> 0.59825331.
        #luminosity -> 0.550980389.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SimpleColorSelectorPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setHue -> [
            | next color |
            color := ('' hexFromHsl: (msg at: #value) saturation: (model at: #saturation) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setLuminosity -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (model at: #saturation) luminosity: (msg at: #value)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
        ].
        #setSaturation -> [
            | next color |
            color := ('' hexFromHsl: (model at: #hue) saturation: (msg at: #value) luminosity: (model at: #luminosity)).
            next := model at: #hue putImmutable: (color hslHue).
            next := next at: #saturation putImmutable: (color hslSaturation).
            next := next at: #luminosity putImmutable: (color hslLuminosity).
            next := next at: #color putImmutable: color.
            next at: #name putImmutable: (color nearestColorName)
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

SimpleColorSelectorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #simpleColorSelector;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'BINDING MODE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Simple color selector'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The page''s BindingContext is an HslColorViewModel. The Slider bindings are TwoWay, so the sliders start at the view model''s values and then update it. Drag a slider.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Card new
                        cornerRadius: 16;
                        height: 160;
                        backgroundColor: (model at: #color);
                        borderThickness: 0;
                        yourself);
                    add: (Label new
                        text: (model at: #name) asString;
                        alignment: #center;
                        fontSize: 22;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new text: 'Hue'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Slider new
                        value: (model at: #hue);
                        onChange: [ :val | dispatch value: #{ #type -> #setHue. #value -> val } ];
                        sliderKey: #hue;
                        min: 0;
                        max: 1;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    add: (Label new text: 'Saturation'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Slider new
                        value: (model at: #saturation);
                        onChange: [ :val | dispatch value: #{ #type -> #setSaturation. #value -> val } ];
                        sliderKey: #saturation;
                        min: 0;
                        max: 1;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    add: (Label new text: 'Luminosity'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                    add: (Slider new
                        value: (model at: #luminosity);
                        onChange: [ :val | dispatch value: #{ #type -> #setLuminosity. #value -> val } ];
                        sliderKey: #luminosity;
                        min: 0;
                        max: 1;
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI StringFormattingPage.xaml + StringFormattingPageViewModel"
SmalltalkMVUApp subclass: #StringFormattingPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

StringFormattingPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #value -> 0.
        #selectedTime -> '12:00:00 AM'.
        #time -> ''.
        #text -> ''.
        #ticks -> ''.
        #nowDisplay -> '' nowDateTimeDisplay.
        #nowTicks -> '' nowDateTimeTicks.
        #nowMonth -> '' nowMonthName.
        #nowLongDate -> '' nowLongDate.
        #pi -> 3.141592653589793.
        #entry -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

StringFormattingPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setEntry -> [
            model at: #entry putImmutable: (msg at: #value)
        ].
        #setSelectedTime -> [
            model at: #selectedTime putImmutable: (msg at: #value)
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #setValue -> [
            model at: #value putImmutable: (msg at: #value)
        ].
        #_ -> [ model ]
    }
]

StringFormattingPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #stringFormatting;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'STRING FORMATTING';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'String formatting'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'StringFormat formats a bound value with a standard .NET format string, such as {0:F2}. Move the slider, pick a time, or type some text.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 12;
                row: 1;
                column: 0;
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Slider new
                            value: (model at: #value);
                            onChange: [ :val | dispatch value: #{ #type -> #setValue. #value -> val } ];
                            sliderKey: #value;
                            min: 0;
                            max: 1;
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            backgroundColor: '{AppThemeBinding Light=#948EA8, Dark=#6E6982}';
                            yourself);
                        add: (Label new
                            text: ('The slider value is ', ((model at: #value)) asFixed2);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (TimePicker new value: (model at: #selectedTime) asString; minHeight: 44; backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}'; onChange: [ :val | dispatch value: #{ #type -> #setSelectedTime. #value -> val } ]; yourself);
                        add: (Label new
                            text: ('The TimeSpan is ', ((model at: #selectedTime) asTimeSpanC) asString);
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 8;
                        add: (TextField new
                            text: (model at: #entry) asString;
                            minHeight: 44;
                            backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                            onChange: [ :val | dispatch value: #{ #type -> #setEntry. #value -> val } ];
                            focusKey: #entry;
                            placeholder: 'Type some text';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                            yourself);
                        add: (Label new
                            text: ('The Entry text is "', (model at: #entry) asString, '"');
                            alignment: #center;
                            fontSize: 18;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new
                            text: (model at: #nowDisplay) asString;
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: (((model at: #nowTicks)) asGrouped0, ' ticks since 1/1/1');
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: ('The {0:MMMM} specifier produces ', (model at: #nowMonth) asString);
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: ('The long date is ', (model at: #nowLongDate) asString);
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: 14;
                    cornerRadius: 18;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new
                            text: (model at: #pi) asString;
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: ('PI to 4 decimal points = ', ((model at: #pi)) asFixed4);
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: ('PI in scientific notation = ', ((model at: #pi)) asScientific7);
                            alignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SwitchIndicatorsPage.xaml + SwitchIndicatorsPageViewModel"
SmalltalkMVUApp subclass: #SwitchIndicatorsPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SwitchIndicatorsPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isToggled -> ''.
        #switch1 -> false.
        #switch2 -> false.
        #switch3 -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SwitchIndicatorsPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSwitch1 -> [
            model at: #switch1 putImmutable: (msg at: #value)
        ].
        #setSwitch2 -> [
            model at: #switch2 putImmutable: (msg at: #value)
        ].
        #setSwitch3 -> [
            model at: #switch3 putImmutable: (msg at: #value)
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

SwitchIndicatorsPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #switchIndicators;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'VALUE CONVERTERS';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Switch indicators'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'BoolToObjectConverter<T> returns its TrueObject or FalseObject, so one converter can produce text, a Color, or a whole Style. Toggle a switch.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (DockPanel new
                        spacing: 12;
                        add: (Label new
                            dock: #left;
                            text: 'Subscribe?';
                            verticalAlignment: #center;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Switch new
                            dock: #left;
                            isOn: (model at: #switch1);
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            onChange: [ :val | dispatch value: #{ #type -> #setSwitch1. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: (((model at: #switch1) == true) ifTrue: [ 'Of course!' ] ifFalse: [ 'No way!' ]);
                            verticalAlignment: #center;
                            row: 0;
                            column: 2;
                            fontSize: 18;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);                        yourself);
                    add: (DockPanel new
                        spacing: 12;
                        add: (Label new
                            dock: #left;
                            text: 'Allow popups?';
                            verticalAlignment: #center;
                            row: 1;
                            column: 0;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Switch new
                            dock: #left;
                            isOn: (model at: #switch2);
                            verticalAlignment: #center;
                            row: 1;
                            column: 1;
                            onChange: [ :val | dispatch value: #{ #type -> #setSwitch2. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: (((model at: #switch2) == true) ifTrue: [ 'Yes' ] ifFalse: [ 'No' ]);
                            verticalAlignment: #center;
                            row: 1;
                            column: 2;
                            fontSize: 18;
                            fontFamily: 'InterRegular';
                            color: (((model at: #switch2) == true) ifTrue: [ '#15803D' ] ifFalse: [ '#E11D48' ]);
                            yourself);                        yourself);
                    add: (DockPanel new
                        spacing: 12;
                        add: (Label new
                            dock: #left;
                            text: 'Learn more?';
                            verticalAlignment: #center;
                            row: 2;
                            column: 0;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Switch new
                            dock: #left;
                            isOn: (model at: #switch3);
                            verticalAlignment: #center;
                            row: 2;
                            column: 1;
                            onChange: [ :val | dispatch value: #{ #type -> #setSwitch3. #value -> val } ];
                            foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: (((model at: #switch3) == true) ifTrue: [ 'Indubitably!' ] ifFalse: [ 'Maybe later' ]);
                            verticalAlignment: #center;
                            row: 2;
                            column: 2;
                            fontSize: 18;
                            italic: ((model at: #switch3) == true);
                            fontFamily: (((model at: #switch3) == true) ifTrue: [ 'InterBoldItalic' ] ifFalse: [ 'InterRegular' ]);
                            color: (((model at: #switch3) == true) ifTrue: [ '{AppThemeBinding Light=#15803D, Dark=#16A34A}' ] ifFalse: [ '{AppThemeBinding Light=#E11D48, Dark=#F43F5E}' ]);
                            yourself);                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — DataBindingDemosApp."
SmalltalkMVUApp subclass: #DataBindingDemosApp
    instanceVariableNames: ''
    classVariableNames: ''.

DataBindingDemosApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #main).
        #navTransition -> #none.
        #age -> ''.
        #country -> ''.
        #initials -> ''.
        #name -> ''.
        #occupation -> ''.
        #isDarkTheme -> false.
        #sliderValue -> 1.
        #status -> 'Light theme'.
        #color -> '#48D1CC'.
        #hue -> 0.0536231883.
        #saturation -> 0.560975671.
        #luminosity -> 0.40196079.
        #items -> '' mauiNamedColorCatalog.
        #friendlyName -> ''.
        #entry -> '0'.
        #textLength -> true.
        #entry1 -> ''.
        #entry2 -> ''.
        #groups -> #( #{ #name -> 'Basic bindings'. #count -> 5. #accent -> '#3B82F6'. #demos -> #( #{ #title -> 'Code binding'. #description -> 'SetBinding with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicCodeBinding. #pageName -> 'BasicCodeBindingPage' } #{ #title -> 'XAML binding'. #description -> '{Binding} with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicXamlBinding. #pageName -> 'BasicXamlBindingPage' } #{ #title -> 'Code binding with a source'. #description -> 'SetBinding with a source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeCodeBinding. #pageName -> 'AlternativeCodeBindingPage' } #{ #title -> 'XAML binding with a source'. #description -> 'Binding with a Source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeXamlBinding. #pageName -> 'AlternativeXamlBindingPage' } #{ #title -> 'BindingContext inheritance'. #description -> 'Children inherit the BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #bindingContextInheritance. #pageName -> 'BindingContextInheritancePage' } ) } #{ #name -> 'Binding mode'. #count -> 2. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Reverse binding'. #description -> 'Bind the source to the target'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #reverseBinding. #pageName -> 'ReverseBindingPage' } #{ #title -> 'Simple color selector'. #description -> 'TwoWay bindings to a view model'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #simpleColorSelector. #pageName -> 'SimpleColorSelectorPage' } ) } #{ #name -> 'String formatting'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'StringFormat with .NET format strings'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #stringFormatting. #pageName -> 'StringFormattingPage' } #{ #title -> 'Better color selector'. #description -> 'Format slider values with StringFormat'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #betterColorSelector. #pageName -> 'BetterColorSelectorPage' } ) } #{ #name -> 'Binding path'. #count -> 1. #accent -> '#0284C7'. #demos -> #( #{ #title -> 'Path variations'. #description -> 'Sub-properties, indexers, and collections'. #glyph -> ''. #accent -> '#0284C7'. #category -> 'Binding path'. #page -> #pathVariations. #pageName -> 'PathVariationsPage' } ) } #{ #name -> 'Value converters'. #count -> 3. #accent -> '#EA580C'. #demos -> #( #{ #title -> 'Enable buttons'. #description -> 'Convert an int to a bool'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #enableButtons. #pageName -> 'EnableButtonsPage' } #{ #title -> 'Switch indicators'. #description -> 'Convert a bool to text, a color, or a style'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #switchIndicators. #pageName -> 'SwitchIndicatorsPage' } #{ #title -> 'RGB color selector'. #description -> 'Use a ConverterParameter'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #rgbColorSelector. #pageName -> 'RgbColorSelectorPage' } ) } #{ #name -> 'Relative bindings'. #count -> 3. #accent -> '#16A34A'. #demos -> #( #{ #title -> 'Self'. #description -> 'Bind to a property of the same element'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceSelf. #pageName -> 'RelativeSourceSelfPage' } #{ #title -> 'FindAncestor'. #description -> 'Bind to the view model of a parent'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceFindAncestor. #pageName -> 'RelativeSourceFindAncestorPage' } #{ #title -> 'TemplatedParent'. #description -> 'Bind to the control a template is applied to'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceTemplatedParent. #pageName -> 'RelativeSourceTemplatedParentPage' } ) } #{ #name -> 'Binding fallbacks'. #count -> 1. #accent -> '#F43F5E'. #demos -> #( #{ #title -> 'FallbackValue and TargetNullValue'. #description -> 'Replace missing and null values'. #glyph -> ''. #accent -> '#F43F5E'. #category -> 'Binding fallbacks'. #page -> #monkeys. #pageName -> 'MonkeysPage' } ) } #{ #name -> 'Multi-bindings'. #count -> 7. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'Combine values with StringFormat'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormat. #pageName -> 'MultiBindingStringFormatPage' } #{ #title -> 'String formatting in code'. #description -> 'Create a MultiBinding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormatCode. #pageName -> 'MultiBindingStringFormatCodePage' } #{ #title -> 'Multi-value converter'. #description -> 'Combine values with an IMultiValueConverter'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverter. #pageName -> 'MultiBindingConverterPage' } #{ #title -> 'Multi-value converter in code'. #description -> 'Create the converter binding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverterCode. #pageName -> 'MultiBindingConverterCodePage' } #{ #title -> 'Nested multi-bindings'. #description -> 'A MultiBinding inside a MultiBinding'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #nestedMultiBinding. #pageName -> 'NestedMultiBindingPage' } #{ #title -> 'Fallback values'. #description -> 'FallbackValue and TargetNullValue'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingFallbackValue. #pageName -> 'MultiBindingFallbackValuePage' } #{ #title -> 'RelativeSource multi-binding'. #description -> 'Bind to a templated parent'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #relativeSourceMultiBinding. #pageName -> 'RelativeSourceMultiBindingPage' } ) } #{ #name -> 'Commanding'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'Person entry'. #description -> 'Commands that enable and disable buttons'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #personEntry. #pageName -> 'PersonEntryPage' } #{ #title -> 'Decimal keypad'. #description -> 'Commands with a CommandParameter'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #decimalKeypad. #pageName -> 'DecimalKeypadPage' } ) } #{ #name -> 'Compiled bindings'. #count -> 3. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Compiled color selector'. #description -> 'x:DataType on the page'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorSelector. #pageName -> 'CompiledColorSelectorPage' } #{ #title -> 'Compiled color list'. #description -> 'x:DataType in a DataTemplate'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorList. #pageName -> 'CompiledColorListPage' } #{ #title -> 'Compiled and classic bindings'. #description -> 'Mix compiled and classic bindings'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #mixedBindings. #pageName -> 'MixedBindingsPage' } ) } ).
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'Basic bindings' } #{ #name -> 'Binding mode' } #{ #name -> 'String formatting' } #{ #name -> 'Binding path' } #{ #name -> 'Value converters' } #{ #name -> 'Relative bindings' } #{ #name -> 'Binding fallbacks' } #{ #name -> 'Multi-bindings' } #{ #name -> 'Commanding' } #{ #name -> 'Compiled bindings' } ).
        #demoCount -> 29.
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'Basic bindings'. #count -> 5. #accent -> '#3B82F6'. #demos -> #( #{ #title -> 'Code binding'. #description -> 'SetBinding with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicCodeBinding. #pageName -> 'BasicCodeBindingPage' } #{ #title -> 'XAML binding'. #description -> '{Binding} with a BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #basicXamlBinding. #pageName -> 'BasicXamlBindingPage' } #{ #title -> 'Code binding with a source'. #description -> 'SetBinding with a source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeCodeBinding. #pageName -> 'AlternativeCodeBindingPage' } #{ #title -> 'XAML binding with a source'. #description -> 'Binding with a Source object'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #alternativeXamlBinding. #pageName -> 'AlternativeXamlBindingPage' } #{ #title -> 'BindingContext inheritance'. #description -> 'Children inherit the BindingContext'. #glyph -> ''. #accent -> '#3B82F6'. #category -> 'Basic bindings'. #page -> #bindingContextInheritance. #pageName -> 'BindingContextInheritancePage' } ) } #{ #name -> 'Binding mode'. #count -> 2. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Reverse binding'. #description -> 'Bind the source to the target'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #reverseBinding. #pageName -> 'ReverseBindingPage' } #{ #title -> 'Simple color selector'. #description -> 'TwoWay bindings to a view model'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Binding mode'. #page -> #simpleColorSelector. #pageName -> 'SimpleColorSelectorPage' } ) } #{ #name -> 'String formatting'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'StringFormat with .NET format strings'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #stringFormatting. #pageName -> 'StringFormattingPage' } #{ #title -> 'Better color selector'. #description -> 'Format slider values with StringFormat'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'String formatting'. #page -> #betterColorSelector. #pageName -> 'BetterColorSelectorPage' } ) } #{ #name -> 'Binding path'. #count -> 1. #accent -> '#0284C7'. #demos -> #( #{ #title -> 'Path variations'. #description -> 'Sub-properties, indexers, and collections'. #glyph -> ''. #accent -> '#0284C7'. #category -> 'Binding path'. #page -> #pathVariations. #pageName -> 'PathVariationsPage' } ) } #{ #name -> 'Value converters'. #count -> 3. #accent -> '#EA580C'. #demos -> #( #{ #title -> 'Enable buttons'. #description -> 'Convert an int to a bool'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #enableButtons. #pageName -> 'EnableButtonsPage' } #{ #title -> 'Switch indicators'. #description -> 'Convert a bool to text, a color, or a style'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #switchIndicators. #pageName -> 'SwitchIndicatorsPage' } #{ #title -> 'RGB color selector'. #description -> 'Use a ConverterParameter'. #glyph -> ''. #accent -> '#EA580C'. #category -> 'Value converters'. #page -> #rgbColorSelector. #pageName -> 'RgbColorSelectorPage' } ) } #{ #name -> 'Relative bindings'. #count -> 3. #accent -> '#16A34A'. #demos -> #( #{ #title -> 'Self'. #description -> 'Bind to a property of the same element'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceSelf. #pageName -> 'RelativeSourceSelfPage' } #{ #title -> 'FindAncestor'. #description -> 'Bind to the view model of a parent'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceFindAncestor. #pageName -> 'RelativeSourceFindAncestorPage' } #{ #title -> 'TemplatedParent'. #description -> 'Bind to the control a template is applied to'. #glyph -> ''. #accent -> '#16A34A'. #category -> 'Relative bindings'. #page -> #relativeSourceTemplatedParent. #pageName -> 'RelativeSourceTemplatedParentPage' } ) } #{ #name -> 'Binding fallbacks'. #count -> 1. #accent -> '#F43F5E'. #demos -> #( #{ #title -> 'FallbackValue and TargetNullValue'. #description -> 'Replace missing and null values'. #glyph -> ''. #accent -> '#F43F5E'. #category -> 'Binding fallbacks'. #page -> #monkeys. #pageName -> 'MonkeysPage' } ) } #{ #name -> 'Multi-bindings'. #count -> 7. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'String formatting'. #description -> 'Combine values with StringFormat'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormat. #pageName -> 'MultiBindingStringFormatPage' } #{ #title -> 'String formatting in code'. #description -> 'Create a MultiBinding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingStringFormatCode. #pageName -> 'MultiBindingStringFormatCodePage' } #{ #title -> 'Multi-value converter'. #description -> 'Combine values with an IMultiValueConverter'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverter. #pageName -> 'MultiBindingConverterPage' } #{ #title -> 'Multi-value converter in code'. #description -> 'Create the converter binding in C#'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingConverterCode. #pageName -> 'MultiBindingConverterCodePage' } #{ #title -> 'Nested multi-bindings'. #description -> 'A MultiBinding inside a MultiBinding'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #nestedMultiBinding. #pageName -> 'NestedMultiBindingPage' } #{ #title -> 'Fallback values'. #description -> 'FallbackValue and TargetNullValue'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #multiBindingFallbackValue. #pageName -> 'MultiBindingFallbackValuePage' } #{ #title -> 'RelativeSource multi-binding'. #description -> 'Bind to a templated parent'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Multi-bindings'. #page -> #relativeSourceMultiBinding. #pageName -> 'RelativeSourceMultiBindingPage' } ) } #{ #name -> 'Commanding'. #count -> 2. #accent -> '#0D9488'. #demos -> #( #{ #title -> 'Person entry'. #description -> 'Commands that enable and disable buttons'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #personEntry. #pageName -> 'PersonEntryPage' } #{ #title -> 'Decimal keypad'. #description -> 'Commands with a CommandParameter'. #glyph -> ''. #accent -> '#0D9488'. #category -> 'Commanding'. #page -> #decimalKeypad. #pageName -> 'DecimalKeypadPage' } ) } #{ #name -> 'Compiled bindings'. #count -> 3. #accent -> '#7C5CFF'. #demos -> #( #{ #title -> 'Compiled color selector'. #description -> 'x:DataType on the page'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorSelector. #pageName -> 'CompiledColorSelectorPage' } #{ #title -> 'Compiled color list'. #description -> 'x:DataType in a DataTemplate'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #compiledColorList. #pageName -> 'CompiledColorListPage' } #{ #title -> 'Compiled and classic bindings'. #description -> 'Mix compiled and classic bindings'. #glyph -> ''. #accent -> '#7C5CFF'. #category -> 'Compiled bindings'. #page -> #mixedBindings. #pageName -> 'MixedBindingsPage' } ) } ).
        #glyph -> ''.
        #title -> ''.
        #description -> ''.
        #imageUrl -> ''.
        #location -> ''.
        #population -> ''.
        #details -> ''.
        #monkeys -> #( #{ #details -> 'Baboons are African and Arabian Old World monkeys belonging to the genus Papio, part of the subfamily Cercopithecinae.'. #imageUrl -> 'monkey_face.png'. #isMischievous -> false. #location -> 'Africa & Asia'. #name -> 'Baboon' } #{ #details -> 'This monkey is laid back and relaxed, and likes to watch the world go by. It doesn''t make a lot of noise, often smiles mysteriously, and sleeps sitting up.'. #isMischievous -> false. #name -> 'Seated Monkey' } #{ #details -> 'The capuchin monkeys are New World monkeys of the subfamily Cebinae. Prior to 2011, the subfamily contained only a single genus, Cebus.'. #imageUrl -> 'monkey.png'. #location -> 'Central & South America'. #name -> 'Capuchin Monkey' } #{ #details -> 'The blue monkey or diademed monkey is a species of Old World monkey native to Central and East Africa, ranging from the upper Congo River basin east to the East African Rift and south to northern Angola and Zambia'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Central and East Africa'. #name -> 'Blue Monkey' } #{ #details -> 'The squirrel monkeys are the New World monkeys of the genus Saimiri. They are the only genus in the subfamily Saimirinae. The name of the genus Saimiri is of Tupi origin, and was also used as an English name by early researchers.'. #imageUrl -> 'hear_no_evil_monkey.png'. #isMischievous -> true. #location -> 'Central & South America'. #name -> 'Squirrel Monkey' } #{ #details -> 'This monkey reacts appropriately to ridiculous assertions and actions. It''s cynical but not unfriendly, has seven varities of grimaces, and doesn''t laugh at your jokes.'. #isMischievous -> true. #name -> 'Face-Palm Monkey' } #{ #details -> 'The golden lion tamarin also known as the golden marmoset, is a small New World monkey of the family Callitrichidae.'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Brazil'. #name -> 'Golden Lion Tamarin' } #{ #details -> 'Howler monkeys are among the largest of the New World monkeys. Fifteen species are currently recognised. Previously classified in the family Cebidae, they are now placed in the family Atelidae.'. #imageUrl -> 'monkey_face.png'. #location -> 'South America'. #name -> 'Howler Monkey' } #{ #details -> 'The Japanese macaque, is a terrestrial Old World monkey species native to Japan. They are also sometimes known as the snow monkey because they live in areas where snow covers the ground for months each'. #imageUrl -> 'monkey.png'. #isMischievous -> true. #location -> 'Japan'. #name -> 'Japanese Macaque' } #{ #details -> 'The mandrill is a primate of the Old World monkey family, closely related to the baboons and even more closely to the drill. It is found in southern Cameroon, Gabon, Equatorial Guinea, and Congo.'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Southern Cameroon, Gabon, Equatorial Guinea, and Congo'. #name -> 'Mandrill' } #{ #details -> 'The proboscis monkey or long-nosed monkey, known as the bekantan in Malay, is a reddish-brown arboreal Old World monkey that is endemic to the south-east Asian island of Borneo.'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Borneo'. #name -> 'Proboscis Monkey' } #{ #details -> 'The red-shanked douc is a species of Old World monkey, among the most colourful of all primates. This monkey is sometimes called the \'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Vietnam, Laos'. #name -> 'Red-shanked Douc' } #{ #details -> 'The gray-shanked douc langur is a douc species native to the Vietnamese provinces of Quảng Nam, Quảng Ngãi, Bình Định, Kon Tum, and Gia Lai. The total population is estimated at 550 to 700 individuals. In 2016, Dr Benjamin Rawson, Country Director of Fauna & Flora International - Vietnam Programme, announced a discovery of an additional population of more than 500 individuals found in Central Vietnam, bringing the total population up to approximately 1000 individuals.'. #imageUrl -> 'monkey_face.png'. #location -> 'Vietnam'. #name -> 'Gray-shanked Douc' } #{ #details -> 'The golden snub-nosed monkey is an Old World monkey in the Colobinae subfamily. It is endemic to a small area in temperate, mountainous forests of central and Southwest China. They inhabit these mountainous forests of Southwestern China at elevations of 1,500-3,400 m above sea level. The Chinese name is Sichuan golden hair monkey. It is also widely referred to as the Sichuan snub-nosed monkey. Of the three species of snub-nosed monkeys in China, the golden snub-nosed monkey is the most widely distributed throughout China.'. #imageUrl -> 'monkey.png'. #location -> 'China'. #name -> 'Golden Snub-nosed Monkey' } #{ #details -> 'The black snub-nosed monkey, also known as the Yunnan snub-nosed monkey, is an endangered species of primate in the family Cercopithecidae. It is endemic to China, where it is known to the locals as the Yunnan golden hair monkey and the black golden hair monkey. It is threatened by habitat loss. It was named after Bishop Félix Biet.'. #imageUrl -> 'see_no_evil_monkey.png'. #location -> 'China'. #name -> 'Black Snub-nosed Monkey' } #{ #details -> 'The Tonkin snub-nosed monkey or Dollman''s snub-nosed monkey is a slender-bodied arboreal Old World monkey, endemic to northern Vietnam. It is a black and white monkey with a pink nose and lips and blue patches round the eyes. It is found at altitudes of 200 to 1,200 m (700 to 3,900 ft) on fragmentary patches of forest on craggy limestone areas. First described in 1912, the monkey was rediscovered in 1990 but is exceedingly rare. In 2008, fewer than 250 individuals were thought to exist, and the species was the subject of intense conservation effort. The main threats faced by these monkeys is habitat loss and hunting, and the International Union for Conservation of Nature has rated the species as \'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Vietnam'. #name -> 'Tonkin Snub-nosed Monkey' } #{ #details -> 'Thomas''s langur is a species of primate in the family Cercopithecidae. It is endemic to North Sumatra, Indonesia. Its natural habitat is subtropical or tropical dry forests. It is threatened by habitat loss. Its native names are reungkah in Acehnese and kedih in Alas.'. #imageUrl -> 'speak_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Indonesia'. #name -> 'Thomas''s Langur' } #{ #details -> 'The purple-faced langur, also known as the purple-faced leaf monkey, is a species of Old World monkey that is endemic to Sri Lanka. The animal is a long-tailed arboreal species, identified by a mostly brown appearance, dark face (with paler lower face) and a very shy nature. The species was once highly prevalent, found in suburban Colombo and the \'. #imageUrl -> 'monkey_face.png'. #location -> 'Sri Lanka'. #name -> 'Purple-faced Langur' } #{ #details -> 'The gelada, sometimes called the bleeding-heart monkey or the gelada baboon, is a species of Old World monkey found only in the Ethiopian Highlands, with large populations in the Semien Mountains. Theropithecus is derived from the Greek root words for \'. #imageUrl -> 'monkey.png'. #location -> 'Ethiopia'. #name -> 'Gelada' } ).
        #employee1 -> ''.
        #employee2 -> ''.
        #employee3 -> ''.
        #employee4 -> ''.
        #employee5 -> ''.
        #cardVisible1 -> true.
        #cardVisible2 -> true.
        #cardVisible3 -> true.
        #isExpanded -> true.
        #employee1FullName -> ''.
        #isChecked -> false.
        #employee2FullName -> ''.
        #employee3FullName -> ''.
        #employee4FullName -> ''.
        #employee5FullName -> ''.
        #selectedTime -> '12:00:00 AM'.
        #timeTotalSeconds -> ''.
        #childrenCount -> ''.
        #dateTimeFormatDayNames3 -> ''.
        #isEditing -> false.
        #personEdit -> ''.
        #persons -> #( ).
        #skills -> ''.
        #employees -> #( #{ #forename -> 'John'. #surname -> 'Doe' } #{ #forename -> 'Jane'. #surname -> 'Doe' } #{ #forename -> 'Xamarin'. #surname -> 'Monkey' } ).
        #fullname -> 'John Doe'.
        #opacity -> 1.
        #red -> 0.501960814.
        #green -> 0.501960814.
        #blue -> 0.501960814.
        #value -> 0.
        #time -> ''.
        #text -> ''.
        #ticks -> ''.
        #nowDisplay -> '' nowDateTimeDisplay.
        #nowTicks -> '' nowDateTimeTicks.
        #nowMonth -> '' nowMonthName.
        #nowLongDate -> '' nowLongDate.
        #pi -> 3.141592653589793.
        #isToggled -> ''.
        #switch1 -> false.
        #switch2 -> false.
        #switch3 -> false.
        #navReady -> true
    }
]

DataBindingDemosApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack page next |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ msgType match: #{
        #navigateButtonClicked -> [
            ((page asString) = 'main')
                ifTrue: [
                    next := model.
                    next := next at: #age putImmutable: '30'.
                    next := next at: #country putImmutable: 'USA'.
                    next := next at: #initials putImmutable: 'JD'.
                    next := next at: #name putImmutable: 'Jane Doe'.
                    next := next at: #occupation putImmutable: 'Developer'.
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #alternativeCodeBinding))
                ]
                ifFalse: [
                    (stack size > 1)
                        ifTrue: [
                            NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                        ]
                        ifFalse: [ model ]
                ]
        ].
        #pop -> [
            (stack size > 1)
                ifTrue: [
                    NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                ]
                ifFalse: [ model ]
        ].
        #pushPage -> [
            | dest next |
            dest := msg at: #value.
            next := model.
            next := (dest asString) match: #{
                #alternativeCodeBinding -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #sliderValue putImmutable: 1.
                    seeded
                ].
                #alternativeXamlBinding -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #sliderValue putImmutable: 1.
                    seeded
                ].
                #basicCodeBinding -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #sliderValue putImmutable: 0.
                    seeded
                ].
                #basicXamlBinding -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #sliderValue putImmutable: 0.
                    seeded
                ].
                #betterColorSelector -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #color putImmutable: '#A0522D'.
                    seeded := seeded at: #name putImmutable: 'Sienna'.
                    seeded := seeded at: #hue putImmutable: 0.0536231883.
                    seeded := seeded at: #saturation putImmutable: 0.560975671.
                    seeded := seeded at: #luminosity putImmutable: 0.40196079.
                    seeded
                ].
                #bindingContextInheritance -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #sliderValue putImmutable: 0.
                    seeded
                ].
                #compiledColorList -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: '' mauiNamedColorCatalog.
                    seeded
                ].
                #compiledColorSelector -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #color putImmutable: '#A0522D'.
                    seeded := seeded at: #name putImmutable: 'Sienna'.
                    seeded := seeded at: #hue putImmutable: 0.0536231883.
                    seeded := seeded at: #saturation putImmutable: 0.560975671.
                    seeded := seeded at: #luminosity putImmutable: 0.40196079.
                    seeded
                ].
                #decimalKeypad -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #entry putImmutable: '0'.
                    seeded
                ].
                #mixedBindings -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #color putImmutable: '#A0522D'.
                    seeded := seeded at: #name putImmutable: 'Sienna'.
                    seeded := seeded at: #hue putImmutable: 0.0536231883.
                    seeded := seeded at: #saturation putImmutable: 0.560975671.
                    seeded := seeded at: #luminosity putImmutable: 0.40196079.
                    seeded
                ].
                #monkeys -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #monkeys putImmutable: #( #{ #details -> 'Baboons are African and Arabian Old World monkeys belonging to the genus Papio, part of the subfamily Cercopithecinae.'. #imageUrl -> 'monkey_face.png'. #isMischievous -> false. #location -> 'Africa & Asia'. #name -> 'Baboon' } #{ #details -> 'This monkey is laid back and relaxed, and likes to watch the world go by. It doesn''t make a lot of noise, often smiles mysteriously, and sleeps sitting up.'. #isMischievous -> false. #name -> 'Seated Monkey' } #{ #details -> 'The capuchin monkeys are New World monkeys of the subfamily Cebinae. Prior to 2011, the subfamily contained only a single genus, Cebus.'. #imageUrl -> 'monkey.png'. #location -> 'Central & South America'. #name -> 'Capuchin Monkey' } #{ #details -> 'The blue monkey or diademed monkey is a species of Old World monkey native to Central and East Africa, ranging from the upper Congo River basin east to the East African Rift and south to northern Angola and Zambia'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Central and East Africa'. #name -> 'Blue Monkey' } #{ #details -> 'The squirrel monkeys are the New World monkeys of the genus Saimiri. They are the only genus in the subfamily Saimirinae. The name of the genus Saimiri is of Tupi origin, and was also used as an English name by early researchers.'. #imageUrl -> 'hear_no_evil_monkey.png'. #isMischievous -> true. #location -> 'Central & South America'. #name -> 'Squirrel Monkey' } #{ #details -> 'This monkey reacts appropriately to ridiculous assertions and actions. It''s cynical but not unfriendly, has seven varities of grimaces, and doesn''t laugh at your jokes.'. #isMischievous -> true. #name -> 'Face-Palm Monkey' } #{ #details -> 'The golden lion tamarin also known as the golden marmoset, is a small New World monkey of the family Callitrichidae.'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Brazil'. #name -> 'Golden Lion Tamarin' } #{ #details -> 'Howler monkeys are among the largest of the New World monkeys. Fifteen species are currently recognised. Previously classified in the family Cebidae, they are now placed in the family Atelidae.'. #imageUrl -> 'monkey_face.png'. #location -> 'South America'. #name -> 'Howler Monkey' } #{ #details -> 'The Japanese macaque, is a terrestrial Old World monkey species native to Japan. They are also sometimes known as the snow monkey because they live in areas where snow covers the ground for months each'. #imageUrl -> 'monkey.png'. #isMischievous -> true. #location -> 'Japan'. #name -> 'Japanese Macaque' } #{ #details -> 'The mandrill is a primate of the Old World monkey family, closely related to the baboons and even more closely to the drill. It is found in southern Cameroon, Gabon, Equatorial Guinea, and Congo.'. #imageUrl -> 'see_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Southern Cameroon, Gabon, Equatorial Guinea, and Congo'. #name -> 'Mandrill' } #{ #details -> 'The proboscis monkey or long-nosed monkey, known as the bekantan in Malay, is a reddish-brown arboreal Old World monkey that is endemic to the south-east Asian island of Borneo.'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Borneo'. #name -> 'Proboscis Monkey' } #{ #details -> 'The red-shanked douc is a species of Old World monkey, among the most colourful of all primates. This monkey is sometimes called the \'. #imageUrl -> 'speak_no_evil_monkey.png'. #location -> 'Vietnam, Laos'. #name -> 'Red-shanked Douc' } #{ #details -> 'The gray-shanked douc langur is a douc species native to the Vietnamese provinces of Quảng Nam, Quảng Ngãi, Bình Định, Kon Tum, and Gia Lai. The total population is estimated at 550 to 700 individuals. In 2016, Dr Benjamin Rawson, Country Director of Fauna & Flora International - Vietnam Programme, announced a discovery of an additional population of more than 500 individuals found in Central Vietnam, bringing the total population up to approximately 1000 individuals.'. #imageUrl -> 'monkey_face.png'. #location -> 'Vietnam'. #name -> 'Gray-shanked Douc' } #{ #details -> 'The golden snub-nosed monkey is an Old World monkey in the Colobinae subfamily. It is endemic to a small area in temperate, mountainous forests of central and Southwest China. They inhabit these mountainous forests of Southwestern China at elevations of 1,500-3,400 m above sea level. The Chinese name is Sichuan golden hair monkey. It is also widely referred to as the Sichuan snub-nosed monkey. Of the three species of snub-nosed monkeys in China, the golden snub-nosed monkey is the most widely distributed throughout China.'. #imageUrl -> 'monkey.png'. #location -> 'China'. #name -> 'Golden Snub-nosed Monkey' } #{ #details -> 'The black snub-nosed monkey, also known as the Yunnan snub-nosed monkey, is an endangered species of primate in the family Cercopithecidae. It is endemic to China, where it is known to the locals as the Yunnan golden hair monkey and the black golden hair monkey. It is threatened by habitat loss. It was named after Bishop Félix Biet.'. #imageUrl -> 'see_no_evil_monkey.png'. #location -> 'China'. #name -> 'Black Snub-nosed Monkey' } #{ #details -> 'The Tonkin snub-nosed monkey or Dollman''s snub-nosed monkey is a slender-bodied arboreal Old World monkey, endemic to northern Vietnam. It is a black and white monkey with a pink nose and lips and blue patches round the eyes. It is found at altitudes of 200 to 1,200 m (700 to 3,900 ft) on fragmentary patches of forest on craggy limestone areas. First described in 1912, the monkey was rediscovered in 1990 but is exceedingly rare. In 2008, fewer than 250 individuals were thought to exist, and the species was the subject of intense conservation effort. The main threats faced by these monkeys is habitat loss and hunting, and the International Union for Conservation of Nature has rated the species as \'. #imageUrl -> 'hear_no_evil_monkey.png'. #location -> 'Vietnam'. #name -> 'Tonkin Snub-nosed Monkey' } #{ #details -> 'Thomas''s langur is a species of primate in the family Cercopithecidae. It is endemic to North Sumatra, Indonesia. Its natural habitat is subtropical or tropical dry forests. It is threatened by habitat loss. Its native names are reungkah in Acehnese and kedih in Alas.'. #imageUrl -> 'speak_no_evil_monkey.png'. #isMischievous -> false. #location -> 'Indonesia'. #name -> 'Thomas''s Langur' } #{ #details -> 'The purple-faced langur, also known as the purple-faced leaf monkey, is a species of Old World monkey that is endemic to Sri Lanka. The animal is a long-tailed arboreal species, identified by a mostly brown appearance, dark face (with paler lower face) and a very shy nature. The species was once highly prevalent, found in suburban Colombo and the \'. #imageUrl -> 'monkey_face.png'. #location -> 'Sri Lanka'. #name -> 'Purple-faced Langur' } #{ #details -> 'The gelada, sometimes called the bleeding-heart monkey or the gelada baboon, is a species of Old World monkey found only in the Ethiopian Highlands, with large populations in the Semien Mountains. Theropithecus is derived from the Greek root words for \'. #imageUrl -> 'monkey.png'. #location -> 'Ethiopia'. #name -> 'Gelada' } ).
                    seeded
                ].
                #pathVariations -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #selectedTime putImmutable: '12:00:00 AM'.
                    seeded
                ].
                #personEntry -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #persons putImmutable: #( ).
                    seeded := seeded at: #age putImmutable: 0.
                    seeded
                ].
                #relativeSourceFindAncestor -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #employees putImmutable: #( #{ #forename -> 'John'. #surname -> 'Doe' } #{ #forename -> 'Jane'. #surname -> 'Doe' } #{ #forename -> 'Xamarin'. #surname -> 'Monkey' } ).
                    seeded := seeded at: #fullname putImmutable: 'John Doe'.
                    seeded
                ].
                #relativeSourceSelf -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #fullname putImmutable: 'John Doe'.
                    seeded
                ].
                #reverseBinding -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #opacity putImmutable: 1.
                    seeded
                ].
                #rgbColorSelector -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #color putImmutable: '#808080'.
                    seeded := seeded at: #name putImmutable: 'Gray'.
                    seeded := seeded at: #red putImmutable: 0.501960814.
                    seeded := seeded at: #green putImmutable: 0.501960814.
                    seeded := seeded at: #blue putImmutable: 0.501960814.
                    seeded
                ].
                #simpleColorSelector -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #color putImmutable: '#48D1CC'.
                    seeded := seeded at: #name putImmutable: 'MediumTurquoise'.
                    seeded := seeded at: #hue putImmutable: 0.493917257.
                    seeded := seeded at: #saturation putImmutable: 0.59825331.
                    seeded := seeded at: #luminosity putImmutable: 0.550980389.
                    seeded
                ].
                #stringFormatting -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #value putImmutable: 0.
                    seeded := seeded at: #selectedTime putImmutable: '12:00:00 AM'.
                    seeded := seeded at: #nowDisplay putImmutable: '' nowDateTimeDisplay.
                    seeded := seeded at: #nowTicks putImmutable: '' nowDateTimeTicks.
                    seeded := seeded at: #nowMonth putImmutable: '' nowMonthName.
                    seeded := seeded at: #nowLongDate putImmutable: '' nowLongDate.
                    seeded := seeded at: #pi putImmutable: 3.141592653589793.
                    seeded
                ].
                #_ -> [ next ]
            }.
            next := next at: #stack putImmutable: (stack addImmutable: dest).
            NavStackChrome withNav: #push model: next
        ].
        #_ -> [ self forwardPage: page msg: msg model: model ]
    }
]

DataBindingDemosApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #alternativeCodeBinding -> [ AlternativeCodeBindingPageApp new view: model dispatch: dispatch ].
        #alternativeXamlBinding -> [ AlternativeXamlBindingPageApp new view: model dispatch: dispatch ].
        #basicCodeBinding -> [ BasicCodeBindingPageApp new view: model dispatch: dispatch ].
        #basicXamlBinding -> [ BasicXamlBindingPageApp new view: model dispatch: dispatch ].
        #betterColorSelector -> [ BetterColorSelectorPageApp new view: model dispatch: dispatch ].
        #bindingContextInheritance -> [ BindingContextInheritancePageApp new view: model dispatch: dispatch ].
        #compiledColorList -> [ CompiledColorListPageApp new view: model dispatch: dispatch ].
        #compiledColorSelector -> [ CompiledColorSelectorPageApp new view: model dispatch: dispatch ].
        #decimalKeypad -> [ DecimalKeypadPageApp new view: model dispatch: dispatch ].
        #enableButtons -> [ EnableButtonsPageApp new view: model dispatch: dispatch ].
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #mixedBindings -> [ MixedBindingsPageApp new view: model dispatch: dispatch ].
        #monkeyDetails -> [ MonkeyDetailsPageApp new view: model dispatch: dispatch ].
        #monkeys -> [ MonkeysPageApp new view: model dispatch: dispatch ].
        #multiBindingConverter -> [ MultiBindingConverterPageApp new view: model dispatch: dispatch ].
        #multiBindingFallbackValue -> [ MultiBindingFallbackValuePageApp new view: model dispatch: dispatch ].
        #multiBindingStringFormat -> [ MultiBindingStringFormatPageApp new view: model dispatch: dispatch ].
        #nestedMultiBinding -> [ NestedMultiBindingPageApp new view: model dispatch: dispatch ].
        #pathVariations -> [ PathVariationsPageApp new view: model dispatch: dispatch ].
        #personEntry -> [ PersonEntryPageApp new view: model dispatch: dispatch ].
        #relativeSourceFindAncestor -> [ RelativeSourceFindAncestorPageApp new view: model dispatch: dispatch ].
        #relativeSourceMultiBinding -> [ RelativeSourceMultiBindingPageApp new view: model dispatch: dispatch ].
        #relativeSourceSelf -> [ RelativeSourceSelfPageApp new view: model dispatch: dispatch ].
        #relativeSourceTemplatedParent -> [ RelativeSourceTemplatedParentPageApp new view: model dispatch: dispatch ].
        #reverseBinding -> [ ReverseBindingPageApp new view: model dispatch: dispatch ].
        #rgbColorSelector -> [ RgbColorSelectorPageApp new view: model dispatch: dispatch ].
        #simpleColorSelector -> [ SimpleColorSelectorPageApp new view: model dispatch: dispatch ].
        #stringFormatting -> [ StringFormattingPageApp new view: model dispatch: dispatch ].
        #switchIndicators -> [ SwitchIndicatorsPageApp new view: model dispatch: dispatch ].
        #_ -> [ AlternativeCodeBindingPageApp new view: model dispatch: dispatch ]
    }.
    ^ DockPanel new
        spacing: 0;
        fillHeight: true;
        pageKey: page;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

DataBindingDemosApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page title |
    stack := model at: #stack.
    page := stack at: (stack size).
    (self hidesNavBar: page)
        ifTrue: [ ^ VerticalStack new spacing: 0; yourself ].
    title := Label new
        text: (self pageTitle: page);
        fontSize: 17;
        fontFamily: 'InterSemiBold';
        color: '#17151F';
        alignment: #center;
        yourself.
    (stack size > 1)
        ifTrue: [
            ^ DockPanel new
                horizontalSpacing: 0;
                verticalSpacing: 0;
                backgroundColor: '#F6F5FA';
                add: (Label new
                    text: '‹';
                    fontSize: 32;
                    color: '#17151F';
                    width: 44;
                    alignment: #center;
                    dock: #left;
                    onTap: [ dispatch value: #pop ];
                    yourself);
                add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
                add: title;
                yourself
        ]
        ifFalse: [
            ^ DockPanel new
                horizontalSpacing: 0;
                verticalSpacing: 0;
                backgroundColor: '#F6F5FA';
                add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
                add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
                add: title;
                yourself
        ]
]

DataBindingDemosApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ true ].
    ^ false
]

DataBindingDemosApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'alternativeCodeBinding') ifTrue: [ ^ 'Code binding with a source' ].
    (name = 'alternativeXamlBinding') ifTrue: [ ^ 'XAML binding with a source' ].
    (name = 'basicCodeBinding') ifTrue: [ ^ 'Code binding' ].
    (name = 'basicXamlBinding') ifTrue: [ ^ 'XAML binding' ].
    (name = 'betterColorSelector') ifTrue: [ ^ 'Better color selector' ].
    (name = 'bindingContextInheritance') ifTrue: [ ^ 'BindingContext inheritance' ].
    (name = 'compiledColorList') ifTrue: [ ^ 'Compiled color list' ].
    (name = 'compiledColorSelector') ifTrue: [ ^ 'Compiled color selector' ].
    (name = 'decimalKeypad') ifTrue: [ ^ 'Decimal keypad' ].
    (name = 'enableButtons') ifTrue: [ ^ 'Enable buttons' ].
    (name = 'main') ifTrue: [ ^ 'Data binding' ].
    (name = 'mixedBindings') ifTrue: [ ^ 'Compiled and classic bindings' ].
    (name = 'monkeyDetails') ifTrue: [ ^ 'Monkey details' ].
    (name = 'monkeys') ifTrue: [ ^ 'FallbackValue and TargetNullValue' ].
    (name = 'multiBindingConverter') ifTrue: [ ^ 'Multi-value converter' ].
    (name = 'multiBindingFallbackValue') ifTrue: [ ^ 'Fallback values' ].
    (name = 'multiBindingStringFormat') ifTrue: [ ^ 'String formatting' ].
    (name = 'nestedMultiBinding') ifTrue: [ ^ 'Nested multi-bindings' ].
    (name = 'pathVariations') ifTrue: [ ^ 'Path variations' ].
    (name = 'personEntry') ifTrue: [ ^ 'Person entry' ].
    (name = 'relativeSourceFindAncestor') ifTrue: [ ^ 'FindAncestor' ].
    (name = 'relativeSourceMultiBinding') ifTrue: [ ^ 'RelativeSource multi-binding' ].
    (name = 'relativeSourceSelf') ifTrue: [ ^ 'Self' ].
    (name = 'relativeSourceTemplatedParent') ifTrue: [ ^ 'TemplatedParent' ].
    (name = 'reverseBinding') ifTrue: [ ^ 'Reverse binding' ].
    (name = 'rgbColorSelector') ifTrue: [ ^ 'RGB color selector' ].
    (name = 'simpleColorSelector') ifTrue: [ ^ 'Simple color selector' ].
    (name = 'stringFormatting') ifTrue: [ ^ 'String formatting' ].
    (name = 'switchIndicators') ifTrue: [ ^ 'Switch indicators' ].
    ^ name
]
DataBindingDemosApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #alternativeCodeBinding -> [ AlternativeCodeBindingPageApp new update: msg model: model ].
        #alternativeXamlBinding -> [ AlternativeXamlBindingPageApp new update: msg model: model ].
        #basicCodeBinding -> [ BasicCodeBindingPageApp new update: msg model: model ].
        #basicXamlBinding -> [ BasicXamlBindingPageApp new update: msg model: model ].
        #betterColorSelector -> [ BetterColorSelectorPageApp new update: msg model: model ].
        #bindingContextInheritance -> [ BindingContextInheritancePageApp new update: msg model: model ].
        #compiledColorList -> [ CompiledColorListPageApp new update: msg model: model ].
        #compiledColorSelector -> [ CompiledColorSelectorPageApp new update: msg model: model ].
        #decimalKeypad -> [ DecimalKeypadPageApp new update: msg model: model ].
        #enableButtons -> [ EnableButtonsPageApp new update: msg model: model ].
        #main -> [ MainPageApp new update: msg model: model ].
        #mixedBindings -> [ MixedBindingsPageApp new update: msg model: model ].
        #monkeyDetails -> [ MonkeyDetailsPageApp new update: msg model: model ].
        #monkeys -> [ MonkeysPageApp new update: msg model: model ].
        #multiBindingConverter -> [ MultiBindingConverterPageApp new update: msg model: model ].
        #multiBindingFallbackValue -> [ MultiBindingFallbackValuePageApp new update: msg model: model ].
        #multiBindingStringFormat -> [ MultiBindingStringFormatPageApp new update: msg model: model ].
        #nestedMultiBinding -> [ NestedMultiBindingPageApp new update: msg model: model ].
        #pathVariations -> [ PathVariationsPageApp new update: msg model: model ].
        #personEntry -> [ PersonEntryPageApp new update: msg model: model ].
        #relativeSourceFindAncestor -> [ RelativeSourceFindAncestorPageApp new update: msg model: model ].
        #relativeSourceMultiBinding -> [ RelativeSourceMultiBindingPageApp new update: msg model: model ].
        #relativeSourceSelf -> [ RelativeSourceSelfPageApp new update: msg model: model ].
        #relativeSourceTemplatedParent -> [ RelativeSourceTemplatedParentPageApp new update: msg model: model ].
        #reverseBinding -> [ ReverseBindingPageApp new update: msg model: model ].
        #rgbColorSelector -> [ RgbColorSelectorPageApp new update: msg model: model ].
        #simpleColorSelector -> [ SimpleColorSelectorPageApp new update: msg model: model ].
        #stringFormatting -> [ StringFormattingPageApp new update: msg model: model ].
        #switchIndicators -> [ SwitchIndicatorsPageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

