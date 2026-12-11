"Migrated from MAUI TipCalcPage.xaml + TipCalcModel"
SmalltalkMVUApp subclass: #TipCalcPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TipCalcPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #subTotal -> 0.0.
        #postTaxTotal -> 0.0.
        #tipPercent -> 15.0.
        #tipAmount -> 0.0.
        #total -> 0.0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TipCalcPageApp >> tipCalcNumber: raw [
    "Parse TextField / Slider payload to a float; blank or junk → 0."
    | n |
    (raw == nil) ifTrue: [ ^ 0.0 ].
    n := (raw asString) tryParseFloat.
    ^ (n == nil) ifTrue: [ 0.0 ] ifFalse: [ n ]
]

TipCalcPageApp >> tipCalcEntryText: raw [
    "MAUI DoubleToStringConverter — blank Entry text when zero so Placeholder shows."
    | n |
    n := self tipCalcNumber: raw.
    (n = 0.0) ifTrue: [ ^ '' ].
    ^ n asString
]

TipCalcPageApp >> tipCalcRecalculate: model [
    "MAUI TipCalcModel.Recalculate — tip from subtotal; total to nearest quarter."
    | sub pct tip post total next |
    sub := self tipCalcNumber: (model at: #subTotal).
    pct := self tipCalcNumber: (model at: #tipPercent).
    post := self tipCalcNumber: (model at: #postTaxTotal).
    tip := (pct * sub) / 100.0.
    tip := (tip doubleToIntRatio: 100) / 100.0.
    total := ((post + tip) doubleToIntRatio: 4) / 4.0.
    next := model at: #tipAmount putImmutable: tip.
    ^ next at: #total putImmutable: total
]

TipCalcPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setPostTaxTotal -> [
            | next |
            next := model at: #postTaxTotal putImmutable: (self tipCalcNumber: (msg at: #value)).
            self tipCalcRecalculate: next
        ].
        #setSubTotal -> [
            | next |
            next := model at: #subTotal putImmutable: (self tipCalcNumber: (msg at: #value)).
            self tipCalcRecalculate: next
        ].
        #setTipPercent -> [
            | next |
            next := model at: #tipPercent putImmutable: (self tipCalcNumber: (msg at: #value)).
            self tipCalcRecalculate: next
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

TipCalcPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=#C6E8DF, Dark=#122120}';
        add: (VerticalStack new
            padding: '20,4,20,24';
            spacing: 12;
            add: (HorizontalStack new
                spacing: 10;
                alignment: #center;
                add: (Image new source: 'plate.png'; width: 48; height: 48; alignment: #center; yourself);
                add: (Label new text: 'TipCalc'; fontFamily: 'Lobster'; fontSize: 44; color: '{AppThemeBinding Light=#D33B33, Dark=#FF6B5F}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 0;
                add: (Card new
                    padding: '20,18,20,6';
                    cornerRadius: 6;
                    backgroundColor: '{AppThemeBinding Light=#FFFDF6, Dark=#2E2B26}';
                    borderThickness: 0;
                    add: (VerticalStack new
                        spacing: 10;
                        add: (Label new text: 'GUEST CHECK'; alignment: #center; fontFamily: 'CourierPrimeBold'; fontSize: 15; characterSpacing: 3; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                        add: (Label new text: '- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -'; fontFamily: 'CourierPrime'; fontSize: 13; maxLines: 1; color: '{AppThemeBinding Light=#625C52, Dark=#A69F91}'; yourself);
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new text: 'Food & Drink'; alignment: #start; fontFamily: 'CourierPrime'; fontSize: 16; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            add: (Card new
                                padding: '10,0';
                                cornerRadius: 8;
                                width: 165;
                                backgroundColor: '{AppThemeBinding Light=#F3EDDC, Dark=#3C3831}';
                                alignment: #end;
                                borderThickness: 0;
                                add: (TextField new
                                    text: (self tipCalcEntryText: (model at: #subTotal));
                                    backgroundColor: #transparent;
                                    borderColor: #transparent;
                                    focusBorderColor: '#1C1C1E';
                                    alignment: #end;
                                    onChange: [ :val | dispatch value: #{ #type -> #setSubTotal. #value -> val } ];
                                    placeholder: 'Subtotal';
                                    fontFamily: 'CourierPrimeBold';
                                    fontSize: 17;
                                    foregroundColor: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}';
                                    yourself);
                                yourself);
                            yourself);
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new text: 'Total after Tax'; alignment: #start; fontFamily: 'CourierPrime'; fontSize: 16; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            add: (Card new
                                padding: '10,0';
                                cornerRadius: 8;
                                width: 165;
                                backgroundColor: '{AppThemeBinding Light=#F3EDDC, Dark=#3C3831}';
                                alignment: #end;
                                borderThickness: 0;
                                add: (TextField new
                                    text: (self tipCalcEntryText: (model at: #postTaxTotal));
                                    backgroundColor: #transparent;
                                    borderColor: #transparent;
                                    focusBorderColor: '#1C1C1E';
                                    alignment: #end;
                                    onChange: [ :val | dispatch value: #{ #type -> #setPostTaxTotal. #value -> val } ];
                                    placeholder: 'Receipt total';
                                    fontFamily: 'CourierPrimeBold';
                                    fontSize: 17;
                                    foregroundColor: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}';
                                    yourself);
                                yourself);
                            yourself);
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new text: 'Tip Percent'; alignment: #start; fontFamily: 'CourierPrime'; fontSize: 16; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            add: (Card new
                                padding: '10,0';
                                cornerRadius: 8;
                                width: 165;
                                backgroundColor: '{AppThemeBinding Light=#F3EDDC, Dark=#3C3831}';
                                alignment: #end;
                                borderThickness: 0;
                                add: (TextField new
                                    text: (self tipCalcEntryText: (model at: #tipPercent));
                                    backgroundColor: #transparent;
                                    borderColor: #transparent;
                                    focusBorderColor: '#1C1C1E';
                                    alignment: #end;
                                    onChange: [ :val | dispatch value: #{ #type -> #setTipPercent. #value -> val } ];
                                    fontFamily: 'CourierPrimeBold';
                                    fontSize: 17;
                                    foregroundColor: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}';
                                    yourself);
                                yourself);
                            yourself);
                        add: (Slider new
                            sliderKey: #tipPercent;
                            value: (model at: #tipPercent);
                            onChange: [ :val |
                                | n |
                                n := self tipCalcNumber: val.
                                n := (n doubleToIntRatio: 2) / 2.0.
                                dispatch value: #{ #type -> #setTipPercent. #value -> n }
                            ];
                            min: 0;
                            max: 100;
                            foregroundColor: '{AppThemeBinding Light=#D33B33, Dark=#FF6B5F}';
                            yourself);
                        add: (Label new text: '- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -'; fontFamily: 'CourierPrime'; fontSize: 13; maxLines: 1; color: '{AppThemeBinding Light=#625C52, Dark=#A69F91}'; yourself);
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new text: 'Tip Amount'; alignment: #start; fontFamily: 'CourierPrime'; fontSize: 16; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            add: (Label new text: ((model at: #tipAmount) asCurrency); alignment: #end; fontFamily: 'CourierPrimeBold'; fontSize: 20; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            yourself);
                        add: (DockPanel new
                            equalChildren: true;
                            spacing: 8;
                            add: (Label new text: 'TOTAL'; alignment: #start; fontFamily: 'CourierPrimeBold'; fontSize: 20; color: '{AppThemeBinding Light=#2B2A27, Dark=#F2ECDF}'; yourself);
                            add: (Label new text: ((model at: #total) asCurrency); alignment: #end; fontFamily: 'CourierPrimeBold'; fontSize: 34; color: '{AppThemeBinding Light=#D33B33, Dark=#FF6B5F}'; yourself);
                            yourself);
                        add: (Label new text: 'Total includes the tip, rounded to the nearest quarter.'; fontFamily: 'CourierPrime'; fontSize: 13; color: '{AppThemeBinding Light=#625C52, Dark=#A69F91}'; yourself);
                        add: (Label new text: '- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -'; fontFamily: 'CourierPrime'; fontSize: 13; maxLines: 1; color: '{AppThemeBinding Light=#625C52, Dark=#A69F91}'; yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: '20,0,20,10';
                    backgroundColor: '{AppThemeBinding Light=#FFFDF6, Dark=#2E2B26}';
                    borderThickness: 0;
                    add: (HorizontalStack new
                        spacing: 8;
                        alignment: #center;
                        add: (Image new source: 'dotnet_bot.png'; width: 39; height: 24; yourself);
                        add: (Label new text: 'THANK YOU! MADE WITH .NET MAUI'; fontFamily: 'CourierPrime'; fontSize: 13; color: '{AppThemeBinding Light=#625C52, Dark=#A69F91}'; yourself);
                        yourself);
                    yourself);
                add: (Path new
                    data: 'M0,0 L240,0 L235,10 L230,0 L225,10 L220,0 L215,10 L210,0 L205,10 L200,0 L195,10 L190,0 L185,10 L180,0 L175,10 L170,0 L165,10 L160,0 L155,10 L150,0 L145,10 L140,0 L135,10 L130,0 L125,10 L120,0 L115,10 L110,0 L105,10 L100,0 L95,10 L90,0 L85,10 L80,0 L75,10 L70,0 L65,10 L60,0 L55,10 L50,0 L45,10 L40,0 L35,10 L30,0 L25,10 L20,0 L15,10 L10,0 L5,10 L0,0 Z';
                    fill: '{AppThemeBinding Light=#FFFDF6, Dark=#2E2B26}';
                    strokeThickness: 0;
                    height: 10;
                    alignment: #stretch;
                    yourself);
                yourself);
            yourself);
        yourself
]
