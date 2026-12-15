"Migrated from MAUI AbsoluteLayoutDemoPage.xaml + AbsoluteLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #AbsoluteLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AbsoluteLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #absTicks -> 0.
        #absOffset -> 0.0
    }
]

AbsoluteLayoutDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next t period half o |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #switch_Toggled -> [
            | dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #absTick -> [
            "MAUI AbsoluteLayoutDemoPage: offset = 1 - Abs((seconds % 2) - 1); ~30fps."
            t := ((model at: #absTicks) ifNil: [ 0 ]) + 1.
            period := 60.
            half := 30.
            o := t \\ period.
            o := (o <= half)
                ifTrue: [ (0.0 + o) / half ]
                ifFalse: [ (0.0 + (period - o)) / half ].
            next := model at: #absTicks putImmutable: t.
            next at: #absOffset putImmutable: o
        ].
        #_ -> [ model ]
    }
]

AbsoluteLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | offset bounds1 bounds2 |
    offset := (model at: #absOffset) ifNil: [ 0.0 ].
    "MAUI Rect(offset, offset, AutoSize, AutoSize) / Rect(1 - offset, offset, AutoSize, AutoSize)."
    bounds1 := (offset asString) , ',' , (offset asString) , ',AutoSize,AutoSize'.
    bounds2 := ((1.0 - offset) asString) , ',' , (offset asString) , ',AutoSize,AutoSize'.
    ^ VerticalStack new
        pageKey: #absoluteLayoutDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'LAYOUTS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'AbsoluteLayout'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Position children with absolute or proportional coordinates. These labels are moved in code.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (AbsoluteLayout new
                minHeight: 280;
                add: (Label new
                    text: 'AbsoluteLayout';
                    fontSize: 17;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    layoutBounds: bounds1;
                    layoutFlags: #positionProportional;
                    yourself);
                add: (Label new
                    text: 'AbsoluteLayout';
                    fontSize: 17;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    layoutBounds: bounds2;
                    layoutFlags: #positionProportional;
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ActivityIndicatorDemoPage.xaml + ActivityIndicatorDemoPageViewModel"
SmalltalkMVUApp subclass: #ActivityIndicatorDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ActivityIndicatorDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #isRunning -> true
    }
]

ActivityIndicatorDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsRunning -> [
            model at: #isRunning putImmutable: ((msg at: #value) == true)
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

ActivityIndicatorDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #activityIndicatorDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'DISPLAY';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'ActivityIndicator'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Show that the app is busy.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 20;
                verticalAlignment: #center;
                add: (Spinner new
                    isRunning: (model at: #isRunning);
                    alignment: #center;
                    foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (HorizontalStack new
                    spacing: 12;
                    alignment: #center;
                    add: (Label new
                        text: 'IsRunning';
                        verticalAlignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Switch new
                        isOn: (model at: #isRunning);
                        onChange: [ :val | dispatch value: #{ #type -> #setIsRunning. #value -> val } ];
                        foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BlazorWebViewDemoPage.xaml + BlazorWebViewDemoPageViewModel"
SmalltalkMVUApp subclass: #BlazorWebViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BlazorWebViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BlazorWebViewDemoPageApp >> update: msg model: model [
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

BlazorWebViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #blazorWebViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'WEB';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'BlazorWebView'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Host a Blazor web app, built with Razor components, inside your native app.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 0;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (WebView new
                source: 'asset://blazor/index.html';
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BorderDemoPage.xaml + BorderDemoPageViewModel"
SmalltalkMVUApp subclass: #BorderDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BorderDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BorderDemoPageApp >> update: msg model: model [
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

BorderDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #borderDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'LAYOUTS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Border'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Draw a border, background, or shape around a single child.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Card new
                padding: '20,10';
                cornerRadius: '40,0,0,40';
                backgroundColor: '#7C5CFF';
                alignment: #center;
                verticalAlignment: #center;
                borderColor: '#F59E0B';
                borderThickness: 4;
                add: (Label new text: '.NET MAUI'; fontSize: 18; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI BoxViewDemoPage.xaml + BoxViewDemoPageViewModel"
SmalltalkMVUApp subclass: #BoxViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BoxViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BoxViewDemoPageApp >> update: msg model: model [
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

BoxViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #boxViewDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'DISPLAY';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'BoxView'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Display a colored rectangle, optionally with rounded corners.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Card new
                backgroundColor: '#0284C7';
                cornerRadius: 24;
                width: 150;
                height: 150;
                padding: 0;
                borderThickness: 0;
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ButtonDemoPage.xaml + ButtonDemoPageViewModel"
SmalltalkMVUApp subclass: #ButtonDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ButtonDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #clickCount -> 0.
        #clickStatus -> '0 button clicks'
    }
]

ButtonDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #buttonClicked -> [
            | next count status |
            count := model at: #clickCount.
            (count == nil) ifTrue: [ count := 0 ].
            count := (count asInteger) + 1.
            status := (count asString) , ' button click' , (count = 1 ifTrue: [ '' ] ifFalse: [ 's' ]).
            next := model at: #clickCount putImmutable: count.
            next at: #clickStatus putImmutable: status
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

ButtonDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | clickText |
    clickText := model at: #clickStatus.
    (clickText == nil) ifTrue: [ clickText := '0 button clicks' ].
    ^ VerticalStack new
        pageKey: #buttonDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Button'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Initiate a command when tapped.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 20;
                verticalAlignment: #center;
                add: (Button new
                    text: 'Click Me!';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    alignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    minimumWidth: 48;
                    onTap: [ dispatch value: #buttonClicked ];
                    yourself);
                add: (Label new
                    text: (clickText asString);
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI CarouselViewDemoPage.xaml + CarouselViewDemoPageViewModel"
SmalltalkMVUApp subclass: #CarouselViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CarouselViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animals -> ('' mauiAnimals).
        #selectedItem -> ''.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

CarouselViewDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectCarouselItem -> [
            | next |
            next := model.
            next := next at: #selectedItem putImmutable: (msg at: #value) asString.
            next := next at: #status putImmutable: ('Selected ' , (msg at: #value) asString).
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

CarouselViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #carouselViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COLLECTIONS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'CarouselView'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Present data in a scrollable layout. Swipe to move between items.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (ScrollView new
            orientation: #horizontal;
            margin: '-20,0';
            rowWeight: 1;
            add: (self animalCards: (model at: #animals) dispatch: dispatch);
            yourself);
        yourself
]

CarouselViewDemoPageApp >> animalCards: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (HorizontalStack new spacing: 12; padding: '20,0'; yourself) into: [ :col :item |
        col add: (self animalCard: item dispatch: dispatch)
    ]
]

CarouselViewDemoPageApp >> animalCard: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        width: 300;
        margin: '6,0';
        padding: 0;
        cornerRadius: 18;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        borderThickness: 1;
        onTap: [ dispatch value: #{ #type -> #selectCarouselItem. #value -> (item at: #name) asString } ];
        add: (VerticalStack new
            spacing: 0;
            add: (Card new
                height: 200;
                padding: 0;
                cornerRadius: 0;
                borderThickness: 0;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
                add: (Image new
                    source: (item at: #image) asString;
                    width: 128;
                    height: 128;
                    yourself);
                yourself);
            add: (VerticalStack new
                padding: 20;
                spacing: 6;
                add: (Label new
                    text: (item at: #name) asString;
                    fontSize: 22;
                    fontFamily: 'InterBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                add: (Label new
                    text: ((item at: #location) asString asUppercase);
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: (item at: #details) asString;
                    fontSize: 14;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI CheckBoxPage.xaml + CheckBoxPageViewModel"
SmalltalkMVUApp subclass: #CheckBoxPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CheckBoxPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isChecked -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

CheckBoxPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsChecked -> [
            model at: #isChecked putImmutable: ((msg at: #value) == true)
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

CheckBoxPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #checkBox;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'CheckBox'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Select a Boolean value.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 12;
                verticalAlignment: #center;
                add: (CheckBox new
                    isChecked: (model at: #isChecked);
                    alignment: #center;
                    onChange: [ :val | dispatch value: #{ #type -> #setIsChecked. #value -> val } ];
                    foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: (((model at: #isChecked) == true) ifTrue: [ 'CheckBox is now True' ] ifFalse: [ 'CheckBox is now False' ]);
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI CollectionViewDemoPage.xaml + CollectionViewDemoPageViewModel"
SmalltalkMVUApp subclass: #CollectionViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

CollectionViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animals -> ('' mauiAnimals).
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #items -> ('' mauiAnimals)
    }
]

CollectionViewDemoPageApp >> update: msg model: model [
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

CollectionViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #collectionViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,0';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COLLECTIONS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'CollectionView'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Present a list or grid of data. This one uses a two-column vertical grid.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 12;
                add: (self itemRows: (model at: #items) dispatch: dispatch);
                add: (Spacer new height: 24; minLength: 24; yourself);
                yourself);
            yourself);
        yourself
]

"MAUI GridItemsLayout Span=2 — pair animals into equal *,* columns."
CollectionViewDemoPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (items inGroupsOf: 2) inject: (VerticalStack new spacing: 12; yourself) into: [ :col :pair |
        col add: (self itemPair: pair dispatch: dispatch)
    ]
]

CollectionViewDemoPageApp >> itemPair: pair dispatch: dispatch [
    <protocol: 'ui-views'>
    | grid |
    grid := Grid new
        columnWidths: '*,*';
        spacing: 12;
        yourself.
    ^ (1 to: (pair size)) inject: grid into: [ :g :i |
        g add: ((self itemRow: (pair at: i) dispatch: dispatch) column: (i - 1); yourself)
    ]
]

CollectionViewDemoPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        padding: 0;
        cornerRadius: 18;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 0;
            add: (Card new
                height: 120;
                padding: 0;
                cornerRadius: 0;
                borderThickness: 0;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
                add: (Image new
                    source: (item at: #image) asString;
                    width: 80;
                    height: 80;
                    alignment: #center;
                    horizontalAlignment: #center;
                    verticalAlignment: #center;
                    yourself);
                yourself);
            add: (VerticalStack new
                padding: '12,10,12,12';
                spacing: 2;
                add: (Label new
                    text: (item at: #name) asString;
                    fontSize: 15;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                add: (Label new
                    text: (item at: #location) asString;
                    fontSize: 12;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ContentPageDemoPage.xaml + ContentPageDemoPageViewModel"
SmalltalkMVUApp subclass: #ContentPageDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ContentPageDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ContentPageDemoPageApp >> update: msg model: model [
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

ContentPageDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #contentPageDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'PAGES';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'ContentPage'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The simplest type of page: it displays a single view.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 12;
                add: (Label new text: 'The content of a ContentPage is generally a layout, which can then be the parent of multiple children.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'This ContentPage contains a Grid with two rows: a header with three Labels, and a Border with this text.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ContentViewDemoPage.xaml + ContentViewDemoPageViewModel"
SmalltalkMVUApp subclass: #ContentViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ContentViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ContentViewDemoPageApp >> update: msg model: model [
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

ContentViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #contentViewDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'LAYOUTS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'ContentView'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Host a single child. Useful for adding padding or a background, or as a base for custom controls.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                padding: 24;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                add: (Label new text: 'This ContentView (tinted in this example) has a single child, this Label. ContentView doesn''t do much else, but it''s a convenient way to give its child a background color or some padding.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI DatePickerDemoPage.xaml + DatePickerDemoPageViewModel"
SmalltalkMVUApp subclass: #DatePickerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

DatePickerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #selectedDate -> ('' todayDateString).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

DatePickerDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSelectedDate -> [
            model at: #selectedDate putImmutable: ((msg at: #value) asString)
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

DatePickerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #datePickerDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'DatePicker'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Select a date.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                verticalAlignment: #center;
                add: (Label new text: 'Date'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                add: (DatePicker new
                    value: (((model at: #selectedDate) == nil) ifTrue: [ '' todayDateString ] ifFalse: [ (model at: #selectedDate) asString ]);
                    format: 'D';
                    onChange: [ :val | dispatch value: #{ #type -> #setSelectedDate. #value -> val } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EditorDemoPage.xaml + EditorDemoPageViewModel"
SmalltalkMVUApp subclass: #EditorDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EditorDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EditorDemoPageApp >> update: msg model: model [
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

EditorDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #editorDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Editor'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Edit multiple lines of text.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (TextField new
                multiline: true;
                backgroundColor: #transparent;
                placeholder: 'Type as many lines as you like.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EllipseDemoPage.xaml + EllipseDemoPageViewModel"
SmalltalkMVUApp subclass: #EllipseDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EllipseDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EllipseDemoPageApp >> update: msg model: model [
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

EllipseDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI EllipseDemoPage: Violet fill 150×50; Rose stroke 4 on 150×150 circle."
    ^ VerticalStack new
        pageKey: #ellipseDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Ellipse'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Display an ellipse or a circle, filled or outlined.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 24;
                verticalAlignment: #center;
                add: (Ellipse new
                    width: 150;
                    height: 50;
                    fill: '#7C5CFF';
                    alignment: #center;
                    yourself);
                add: (Ellipse new
                    width: 150;
                    height: 150;
                    stroke: '#F43F5E';
                    strokeThickness: 4;
                    alignment: #center;
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI EntryDemoPage.xaml + EntryDemoPageViewModel"
SmalltalkMVUApp subclass: #EntryDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

EntryDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

EntryDemoPageApp >> update: msg model: model [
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

EntryDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #entryDemo;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'INPUT';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Entry'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Edit a single line of text. Keyboard sets the on-screen keyboard type.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Email'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        add: (TextField new
                            backgroundColor: #transparent;
                            placeholder: 'Enter email address';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Password'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        add: (TextField new
                            backgroundColor: #transparent;
                            placeholder: 'Enter password';
                            isPassword: true;
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Phone'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        add: (TextField new
                            backgroundColor: #transparent;
                            placeholder: 'Enter phone number';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI FlexLayoutDemoPage.xaml + FlexLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #FlexLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

FlexLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

FlexLayoutDemoPageApp >> update: msg model: model [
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

FlexLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI FlexLayoutDemo: Direction=Column cards (Order=-1 image on top, Grow spacer + Learn more at bottom)."
    ^ VerticalStack new
        pageKey: #flexLayoutDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,0';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'LAYOUTS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'FlexLayout';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children in a row or column that can wrap. Each card is also a FlexLayout. Scroll sideways to see more.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (ScrollView new
            orientation: #both;
            margin: '-20,0';
            padding: '12,0';
            rowWeight: 1;
            add: (Card new
                padding: 16;
                margin: 8;
                cornerRadius: 20;
                width: 300;
                height: 530;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (DockPanel new
                    fillHeight;
                    add: (Button new
                        dock: #bottom;
                        text: 'Learn more';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        height: 48;
                        yourself);
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Image new
                            source: 'seatedmonkey.jpg';
                            width: 180;
                            height: 180;
                            alignment: #center;
                            yourself);
                        add: (Label new
                            text: 'Seated Monkey';
                            margin: '0,8';
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: 'This monkey is laid back and relaxed, and likes to watch the world go by.';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Doesn''t make a lot of noise';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Often smiles mysteriously';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Sleeps sitting up';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 16;
                margin: 8;
                cornerRadius: 20;
                width: 300;
                height: 530;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (DockPanel new
                    fillHeight;
                    add: (Button new
                        dock: #bottom;
                        text: 'Learn more';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        height: 48;
                        yourself);
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Image new
                            source: 'banana.jpg';
                            width: 240;
                            height: 180;
                            alignment: #center;
                            yourself);
                        add: (Label new
                            text: 'Banana Monkey';
                            margin: '0,8';
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: 'Watch this monkey eat a giant banana.';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• More fun than a barrel of monkeys';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Banana not included';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 16;
                margin: 8;
                cornerRadius: 20;
                width: 300;
                height: 530;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (DockPanel new
                    fillHeight;
                    add: (Button new
                        dock: #bottom;
                        text: 'Learn more';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        alignment: #stretch;
                        height: 48;
                        yourself);
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Image new
                            source: 'facepalm.jpg';
                            width: 180;
                            height: 180;
                            alignment: #center;
                            yourself);
                        add: (Label new
                            text: 'Face-Palm Monkey';
                            margin: '0,8';
                            fontSize: 22;
                            fontFamily: 'InterSemiBold';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Label new
                            text: 'This monkey reacts appropriately to ridiculous assertions and actions.';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Cynical but not unfriendly';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Seven varieties of grimaces';
                            margin: '0,4';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        add: (Label new
                            text: '• Doesn''t laugh at your jokes';
                            margin: '0,4';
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

"Migrated from MAUI FlyoutPageDemoPage.xaml + NamedColor list (code-behind selects first item)."
SmalltalkMVUApp subclass: #MigratedFlyoutApp
    instanceVariableNames: ''
    classVariableNames: ''.

MigratedFlyoutApp >> init [
    <protocol: 'mvu-lifecycle'>
    "Standalone entry; ControlGallery seeds via seedFlyoutModel: on #openControl."
    ^ self seedFlyoutModel: #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #isFlyoutOpen -> false
    }
]

MigratedFlyoutApp >> seedFlyoutModel: model [
    <protocol: 'mvu-helpers'>
    | items first next |
    "Do not use shared #items (ControlGallery mauiAnimals / RefreshView cards)."
    items := '' mauiNamedColors.
    first := items at: 1.
    next := model at: #namedColors putImmutable: items.
    next := next at: #flyoutColorName putImmutable: (first at: #name).
    next := next at: #flyoutColor putImmutable: (first at: #hex).
    next := next at: #flyoutRed putImmutable: (first at: #red).
    next := next at: #flyoutGreen putImmutable: (first at: #green).
    next := next at: #flyoutBlue putImmutable: (first at: #blue).
    next := next at: #flyoutHue putImmutable: (first at: #hue).
    next := next at: #flyoutSaturation putImmutable: (first at: #saturation).
    next := next at: #flyoutLuminosity putImmutable: (first at: #luminosity).
    ^ next at: #isFlyoutOpen putImmutable: false
]

MigratedFlyoutApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: ((model at: #isFlyoutOpen) ifTrue: [ false ] ifFalse: [ true ])
        ].
        #showFlyoutClicked -> [
            "MAUI OnShowFlyoutClicked → IsPresented = true."
            model at: #isFlyoutOpen putImmutable: true
        ].
        #selectColor -> [
            | item next |
            item := msg at: #value.
            (item == nil) ifTrue: [ ^ model ].
            next := model at: #flyoutColorName putImmutable: (item at: #name).
            next := next at: #flyoutColor putImmutable: (item at: #hex).
            next := next at: #flyoutRed putImmutable: (item at: #red).
            next := next at: #flyoutGreen putImmutable: (item at: #green).
            next := next at: #flyoutBlue putImmutable: (item at: #blue).
            next := next at: #flyoutHue putImmutable: (item at: #hue).
            next := next at: #flyoutSaturation putImmutable: (item at: #saturation).
            next := next at: #flyoutLuminosity putImmutable: (item at: #luminosity).
            "Phone: close flyout after pick (MAUI !ShouldShowSplitMode → IsPresented = false)."
            next at: #isFlyoutOpen putImmutable: false
        ].
        #selectMenuItem -> [
            model at: #isFlyoutOpen putImmutable: false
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

MigratedFlyoutApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI FlyoutPage: color list flyout + detail swatch / RGB / HSL / Choose a color."
    ^ Flyout new
        isOpen: (model at: #isFlyoutOpen);
        paneWidth: 280;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (VerticalStack new
            equalChildren: true;
            spacing: 12;
            padding: '12,16,12,0';
            backgroundColor: '#FFFFFF';
            add: (VerticalStack new
                padding: '8,0';
                spacing: 6;
                rowWeight: 0;
                add: (Label new
                    text: 'PAGES';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: 'FlyoutPage';
                    fontSize: 28;
                    fontFamily: 'InterBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                add: (Label new
                    text: 'Pick a color to show it in the detail page.';
                    fontSize: 13;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            add: (ScrollView new
                rowWeight: 1;
                add: (self itemRows: ((model at: #namedColors) ifNil: [ '' mauiNamedColors ]) model: model dispatch: dispatch);
                yourself);
            yourself);
        detail: (ScrollView new
            backgroundColor: '#F6F5FA';
            add: (VerticalStack new
                spacing: 24;
                padding: '20,24';
                add: (Card new
                    cornerRadius: 32;
                    width: 160;
                    height: 160;
                    alignment: #center;
                    verticalAlignment: #center;
                    borderThickness: 0;
                    backgroundColor: ((model at: #flyoutColor) ifNil: [ '#00FFFF' ]);
                    yourself);
                add: (Card new
                    padding: 20;
                    cornerRadius: 24;
                    minHeight: 120;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                    borderThickness: 1;
                    add: (DockPanel new
                        equalChildren: true;
                        spacing: 16;
                        add: (VerticalStack new
                            spacing: 6;
                            add: (Label new
                                text: 'RGB';
                                fontSize: 12;
                                fontFamily: 'InterSemiBold';
                                characterSpacing: 1.2;
                                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                yourself);
                            add: (Label new
                                text: ('R = ', (((model at: #flyoutRed) ifNil: [ 0 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new
                                text: ('G = ', (((model at: #flyoutGreen) ifNil: [ 1 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new
                                text: ('B = ', (((model at: #flyoutBlue) ifNil: [ 1 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 6;
                            add: (Label new
                                text: 'HSL';
                                fontSize: 12;
                                fontFamily: 'InterSemiBold';
                                characterSpacing: 1.2;
                                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                yourself);
                            add: (Label new
                                text: ('Hue = ', (((model at: #flyoutHue) ifNil: [ 0.5 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new
                                text: ('Saturation = ', (((model at: #flyoutSaturation) ifNil: [ 1 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new
                                text: ('Luminosity = ', (((model at: #flyoutLuminosity) ifNil: [ 0.5 ]) asFixed2));
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            yourself);
                        yourself);
                    yourself);
                add: (Button new
                    text: 'Choose a color';
                    padding: '20,12';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                    fontSize: 16;
                    fontFamily: 'InterSemiBold';
                    foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                    alignment: #stretch;
                    minimumWidth: 48;
                    onTap: [ dispatch value: #showFlyoutClicked ];
                    yourself);
                yourself);
            yourself);
        yourself
]

MigratedFlyoutApp >> itemRows: items model: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item model: model dispatch: dispatch)
    ]
]

MigratedFlyoutApp >> itemRow: item model: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | selected bg |
    selected := ((item at: #name) asString) = (((model at: #flyoutColorName) ifNil: [ '' ]) asString).
    bg := selected
        ifTrue: [ '{AppThemeBinding Light=#EDE9FE, Dark=#2D2363}' ]
        ifFalse: [ '#00000000' ].
    ^ Card new
        padding: '8,10';
        cornerRadius: 0;
        borderThickness: 0;
        backgroundColor: bg;
        onTap: [ dispatch value: #{ #type -> #selectColor. #value -> item } ];
        add: (DockPanel new
            spacing: 12;
            add: (Card new
                dock: #left;
                cornerRadius: 8;
                width: 24;
                height: 24;
                borderThickness: 1;
                borderColor: '{AppThemeBinding Light=#C9C4D6, Dark=#4A4460}';
                backgroundColor: ((item at: #hex) ifNil: [ '#808080' ]);
                padding: 0;
                yourself);
            add: (Label new
                text: (item at: #name) asString;
                verticalAlignment: #center;
                color: '#17151F';
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI GraphicsViewDemoPage.xaml + GraphicsViewDemoPageViewModel"
SmalltalkMVUApp subclass: #GraphicsViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

GraphicsViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

GraphicsViewDemoPageApp >> update: msg model: model [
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

GraphicsViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI GraphicsView + GraphicsDrawable analog clock (live DateTime.Now)."
    ^ VerticalStack new
        pageKey: #graphicsViewDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'GraphicsView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw 2D graphics on a canvas. This clock is drawn by an IDrawable.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            "MAUI DemoSurface: GraphicsView HorizontalOptions=Center (Live Grid host packs mid-card)."
            add: (GraphicsView new
                width: 300;
                height: 300;
                drawable: #clock;
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI GridDemoPage.xaml + GridDemoPageViewModel"
SmalltalkMVUApp subclass: #GridDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

GridDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

GridDemoPageApp >> update: msg model: model [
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

GridDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #gridDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Grid';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children in rows and columns with auto, star, and fixed sizes.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 12;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (Grid new
                columns: 3;
                rows: 3;
                columnWidths: 'auto,*,100';
                rowHeights: 'auto,*,100';
                spacing: 8;
                add: (Label new
                    text: 'Autosized cell';
                    padding: 8;
                    backgroundColor: '#1D4ED8';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#FFFFFF';
                    row: 0;
                    column: 0;
                    yourself);
                "MAUI Sky BoxView HeightRequest=0 — keep the star column without painting a strip."
                add: (Spacer new
                    height: 0;
                    minLength: 0;
                    row: 0;
                    column: 1;
                    yourself);
                add: (Card new
                    backgroundColor: '#7C5CFF';
                    borderThickness: 0;
                    padding: 0;
                    cornerRadius: 0;
                    row: 1;
                    column: 0;
                    yourself);
                add: (Label new
                    text: 'Leftover space';
                    backgroundColor: '#5B21B6';
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#FFFFFF';
                    row: 1;
                    column: 1;
                    yourself);
                add: (Label new
                    text: 'Span two rows (or more if you want)';
                    padding: 8;
                    backgroundColor: '#0F766E';
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#FFFFFF';
                    row: 0;
                    column: 2;
                    rowSpan: 2;
                    yourself);
                add: (Label new
                    text: 'Span 2 columns';
                    backgroundColor: '#BE123C';
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#FFFFFF';
                    row: 2;
                    column: 0;
                    columnSpan: 2;
                    yourself);
                add: (Label new
                    text: 'Fixed 100x100';
                    backgroundColor: '#BE185D';
                    alignment: #center;
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#FFFFFF';
                    row: 2;
                    column: 2;
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI HorizontalStackLayoutDemoPage.xaml + HorizontalStackLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #HorizontalStackLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

HorizontalStackLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

HorizontalStackLayoutDemoPageApp >> update: msg model: model [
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

HorizontalStackLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #horizontalStackLayoutDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'HorizontalStackLayout';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children in a single horizontal row.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (HorizontalStack new
                spacing: 10;
                alignment: #center;
                verticalAlignment: #center;
                add: (Card new width: 30; height: 30; cornerRadius: 4; padding: 0; borderThickness: 0; backgroundColor: '#F43F5E'; yourself);
                add: (Label new
                    text: 'Red';
                    margin: '0,4';
                    verticalAlignment: #center;
                    fontSize: 20;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                add: (Card new width: 30; height: 30; cornerRadius: 4; padding: 0; borderThickness: 0; backgroundColor: '#16A34A'; yourself);
                add: (Label new
                    text: 'Green';
                    margin: '0,4';
                    verticalAlignment: #center;
                    fontSize: 20;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                add: (Card new width: 30; height: 30; cornerRadius: 4; padding: 0; borderThickness: 0; backgroundColor: '#3B82F6'; yourself);
                add: (Label new
                    text: 'Blue';
                    margin: '0,4';
                    verticalAlignment: #center;
                    fontSize: 20;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ImageButtonDemoPage.xaml + ImageButtonDemoPageViewModel"
SmalltalkMVUApp subclass: #ImageButtonDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ImageButtonDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #imageButtonClickCount -> 0.
        #imageButtonClickStatus -> '0 ImageButton clicks'
    }
]

ImageButtonDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #imageButtonClicked -> [
            | next count status |
            count := model at: #imageButtonClickCount.
            (count == nil) ifTrue: [ count := 0 ].
            count := (count asInteger) + 1.
            status := (count asString) , ' ImageButton click' , (count = 1 ifTrue: [ '' ] ifFalse: [ 's' ]).
            next := model at: #imageButtonClickCount putImmutable: count.
            next at: #imageButtonClickStatus putImmutable: status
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

ImageButtonDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | clickText |
    clickText := model at: #imageButtonClickStatus.
    (clickText == nil) ifTrue: [ clickText := '0 ImageButton clicks' ].
    ^ VerticalStack new
        pageKey: #imageButtonDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'ImageButton'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Initiate a command by tapping an image.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 20;
                verticalAlignment: #center;
                add: (ImageButton new
                    source: 'dotnet_bot.png';
                    height: 160;
                    alignment: #center;
                    onTap: [ dispatch value: #imageButtonClicked ];
                    yourself);
                add: (Label new
                    text: (clickText asString);
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ImageDemoPage.xaml + ImageDemoPageViewModel"
SmalltalkMVUApp subclass: #ImageDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ImageDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ImageDemoPageApp >> update: msg model: model [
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

ImageDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #imageDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'DISPLAY';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Image';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Display an image from a file, a URI, a stream, or an embedded resource.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 0;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Image new
                source: 'https://aka.ms/campus.jpg';
                height: 260;
                aspect: #fill;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI IndicatorViewDemoPage.xaml + IndicatorViewDemoPageViewModel"
SmalltalkMVUApp subclass: #IndicatorViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

IndicatorViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #animals -> ('' mauiAnimals).
        #selectedItem -> ''.
        #indicatorIndex -> 0.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

IndicatorViewDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectCarouselItem -> [
            | name animals names page next dot |
            "Card tap → page, then proportional IndicatorView dot."
            name := (msg at: #value) asString.
            animals := (model at: #animals) ifNil: [ #( ) ].
            names := animals collect: [ :a | (a at: #name) asString ].
            page := names indexOf: name.
            (page < 1) ifTrue: [ page := 1 ].
            page := page - 1.
            dot := self dotForPage: page animals: animals.
            next := model at: #selectedItem putImmutable: name.
            next := next at: #indicatorIndex putImmutable: dot.
            next at: #status putImmutable: ('Selected ' , name)
        ].
        #selectIndicator -> [
            | idx animals page animal next |
            "From carousel scroll (onCarouselPosition) — highlight tracks Offset like a swipe."
            idx := (msg at: #value) asInteger.
            animals := (model at: #animals) ifNil: [ #( ) ].
            (idx < 0) ifTrue: [ idx := 0 ].
            (((model at: #indicatorIndex) ifNil: [ -1 ]) = idx) ifTrue: [ ^ model ].
            page := self pageForDot: idx animals: animals.
            (page < 0) ifTrue: [ ^ model ].
            (page >= (animals size)) ifTrue: [ ^ model ].
            animal := animals at: (page + 1).
            next := model at: #indicatorIndex putImmutable: idx.
            next := next at: #selectedItem putImmutable: ((animal at: #name) asString).
            next at: #status putImmutable: ('Selected ' , ((animal at: #name) asString))
        ].
        #swipeToIndicator -> [
            | idx |
            "Dot tap → Cmd swipe:to: (host scrubs Offset like a finger swipe; scroll reports #selectIndicator)."
            idx := (msg at: #value) asInteger.
            (idx < 0) ifTrue: [ idx := 0 ].
            (((model at: #indicatorIndex) ifNil: [ -1 ]) = idx) ifTrue: [ ^ model ].
            ^ model withCmd: (Cmd swipe: #indicatorCarousel to: idx)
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

IndicatorViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #indicatorViewDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'COLLECTIONS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'IndicatorView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Show the number of items in a CarouselView, and the current position.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (self indicatorCarousel: model dispatch: dispatch);
        add: (self indicatorDots: model dispatch: dispatch);
        yourself
]

"MAUI MaximumVisible — min(count, 12) dots spanning the full carousel."
IndicatorViewDemoPageApp >> visibleDotCount: animals [
    <protocol: 'ui-views'>
    | count max |
    count := animals size.
    max := 12.
    (count < 1) ifTrue: [ ^ 0 ].
    ^ (count > max) ifTrue: [ max ] ifFalse: [ count ]
]

"Page 0 → first dot; last page → last dot; in between, proportional."
IndicatorViewDemoPageApp >> dotForPage: page animals: animals [
    <protocol: 'ui-views'>
    | pages dots |
    pages := animals size.
    dots := self visibleDotCount: animals.
    (pages <= 1) ifTrue: [ ^ 0 ].
    (dots <= 1) ifTrue: [ ^ 0 ].
    (page <= 0) ifTrue: [ ^ 0 ].
    (page >= (pages - 1)) ifTrue: [ ^ dots - 1 ].
    ^ (((page asNumber) * (dots - 1) / (pages - 1)) + 0.5) asInteger
]

"Dot 0 → first page; last dot → last page; tap maps proportionally onto a card."
IndicatorViewDemoPageApp >> pageForDot: dot animals: animals [
    <protocol: 'ui-views'>
    | pages dots |
    pages := animals size.
    dots := self visibleDotCount: animals.
    (pages <= 1) ifTrue: [ ^ 0 ].
    (dots <= 1) ifTrue: [ ^ 0 ].
    (dot <= 0) ifTrue: [ ^ 0 ].
    (dot >= (dots - 1)) ifTrue: [ ^ pages - 1 ].
    ^ (((dot asNumber) * (pages - 1) / (dots - 1)) + 0.5) asInteger
]

"Horizontal pages as direct ScrollView children; Position is the proportional dot."
IndicatorViewDemoPageApp >> indicatorCarousel: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | scroll animals dots |
    animals := (model at: #animals) ifNil: [ #( ) ].
    dots := self visibleDotCount: animals.
    scroll := ScrollView new
        orientation: #horizontal;
        margin: '-20,0';
        height: 440;
        spacing: 12;
        padding: '20,0';
        animationKey: #indicatorCarousel;
        carouselDotCount: dots;
        carouselPosition: (model at: #indicatorIndex);
        onCarouselPosition: [ :idx | dispatch value: #{ #type -> #selectIndicator. #value -> idx } ];
        yourself.
    ^ animals inject: scroll into: [ :sv :item |
        sv add: (CarouselViewDemoPageApp new animalCard: item dispatch: dispatch)
    ]
]

"MAUI IndicatorView — MaximumVisible 12 dots; #indicatorIndex is the highlighted dot."
IndicatorViewDemoPageApp >> indicatorDots: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | animals visible highlight |
    animals := (model at: #animals) ifNil: [ #( ) ].
    visible := self visibleDotCount: animals.
    (visible < 1) ifTrue: [ ^ HorizontalStack new yourself ].
    highlight := (model at: #indicatorIndex) ifNil: [ 0 ].
    (highlight >= visible) ifTrue: [ highlight := visible - 1 ].
    (highlight < 0) ifTrue: [ highlight := 0 ].
    ^ (1 to: visible) inject: (HorizontalStack new
        spacing: 8;
        alignment: #center;
        pageKey: (#indicatorDots , (highlight asString));
        yourself) into: [ :row :i |
        | on |
        on := ((highlight + 1) = i).
        row add: (Card new
            width: 12;
            height: 12;
            cornerRadius: 6;
            padding: 0;
            borderThickness: 0;
            backgroundColor: (on ifTrue: [ '#512BD4' ] ifFalse: [ '#C4B5FD' ]);
            onTap: [ dispatch value: #{ #type -> #swipeToIndicator. #value -> (i - 1) } ];
            yourself)
    ]
]

"Migrated from MAUI LabelDemoPage.xaml + LabelDemoPageViewModel"
SmalltalkMVUApp subclass: #LabelDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

LabelDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

LabelDemoPageApp >> update: msg model: model [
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

LabelDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #labelDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'DISPLAY';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Label';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Display single or multi-line text.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Label new
                text: '.NET Multi-platform App UI (.NET MAUI) is a cross-platform, natively backed UI toolkit that allows developers to easily create user interfaces that can be shared across Android, iOS, macOS, and Windows.';
                margin: '0,4';
                fontSize: 20;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI LineDemoPage.xaml + LineDemoPageViewModel"
SmalltalkMVUApp subclass: #LineDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

LineDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

LineDemoPageApp >> update: msg model: model [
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

LineDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI LineDemoPage: Rose stroke Line X1=40 Y1=0 X2=0 Y2=120, Center in DemoSurface (minHeight 180)."
    ^ VerticalStack new
        pageKey: #lineDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Line';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw a line between two points.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Line new
                x1: 40;
                y1: 0;
                x2: 0;
                y2: 120;
                stroke: '#F43F5E';
                strokeThickness: 4;
                strokeLineCap: #round;
                alignment: #center;
                verticalAlignment: #center;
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
        #searchText -> ''.
        #selectedFilter -> 'All'.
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
        #setSearch -> [
            model at: #searchText putImmutable: ((msg at: #value) asString)
        ].
        #selectFilter -> [
            model at: #selectedFilter putImmutable: ((msg at: #value) asString)
        ].
        #_ -> [ model ]
    }
]

MainPageApp >> catalog [
    <protocol: 'mvu-helpers'>
    ^ #(
            #{ #name -> 'AbsoluteLayout'. #desc -> 'Arrange children by coordinate positions'. #glyph -> ''. #route -> #absoluteLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'Border'. #desc -> 'Draw a border or background around a control'. #glyph -> ''. #route -> #borderDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'ContentView'. #desc -> 'Host a single child'. #glyph -> ''. #route -> #contentViewDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'FlexLayout'. #desc -> 'Arrange children in a stack or a wrapped stack'. #glyph -> ''. #route -> #flexLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'Grid'. #desc -> 'Arrange children in rows and columns'. #glyph -> ''. #route -> #gridDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'HorizontalStackLayout'. #desc -> 'Arrange children in a horizontal stack'. #glyph -> ''. #route -> #horizontalStackLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'RelativeLayout'. #desc -> 'Arrange children relative to each other'. #glyph -> ''. #route -> #relativeLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'ScrollView'. #desc -> 'Scroll content that is too large for the page'. #glyph -> ''. #route -> #scrollViewDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'StackLayout'. #desc -> 'Arrange children in a stack'. #glyph -> ''. #route -> #stackLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'VerticalStackLayout'. #desc -> 'Arrange children in a vertical stack'. #glyph -> ''. #route -> #verticalStackLayoutDemo. #category -> 'Layouts'. #accent -> '#3B82F6' }
            #{ #name -> 'Button'. #desc -> 'Initiate a command'. #glyph -> ''. #route -> #buttonDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'CheckBox'. #desc -> 'Select a Boolean value'. #glyph -> ''. #route -> #checkBox. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'DatePicker'. #desc -> 'Select a date'. #glyph -> ''. #route -> #datePickerDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Editor'. #desc -> 'Edit multiple lines of text'. #glyph -> ''. #route -> #editorDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Entry'. #desc -> 'Edit a single line of text'. #glyph -> ''. #route -> #entryDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'ImageButton'. #desc -> 'Initiate a command with an image'. #glyph -> ''. #route -> #imageButtonDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Picker'. #desc -> 'Select an item from a list'. #glyph -> ''. #route -> #pickerDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'RadioButton'. #desc -> 'Select one option from a set'. #glyph -> ''. #route -> #radioButtonDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'SearchBar'. #desc -> 'Initiate a search'. #glyph -> ''. #route -> #searchBarDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Slider'. #desc -> 'Select a number from a continuous range'. #glyph -> ''. #route -> #sliderDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Stepper'. #desc -> 'Select a number from discrete increments'. #glyph -> ''. #route -> #stepperDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'Switch'. #desc -> 'Toggle a Boolean value'. #glyph -> ''. #route -> #switchDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'TimePicker'. #desc -> 'Select a time'. #glyph -> ''. #route -> #timePickerDemo. #category -> 'Input'. #accent -> '#7C5CFF' }
            #{ #name -> 'ActivityIndicator'. #desc -> 'Show that the app is busy'. #glyph -> ''. #route -> #activityIndicatorDemo. #category -> 'Display'. #accent -> '#0D9488' }
            #{ #name -> 'BoxView'. #desc -> 'Display a colored rectangle'. #glyph -> ''. #route -> #boxViewDemo. #category -> 'Display'. #accent -> '#0D9488' }
            #{ #name -> 'Image'. #desc -> 'Display a bitmap'. #glyph -> ''. #route -> #imageDemo. #category -> 'Display'. #accent -> '#0D9488' }
            #{ #name -> 'Label'. #desc -> 'Display a text string'. #glyph -> ''. #route -> #labelDemo. #category -> 'Display'. #accent -> '#0D9488' }
            #{ #name -> 'ProgressBar'. #desc -> 'Show the progress of a task'. #glyph -> ''. #route -> #progressBarDemo. #category -> 'Display'. #accent -> '#0D9488' }
            #{ #name -> 'CarouselView'. #desc -> 'Present data in a scrollable carousel'. #glyph -> ''. #route -> #carouselViewDemo. #category -> 'Collections'. #accent -> '#EA580C' }
            #{ #name -> 'CollectionView'. #desc -> 'Present a list or grid of data items'. #glyph -> ''. #route -> #collectionViewDemo. #category -> 'Collections'. #accent -> '#EA580C' }
            #{ #name -> 'IndicatorView'. #desc -> 'Show the position in a CarouselView'. #glyph -> ''. #route -> #indicatorViewDemo. #category -> 'Collections'. #accent -> '#EA580C' }
            #{ #name -> 'RefreshView'. #desc -> 'Add pull-to-refresh to scrollable content'. #glyph -> ''. #route -> #refreshViewDemo. #category -> 'Collections'. #accent -> '#EA580C' }
            #{ #name -> 'SwipeView'. #desc -> 'Reveal actions by swiping an item'. #glyph -> ''. #route -> #swipeViewDemo. #category -> 'Collections'. #accent -> '#EA580C' }
            #{ #name -> 'Ellipse'. #desc -> 'Display an ellipse or circle'. #glyph -> ''. #route -> #ellipseDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'GraphicsView'. #desc -> 'Draw 2D graphics on a canvas'. #glyph -> ''. #route -> #graphicsViewDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'Line'. #desc -> 'Display a line'. #glyph -> ''. #route -> #lineDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'Path'. #desc -> 'Display curves and complex shapes'. #glyph -> ''. #route -> #pathDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'Polygon'. #desc -> 'Display a polygon'. #glyph -> ''. #route -> #polygonDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'Polyline'. #desc -> 'Display a series of connected lines'. #glyph -> ''. #route -> #polylineDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'Rectangle'. #desc -> 'Display a rectangle or square'. #glyph -> ''. #route -> #rectangleDemo. #category -> 'Shapes & graphics'. #accent -> '#EC4899' }
            #{ #name -> 'ContentPage'. #desc -> 'Present a single view'. #glyph -> ''. #route -> #contentPageDemo. #category -> 'Pages'. #accent -> '#0284C7' }
            #{ #name -> 'FlyoutPage'. #desc -> 'Present a list and a detail page'. #glyph -> ''. #route -> #flyoutPageDemo. #category -> 'Pages'. #accent -> '#0284C7' }
            #{ #name -> 'NavigationPage'. #desc -> 'Navigate through a stack of pages'. #glyph -> ''. #route -> #navigationPageDemo. #category -> 'Pages'. #accent -> '#0284C7' }
            #{ #name -> 'TabbedPage'. #desc -> 'Present pages with tabs'. #glyph -> ''. #route -> #tabbedPageDemo. #category -> 'Pages'. #accent -> '#0284C7' }
            #{ #name -> 'BlazorWebView'. #desc -> 'Host a Blazor web app in your app'. #glyph -> ''. #route -> #blazorWebViewDemo. #category -> 'Web'. #accent -> '#16A34A' }
            #{ #name -> 'WebView'. #desc -> 'Display a web page'. #glyph -> ''. #route -> #webViewDemo. #category -> 'Web'. #accent -> '#16A34A' }
        )
]

MainPageApp >> filterNames [
    <protocol: 'mvu-helpers'>
    ^ #('All' 'Layouts' 'Input' 'Display' 'Collections' 'Shapes & graphics' 'Pages' 'Web')
]

MainPageApp >> matches: item search: search filter: filter [
    <protocol: 'mvu-helpers'>
    | name desc cat q |
    name := (item at: #name) asString.
    desc := (item at: #desc) asString.
    cat := (item at: #category) asString.
    ((filter = 'All') or: [ cat = filter ]) ifFalse: [ ^ false ].
    q := search asString asLowercase.
    (q size = 0) ifTrue: [ ^ true ].
    ^ ((name asLowercase includesSubstring: q) or: [ desc asLowercase includesSubstring: q ])
]

MainPageApp >> filteredControls: model [
    <protocol: 'mvu-helpers'>
    | search filter |
    search := model at: #searchText.
    (search == nil) ifTrue: [ search := '' ].
    search := search asString.
    filter := model at: #selectedFilter.
    (filter == nil) ifTrue: [ filter := 'All' ].
    filter := filter asString.
    ^ self catalog select: [ :item | self matches: item search: search filter: filter ]
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | items |
    items := self filteredControls: model.
    "fillHeight so the list ScrollView gets a finite viewport (otherwise it grows with
     content and never scrolls — Layouts / long filter lists)."
    ^ DockPanel new
        pageKey: #main;
        fillHeight: true;
        horizontalSpacing: 0;
        verticalSpacing: 0;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: (self hero: model dock: #top);
        add: (self searchChrome: model dispatch: dispatch dock: #top);
        add: (ScrollView new
            add: (VerticalStack new
                spacing: 0;
                add: (self groupRows: items dispatch: dispatch);
                add: (Spacer new height: 24; minLength: 24; yourself);
                yourself);
            yourself);
        yourself
]

MainPageApp >> hero: model dock: side [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        dock: side;
        padding: '20,12,20,0';
        add: (Card new
            padding: 0;
            cornerRadius: 28;
            backgroundBrushStart: '#4521C2';
            backgroundBrushMid: '#6E3FF3';
            backgroundBrushEnd: '#2563EB';
            borderThickness: 0;
            add: (Overlay new
                add: (Card new
                    width: 240;
                    height: 240;
                    cornerRadius: 120;
                    padding: 0;
                    borderThickness: 0;
                    backgroundColor: '#1AFFFFFF';
                    alignment: #end;
                    verticalAlignment: #top;
                    margin: '0,-110,-80,0';
                    yourself);
                add: (Card new
                    width: 160;
                    height: 160;
                    cornerRadius: 80;
                    padding: 0;
                    borderThickness: 0;
                    backgroundColor: '#12FFFFFF';
                    alignment: #start;
                    verticalAlignment: #bottom;
                    margin: '-60,0,0,-90';
                    yourself);
                add: (VerticalStack new
                    spacing: 4;
                    padding: '22,16,18,18';
                    add: (DockPanel new
                        spacing: 14;
                        add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; dock: #right; yourself);
                        add: (Card new
                            padding: '10,4';
                            cornerRadius: 10;
                            backgroundColor: '#26FFFFFF';
                            borderThickness: 0;
                            alignment: #start;
                            verticalAlignment: #center;
                            add: (Label new
                                text: '.NET MAUI';
                                fontSize: 12;
                                fontFamily: 'InterSemiBold';
                                characterSpacing: 0.6;
                                color: '#FFFFFF';
                                yourself);
                            yourself);
                        yourself);
                    add: (Label new
                        text: 'Control Gallery';
                        fontSize: 28;
                        fontFamily: 'InterBold';
                        color: '#FFFFFF';
                        yourself);
                    add: (Label new
                        text: ((self catalog size) asString, ' controls, one focused demo each.');
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '#E6FFFFFF';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

MainPageApp >> searchChrome: model dispatch: dispatch dock: side [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        dock: side;
        padding: '0,14,0,0';
        spacing: 10;
        add: (VerticalStack new
            padding: '20,0,20,0';
            add: (TextField new
                searchBar;
                cornerRadius: 20;
                borderColor: '#E3E0EC';
                borderThickness: 1;
                text: (((model at: #searchText) == nil) ifTrue: [ '' ] ifFalse: [ (model at: #searchText) asString ]);
                placeholder: 'Search controls';
                fontSize: 16;
                fontFamily: 'InterRegular';
                foregroundColor: '#17151F';
                placeholderColor: '#6B6682';
                onChange: [ :val | dispatch value: #{ #type -> #setSearch. #value -> val } ];
                yourself);
            yourself);
        add: (ScrollView new
            orientation: #horizontal;
            horizontalScrollBarVisibility: #never;
            height: 40;
            add: (HorizontalStack new
                spacing: 8;
                padding: '20,0,20,0';
                add: (self filterChips: model dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

MainPageApp >> filterChips: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | selected |
    selected := model at: #selectedFilter.
    (selected == nil) ifTrue: [ selected := 'All' ].
    selected := selected asString.
    ^ self filterNames inject: (HorizontalStack new spacing: 8; yourself) into: [ :row :name |
        | on |
        on := selected = name.
        row add: (Card new
            padding: '16,0';
            height: 36;
            cornerRadius: 18;
            backgroundColor: (on ifTrue: [ '#512BD4' ] ifFalse: [ '#FFFFFF' ]);
            borderColor: (on ifTrue: [ '#512BD4' ] ifFalse: [ '#E3E0EC' ]);
            borderThickness: 1;
            onTap: [ dispatch value: #{ #type -> #selectFilter. #value -> name } ];
            add: (Label new
                text: name;
                fontSize: 14;
                fontFamily: 'InterMedium';
                color: (on ifTrue: [ '#FFFFFF' ] ifFalse: [ '#17151F' ]);
                verticalAlignment: #center;
                yourself);
            yourself)
    ]
]

MainPageApp >> groupRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    | cats |
    (items size = 0) ifTrue: [ ^ self emptyState ].
    cats := #('Layouts' 'Input' 'Display' 'Collections' 'Shapes & graphics' 'Pages' 'Web').
    ^ cats inject: (VerticalStack new spacing: 0; yourself) into: [ :col :cat |
        | group |
        group := items select: [ :item | ((item at: #category) asString) = cat ].
        (group size > 0) ifTrue: [
            col add: (self groupHeader: cat count: (group size)).
            group inject: col into: [ :c :item | c add: (self controlRow: item dispatch: dispatch) ]
        ].
        col
    ]
]

MainPageApp >> emptyState [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        padding: '24,48';
        spacing: 8;
        add: (Label new
            text: '';
            fontSize: 40;
            fontFamily: 'MaterialIcons';
            color: '#6B6682';
            alignment: #center;
            yourself);
        add: (Label new
            text: 'No controls found';
            fontSize: 17;
            fontFamily: 'InterSemiBold';
            color: '#17151F';
            alignment: #center;
            yourself);
        add: (Label new
            text: 'Try a different name or category.';
            fontSize: 13;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            alignment: #center;
            yourself);
        yourself
]

MainPageApp >> groupHeader: name count: count [
    <protocol: 'ui-views'>
    | accent |
    accent := (name = 'Layouts') ifTrue: [ '#3B82F6' ] ifFalse: [
        (name = 'Input') ifTrue: [ '#7C5CFF' ] ifFalse: [
            (name = 'Display') ifTrue: [ '#0D9488' ] ifFalse: [
                (name = 'Collections') ifTrue: [ '#EA580C' ] ifFalse: [
                    (name = 'Shapes & graphics') ifTrue: [ '#EC4899' ] ifFalse: [
                        (name = 'Pages') ifTrue: [ '#0284C7' ] ifFalse: [ '#16A34A' ] ] ] ] ] ].
    ^ DockPanel new
        padding: '24,20,24,8';
        spacing: 10;
        add: (Card new
            width: 8; height: 8; cornerRadius: 4; padding: 0; borderThickness: 0;
            backgroundColor: accent; dock: #left; verticalAlignment: #center; yourself);
        add: (Label new
            text: (count asString);
            fontSize: 13;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            dock: #right;
            verticalAlignment: #center;
            yourself);
        add: (Label new
            text: (name asUppercase);
            fontSize: 13;
            fontFamily: 'InterSemiBold';
            characterSpacing: 1;
            color: '#5B5670';
            verticalAlignment: #center;
            yourself);
        yourself
]

MainPageApp >> controlRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    | route |
    route := item at: #route.
    ^ VerticalStack new
        padding: '20,5';
        add: (Card new
            padding: 14;
            cornerRadius: 18;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            onTap: [ dispatch value: #{ #type -> #openControl. #route -> route } ];
            add: (DockPanel new
                spacing: 14;
                add: (Card new
                    dock: #left;
                    width: 44; height: 44;
                    cornerRadius: 12;
                    padding: 0;
                    borderThickness: 0;
                    backgroundColor: (item at: #accent) asString;
                    add: (Label new
                        text: (item at: #glyph) asString;
                        fontSize: 22;
                        fontFamily: 'MaterialIcons';
                        color: '#FFFFFF';
                        alignment: #center;
                        verticalAlignment: #center;
                        yourself);
                    yourself);
                add: (Label new
                    dock: #right;
                    text: '';
                    fontSize: 22;
                    fontFamily: 'MaterialIcons';
                    color: '#6B6682';
                    verticalAlignment: #center;
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    verticalAlignment: #center;
                    add: (Label new
                        text: (item at: #name) asString;
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '#17151F';
                        yourself);
                    add: (Label new
                        text: (item at: #desc) asString;
                        fontSize: 13;
                        fontFamily: 'InterRegular';
                        color: '#5B5670';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI NavigationPageDemoPage.xaml + NavigationPageDemoPageViewModel"
SmalltalkMVUApp subclass: #NavigationPageDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

NavigationPageDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

NavigationPageDemoPageApp >> update: msg model: model [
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

NavigationPageDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI NavigationPageDemoPage: StyleId + PushAsync → ControlGallery #openControl routes."
    ^ ScrollView new
        pageKey: #navigationPageDemo;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'PAGES';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: 'NavigationPage';
                    fontSize: 28;
                    fontFamily: 'InterBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                add: (Label new
                    text: 'Navigate through a stack of pages. Push a page, then use the back button to return.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 12;
                    add: (Button new
                        text: 'Go to Label demo page';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #openControl. #route -> #labelDemo } ];
                        yourself);
                    add: (Button new
                        text: 'Go to Image demo page';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #openControl. #route -> #imageDemo } ];
                        yourself);
                    add: (Button new
                        text: 'Go to BoxView demo page';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #openControl. #route -> #boxViewDemo } ];
                        yourself);
                    add: (Button new
                        text: 'Go to WebView demo page';
                        padding: '20,12';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                        alignment: #stretch;
                        minimumWidth: 48;
                        onTap: [ dispatch value: #{ #type -> #openControl. #route -> #webViewDemo } ];
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PathDemoPage.xaml + PathDemoPageViewModel"
SmalltalkMVUApp subclass: #PathDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PathDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PathDemoPageApp >> update: msg model: model [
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

PathDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #pathDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Path';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw curves and complex shapes from path geometry.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Path new data: 'M13.9,16.2                         L32,16.2 32,31.9 13.9,30.1Z                         M0,16.2                         L11.9,16.2 11.9,29.9 0,28.6Z                         M11.9,2                         L11.9,14.2 0,14.2 0,3.3Z                         M32,0                         L32,14.2 13.9,14.2 13.9,1.8Z'; stroke: '#3B82F6'; strokeThickness: 2; width: 140; height: 140; width: 140; height: 140; alignment: #center; verticalAlignment: #center; yourself);
            yourself);
        yourself
]

"Migrated from MAUI PickerDemoPage.xaml + PickerDemoPageViewModel"
SmalltalkMVUApp subclass: #PickerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PickerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        "MAUI PickerDemoPage.Items — paint BoxView via Colors field name."
        #colorNames -> #('Aqua' 'Black' 'Blue' 'Fuchsia' 'Gray' 'Green' 'Lime' 'Maroon' 'Navy' 'Olive' 'Purple' 'Red' 'Silver' 'Teal' 'White' 'Yellow').
        #selectedColor -> ''.
        #backgroundColor -> '#948EA8'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PickerDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectColor -> [
            | next name hex |
            name := (msg at: #value) asString.
            hex := ((name colorConverterMetrics) at: #hex).
            (hex == nil) ifTrue: [ hex := '#000000' ].
            next := model at: #selectedColor putImmutable: name.
            next at: #backgroundColor putImmutable: hex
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

PickerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | colors selected paint |
    colors := model at: #colorNames.
    (colors == nil) ifTrue: [
        colors := #('Aqua' 'Black' 'Blue' 'Fuchsia' 'Gray' 'Green' 'Lime' 'Maroon' 'Navy' 'Olive' 'Purple' 'Red' 'Silver' 'Teal' 'White' 'Yellow') ].
    selected := model at: #selectedColor.
    (selected == nil) ifTrue: [ selected := '' ].
    paint := model at: #backgroundColor.
    (paint == nil) ifTrue: [ paint := '#948EA8' ].
    ^ VerticalStack new
        pageKey: #pickerDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Picker'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Select an item from a list. Pick a color to paint the box.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 20;
                add: (Picker new
                    title: 'Color';
                    items: colors;
                    selectedItem: selected;
                    onSelect: [ :item | dispatch value: #{ #type -> #selectColor. #value -> item asString } ];
                    yourself);
                add: (Spacer new
                    cornerRadius: 24;
                    width: 150;
                    height: 150;
                    alignment: #center;
                    minLength: 150;
                    backgroundColor: paint;
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PolygonDemoPage.xaml + PolygonDemoPageViewModel"
SmalltalkMVUApp subclass: #PolygonDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PolygonDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PolygonDemoPageApp >> update: msg model: model [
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

PolygonDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI PolygonDemoPage: Violet fill + Amber stroke 3; Points from XAML; Center in DemoSurface."
    ^ VerticalStack new
        pageKey: #polygonDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Polygon';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw a closed shape from a series of points.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Polygon new
                points: '0 48, 0 144, 96 150, 100 0, 192 0, 192 96, 50 96, 48 192, 150 200, 144 48';
                fill: '#7C5CFF';
                stroke: '#F59E0B';
                strokeThickness: 3;
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI PolylineDemoPage.xaml + PolylineDemoPageViewModel"
SmalltalkMVUApp subclass: #PolylineDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

PolylineDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PolylineDemoPageApp >> update: msg model: model [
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

PolylineDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI PolylineDemoPage: Rose stroke 3 Round join; Aspect Uniform 260x160; Center."
    ^ VerticalStack new
        pageKey: #polylineDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Polyline';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw a series of connected straight lines. Aspect scales the points to fit.';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            cornerRadius: 24;
            minHeight: 180;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Polyline new
                points: '0,0 10,30 15,0 18,60 23,30 35,30 40,0 43,60 48,30 100,30';
                stroke: '#F43F5E';
                strokeThickness: 3;
                strokeLineJoin: #round;
                aspect: #uniform;
                width: 260;
                height: 160;
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ProgressBarDemoPage.xaml + ProgressBarDemoPageViewModel"
SmalltalkMVUApp subclass: #ProgressBarDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ProgressBarDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #progress -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ProgressBarDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #progressTick -> [
            | p next |
            "MAUI ProgressBarDemoPage timer: Progress += 0.01 every 0.1s until 1."
            p := (model at: #progress) ifNil: [ 0 ].
            (p >= 1) ifTrue: [ ^ model ].
            next := p + 0.01.
            (next > 1) ifTrue: [ next := 1 ].
            model at: #progress putImmutable: next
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

ProgressBarDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #progressBarDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'DISPLAY';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'ProgressBar';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Show the progress of a task. This one is advanced by a timer.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                verticalAlignment: #center;
                add: (ProgressBar new
                    progress: (model at: #progress);
                    foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    height: 8;
                    yourself);
                add: (Label new
                    text: (((model at: #progress) asPercent0) , ' complete');
                    margin: '0,4';
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RadioButtonDemoPage.xaml + RadioButtonDemoPageViewModel"
SmalltalkMVUApp subclass: #RadioButtonDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RadioButtonDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #colorChoice -> ''.
        #fruitChoice -> ''.
        #colorStatus -> 'You have chosen:'.
        #fruitStatus -> 'You have chosen:'
    }
]

RadioButtonDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectColorChoice -> [
            | next choice |
            choice := (msg at: #value) asString.
            next := model at: #colorChoice putImmutable: choice.
            next at: #colorStatus putImmutable: ('You have chosen: ' , choice)
        ].
        #selectFruitChoice -> [
            | next choice |
            choice := (msg at: #value) asString.
            next := model at: #fruitChoice putImmutable: choice.
            next at: #fruitStatus putImmutable: ('You have chosen: ' , choice)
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

RadioButtonDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | colorChoice fruitChoice colorStatus fruitStatus |
    colorChoice := model at: #colorChoice.
    (colorChoice == nil) ifTrue: [ colorChoice := '' ].
    fruitChoice := model at: #fruitChoice.
    (fruitChoice == nil) ifTrue: [ fruitChoice := '' ].
    colorStatus := model at: #colorStatus.
    (colorStatus == nil) ifTrue: [ colorStatus := 'You have chosen:' ].
    fruitStatus := model at: #fruitStatus.
    (fruitStatus == nil) ifTrue: [ fruitStatus := 'You have chosen:' ].
    ^ ScrollView new
        pageKey: #radioButtonDemo;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'INPUT';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'RadioButton'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Select one option from a set. RadioButtons with the same GroupName are mutually exclusive.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 2;
                    add: (Label new
                        text: 'What''s your favorite color?';
                        margin: '0,0,0,6';
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (RadioButton new
                        text: 'Red';
                        group: 'colors';
                        isChecked: ((colorChoice asString) = 'Red');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectColorChoice. #value -> 'Red' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Green';
                        group: 'colors';
                        isChecked: ((colorChoice asString) = 'Green');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectColorChoice. #value -> 'Green' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Blue';
                        group: 'colors';
                        isChecked: ((colorChoice asString) = 'Blue');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectColorChoice. #value -> 'Blue' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Other';
                        group: 'colors';
                        isChecked: ((colorChoice asString) = 'Other');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectColorChoice. #value -> 'Other' } ] ];
                        yourself);
                    add: (Label new
                        text: (colorStatus asString);
                        margin: '0,6,0,0';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 2;
                    add: (Label new
                        text: 'What''s your favorite fruit?';
                        margin: '0,0,0,6';
                        fontSize: 17;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (RadioButton new
                        text: 'Apple';
                        group: 'fruits';
                        isChecked: ((fruitChoice asString) = 'Apple');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectFruitChoice. #value -> 'Apple' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Banana';
                        group: 'fruits';
                        isChecked: ((fruitChoice asString) = 'Banana');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectFruitChoice. #value -> 'Banana' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Pineapple';
                        group: 'fruits';
                        isChecked: ((fruitChoice asString) = 'Pineapple');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectFruitChoice. #value -> 'Pineapple' } ] ];
                        yourself);
                    add: (RadioButton new
                        text: 'Other';
                        group: 'fruits';
                        isChecked: ((fruitChoice asString) = 'Other');
                        onChange: [ :on | (on == true) ifTrue: [ dispatch value: #{ #type -> #selectFruitChoice. #value -> 'Other' } ] ];
                        yourself);
                    add: (Label new
                        text: (fruitStatus asString);
                        margin: '0,6,0,0';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RectangleDemoPage.xaml + RectangleDemoPageViewModel"
SmalltalkMVUApp subclass: #RectangleDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RectangleDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RectangleDemoPageApp >> update: msg model: model [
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

RectangleDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #rectangleDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'SHAPES & GRAPHICS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Rectangle';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Draw a rectangle or square, optionally with rounded corners.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 24;
                verticalAlignment: #center;
                add: (Card new width: 150; height: 50; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#7C5CFF'; alignment: #center; yourself);
                add: (Card new width: 150; height: 150; cornerRadius: 24; padding: 0; borderThickness: 4; borderColor: '#F59E0B'; backgroundColor: '#00FFFFFF'; alignment: #center; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RefreshViewDemoPage.xaml + RefreshViewDemoPageViewModel"
SmalltalkMVUApp subclass: #RefreshViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

"Accent palette from Resources/Styles/Colors.xaml (RefreshViewDemoPageViewModel)."
RefreshViewDemoPageApp >> palette [
    <protocol: 'ui-views'>
    ^ #( '#7C5CFF' '#3B82F6' '#0284C7' '#0D9488' '#16A34A' '#F59E0B' '#EA580C' '#F43F5E' '#EC4899' )
]

RefreshViewDemoPageApp >> makeItems: count startingAt: start [
    <protocol: 'ui-views'>
    | palette |
    palette := self palette.
    ^ (1 to: count) inject: #( ) into: [ :items :i |
        items addImmutable: #{
            #name -> ('Item ' , ((start + i - 1) asString)).
            #color -> (palette atRandom)
        }
    ]
]

RefreshViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    | items |
    items := self makeItems: 50 startingAt: 1.
    ^ #{
        #isRefreshing -> false.
        #items -> items.
        #nextItemNumber -> 51.
        #isDarkTheme -> false
    }
]

RefreshViewDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #refresh -> [
            | next |
            "MAUI RefreshCommand → IsRefreshing + 2s delay + AddItems(50)."
            (((model at: #isRefreshing) == true) ifTrue: [ ^ model ]).
            next := model at: #isRefreshing putImmutable: true.
            ^ next withCmd: (Cmd delay: 2000 msg: #{ #type -> #refreshDone })
        ].
        #refreshDone -> [
            | items start added next n |
            items := (model at: #items) ifNil: [ #( ) ].
            start := (model at: #nextItemNumber) ifNil: [ ((items size) + 1) ].
            added := self makeItems: 50 startingAt: start.
            items := added inject: items into: [ :acc :item | acc addImmutable: item ].
            n := start + 50.
            next := model at: #items putImmutable: items.
            next := next at: #nextItemNumber putImmutable: n.
            next at: #isRefreshing putImmutable: false
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next
        ].
        #_ -> [ model ]
    }
]

RefreshViewDemoPageApp >> refreshItemCard: item [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        width: 96;
        spacing: 6;
        margin: 6;
        add: (Card new
            width: 96;
            height: 96;
            cornerRadius: 20;
            padding: 0;
            borderThickness: 0;
            backgroundColor: ((item at: #color) ifNil: [ '#7C5CFF' ]);
            yourself);
        add: (Label new
            text: ((item at: #name) ifNil: [ '' ]) asString;
            fontSize: 13;
            fontFamily: 'InterRegular';
            alignment: #center;
            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
            yourself);
        yourself
]

RefreshViewDemoPageApp >> refreshItemsWrap: model [
    <protocol: 'ui-views'>
    | items |
    items := (model at: #items) ifNil: [ #( ) ].
    ^ items inject: (WrapStack new spacing: 0; yourself) into: [ :row :item |
        row add: (self refreshItemCard: item)
    ]
]

RefreshViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | items count |
    items := (model at: #items) ifNil: [ #( ) ].
    count := items size.
    ^ VerticalStack new
        pageKey: #refreshViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,0';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COLLECTIONS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'RefreshView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Add pull-to-refresh to scrollable content.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 0;
            add: (Label new
                text: ('Pull down to add items. Number of items: ' , (count asString));
                fontSize: 14;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (RefreshView new
            rowWeight: 1;
            isRefreshing: ((model at: #isRefreshing) == true);
            onRefresh: [ dispatch value: #{ #type -> #refresh } ];
            add: (ScrollView new
                padding: '0,0,0,24';
                add: (self refreshItemsWrap: model);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RelativeLayoutDemoPage.xaml + RelativeLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #RelativeLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RelativeLayoutDemoPageApp >> update: msg model: model [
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

RelativeLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #relativeLayoutDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'RelativeLayout';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children relative to each other or to their parent.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            margin: 8;
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (Label new
                text: 'RelativeLayout is a Xamarin.Forms compatibility layout and isn''t recommended for .NET MAUI apps. Use a Grid instead. The original RelativeLayout markup is kept, commented out, in RelativeLayoutDemoPage.xaml.';
                margin: '0,4';
                fontSize: 14;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ScrollViewDemoPage.xaml + ScrollViewDemoPageViewModel"
SmalltalkMVUApp subclass: #ScrollViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ScrollViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ScrollViewDemoPageApp >> update: msg model: model [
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

ScrollViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #scrollViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'ScrollView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Scroll content that is too large to fit on the page.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: '20,0';
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (ScrollView new
                add: (Label new
                    text: 'Sometimes page content fits entirely on the page. That''s very convenient. But on many occasions, the content of the page is much too large for the page, or only becomes available at runtime. 

For cases such as these, the ScrollView provides a solution. Simply set its Content property to your content — in this case a Label but in the general case very likely a Layout derivative with multiple children — and the ScrollView provides scrolling with the distinctive look and touch familiar to the user. 

The ScrollView is also capable of horizontal scrolling, and while that''s usually not as common as vertical scrolling, sometimes it comes in handy. 

Most often, the content of a ScrollView is a StackLayout. Whenever you''re using a StackLayout with a number of items determined only at runtime, you should probably put it in a ScrollView just to be sure your stuff doesn''t go running off the bottom of the screen.';
                    padding: '0,20';
                    margin: '0,4';
                    fontSize: 20;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SearchBarDemoPage.xaml + SearchBarDemoPageViewModel"
SmalltalkMVUApp subclass: #SearchBarDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SearchBarDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #searchQuery -> ''.
        #searchResults -> 'Results appear here. Try searching for Color or Margin.'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SearchBarDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSearchQuery -> [
            model at: #searchQuery putImmutable: (msg at: #value) asString
        ].
        #search -> [
            model at: #searchResults putImmutable: ((model at: #searchQuery) asString searchMauiProperties)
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

SearchBarDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #searchBarDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'INPUT';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'SearchBar';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Initiate a search. Type part of a .NET MAUI property name and press search.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (TextField new
            backgroundColor: #transparent;
            searchBar;
            placeholder: '.NET MAUI property';
            text: (model at: #searchQuery) asString;
            onChange: [ :val | dispatch value: #{ #type -> #setSearchQuery. #value -> val } ];
            onSubmit: [ dispatch value: #search ];
            focusKey: #searchQuery;
            fontSize: 16;
            fontFamily: 'InterRegular';
            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
            rowWeight: 0;
            yourself);
        add: (Card new
            padding: '20,0';
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (ScrollView new
                add: (Label new
                    text: (((model at: #searchResults) == nil) ifTrue: [ 'Results appear here. Try searching for Color or Margin.' ] ifFalse: [ (model at: #searchResults) asString ]);
                    padding: '0,16';
                    margin: '0,4';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SliderDemoPage.xaml + SliderDemoPageViewModel"
SmalltalkMVUApp subclass: #SliderDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SliderDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #value -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SliderDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setValue -> [
            model at: #value putImmutable: (msg at: #value)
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

SliderDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #sliderDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Slider';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Select a number from a continuous range.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                verticalAlignment: #center;
                add: (Slider new
                    value: (model at: #value);
                    min: 0;
                    max: 100;
                    sliderKey: #value;
                    onChange: [ :val | dispatch value: #{ #type -> #setValue. #value -> val } ];
                    foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: ('Slider value is ', ((model at: #value) asFixed1));
                    margin: '0,4';
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI StackLayoutDemoPage.xaml + StackLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #StackLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

StackLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

StackLayoutDemoPageApp >> update: msg model: model [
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

StackLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #stackLayoutDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'StackLayout';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children sequentially, vertically or horizontally.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (VerticalStack new
                equalChildren: true;
                spacing: 8;
                add: (VerticalStack new
                    spacing: 6;
                    rowWeight: 0;
                    add: (Label new
                        text: 'VerticalStackLayout';
                        margin: '0,4';
                        alignment: #start;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'stacks its children';
                        margin: '0,4';
                        alignment: #center;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'vertically.';
                        margin: '0,4';
                        alignment: #end;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'HorizontalOptions controls';
                        margin: '0,4';
                        alignment: #start;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'their cross-axis alignment.';
                        margin: '0,4';
                        alignment: #end;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                add: (Label new
                    text: 'A Grid star row fills the remaining space. Stack layouts arrange children sequentially without expansion options.';
                    margin: '0,4';
                    verticalAlignment: #center;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                   ; rowWeight: 1; yourself);
                add: (HorizontalStack new
                    spacing: 6;
                    rowWeight: 0;
                    add: (Label new
                        text: 'Stacking';
                        margin: '0,4';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'can also be';
                        margin: '0,4';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: 'horizontal.';
                        margin: '0,4';
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI StepperDemoPage.xaml + StepperDemoPageViewModel"
SmalltalkMVUApp subclass: #StepperDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

StepperDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #value -> 0.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

StepperDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setValue -> [
            model at: #value putImmutable: (msg at: #value)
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

StepperDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #stepperDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Stepper';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Select a number from discrete increments.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 16;
                verticalAlignment: #center;
                add: (Stepper new
                    value: (model at: #value);
                    alignment: #center;
                    min: 0;
                    max: 10;
                    increment: 0.1;
                    onChange: [ :val | dispatch value: #{ #type -> #setValue. #value -> val } ];
                    yourself);
                add: (Label new
                    text: ('Stepper value is ', ((model at: #value) asFixed1));
                    margin: '0,4';
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SwipeViewDemoPage.xaml + SwipeViewDemoPage.DeleteCommand"
SmalltalkMVUApp subclass: #SwipeViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SwipeViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #items -> ('' mauiAnimals)
    }
]

SwipeViewDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #deleteAnimal -> [
            | name items next |
            "MAUI DeleteCommand removes the Animal from Animals."
            name := (msg at: #value) asString.
            items := (model at: #items) ifNil: [ #( ) ].
            next := items select: [ :a | (((a at: #name) asString) = name) not ].
            model at: #items putImmutable: next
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

SwipeViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | items |
    items := (model at: #items) ifNil: [ #( ) ].
    ^ VerticalStack new
        pageKey: #swipeViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,0';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COLLECTIONS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'SwipeView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Reveal context actions by swiping an item.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 0;
            add: (Label new
                text: 'Swipe an item to the left to delete it.';
                fontSize: 14;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                spacing: 10;
                add: (self itemRows: items dispatch: dispatch);
                add: (Spacer new height: 24; minLength: 24; yourself);
                yourself);
            yourself);
        yourself
]

SwipeViewDemoPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 10; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

"MAUI SwipeView + Card row: icon tile, name, location; swipe left → DeepRose Delete."
SwipeViewDemoPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    | name |
    name := (item at: #name) asString.
    ^ SwipeView new
        rightItems: (Button new
            text: 'Delete';
            width: 88;
            backgroundColor: '#BE123C';
            foregroundColor: '#FFFFFF';
            fontFamily: 'InterSemiBold';
            onTap: [ dispatch value: #{ #type -> #deleteAnimal. #value -> name } ];
            yourself);
        add: (Card new
            padding: 12;
            cornerRadius: 18;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (DockPanel new
                spacing: 14;
                add: (Card new
                    width: 56;
                    height: 56;
                    dock: #left;
                    padding: 0;
                    cornerRadius: 14;
                    borderThickness: 0;
                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#24222F}';
                    add: (Image new
                        source: ((item at: #image) ifNil: [ '' ]) asString;
                        width: 40;
                        height: 40;
                        alignment: #center;
                        horizontalAlignment: #center;
                        verticalAlignment: #center;
                        yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    verticalAlignment: #center;
                    add: (Label new
                        text: name;
                        fontSize: 15;
                        fontFamily: 'InterSemiBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: ((item at: #location) ifNil: [ '' ]) asString;
                        fontSize: 12;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SwitchDemoPage.xaml + SwitchDemoPageViewModel"
SmalltalkMVUApp subclass: #SwitchDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SwitchDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isToggled -> false.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SwitchDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsToggled -> [
            model at: #isToggled putImmutable: ((msg at: #value) == true)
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

SwitchDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #switchDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'Switch';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Toggle a Boolean value on or off.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 12;
                verticalAlignment: #center;
                add: (Switch new
                    isOn: (model at: #isToggled);
                    alignment: #center;
                    onChange: [ :val | dispatch value: #{ #type -> #setIsToggled. #value -> val } ];
                    foregroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new
                    text: (((model at: #isToggled) == true) ifTrue: [ 'Switch is now True' ] ifFalse: [ 'Switch is now False' ]);
                    margin: '0,4';
                    alignment: #center;
                    fontSize: 18;
                    fontFamily: 'InterSemiBold';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TabbedPageDemoPage.xaml + TabbedPageDemoPageViewModel"
SmalltalkMVUApp subclass: #TabbedPageDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    "Standalone entry; ControlGallery seeds via seedTabbedModel: on #openControl."
    ^ self seedTabbedModel: #{ }
]

TabbedPageDemoPageApp >> seedTabbedModel: model [
    <protocol: 'mvu-helpers'>
    | tabs first next |
    "MAUI TabbedPageDemo ItemsSource: Red, Green, Blue, Yellow — select first tab."
    tabs := '' mauiTabbedNamedColors.
    first := tabs at: 1.
    next := model at: #tabbedTabs putImmutable: tabs.
    next := next at: #tabbedColorName putImmutable: (first at: #name).
    next := next at: #tabbedColor putImmutable: (first at: #hex).
    next := next at: #tabbedRed putImmutable: (first at: #red).
    next := next at: #tabbedGreen putImmutable: (first at: #green).
    next := next at: #tabbedBlue putImmutable: (first at: #blue).
    next := next at: #tabbedHue putImmutable: (first at: #hue).
    next := next at: #tabbedSaturation putImmutable: (first at: #saturation).
    next := next at: #tabbedLuminosity putImmutable: (first at: #luminosity).
    next := next at: #tabbedIndex putImmutable: 1.
    ^ next at: #tabbedNav putImmutable: #none
]

TabbedPageDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectTab -> [
            | item next name tabs idx oldIdx nav animated |
            item := msg at: #value.
            (item == nil) ifTrue: [ ^ model ].
            name := (item at: #name) asString.
            tabs := (model at: #tabbedTabs) ifNil: [ '' mauiTabbedNamedColors ].
            idx := (1 to: (tabs size)) inject: 1 into: [ :found :i |
                ((((tabs at: i) at: #name) asString) = name) ifTrue: [ i ] ifFalse: [ found ]
            ].
            oldIdx := ((model at: #tabbedIndex) ifNil: [ 1 ]).
            nav := (idx > oldIdx) ifTrue: [ #push ] ifFalse: [ #pop ].
            next := model at: #tabbedColorName putImmutable: name.
            next := next at: #tabbedColor putImmutable: (item at: #hex).
            next := next at: #tabbedRed putImmutable: (item at: #red).
            next := next at: #tabbedGreen putImmutable: (item at: #green).
            next := next at: #tabbedBlue putImmutable: (item at: #blue).
            next := next at: #tabbedHue putImmutable: (item at: #hue).
            next := next at: #tabbedSaturation putImmutable: (item at: #saturation).
            next := next at: #tabbedLuminosity putImmutable: (item at: #luminosity).
            next := next at: #tabbedIndex putImmutable: idx.
            next := next at: #tabbedNav putImmutable: nav.
            animated := next withCmd: (Cmd animate: #tabbedBody).
            ^ animated
        ].
        "Standalone entry has no stack; ControlGalleryApp handles #pop when embedded."
        #pop -> [ model ].
        #_ -> [ model ]
    }
]

TabbedPageDemoPageApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI NavigationPage chrome: back chevron + centered TabbedPage title."
    ^ DockPanel new
        horizontalSpacing: 0;
        verticalSpacing: 0;
        padding: '8,4,8,4';
        backgroundColor: '#F6F5FA';
        add: (Card new
            dock: #left;
            width: 36;
            height: 36;
            cornerRadius: 18;
            padding: 0;
            borderThickness: 0;
            backgroundColor: '#EFEDF6';
            onTap: [ dispatch value: #pop ];
            add: (Label new
                text: '‹';
                fontSize: 28;
                color: '#17151F';
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        add: (Card new width: 36; height: 36; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: (Label new
            text: 'TabbedPage';
            fontSize: 17;
            fontFamily: 'InterSemiBold';
            color: '#17151F';
            alignment: #center;
            yourself);
        yourself
]

TabbedPageDemoPageApp >> tabBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "HOST_PARITY: TabBarSelectionSlide — dock #bottom under fillHeight; Live slides the pill."
    ^ TabBar new
        items: ((model at: #tabbedTabs) ifNil: [ '' mauiTabbedNamedColors ]);
        selectedItem: (((model at: #tabbedColorName) ifNil: [ 'Red' ]) asString);
        selectedColor: '#512BD4';
        unselectedColor: '#6B6682';
        onSelect: [ :item | dispatch value: #{ #type -> #selectTab. #value -> item } ];
        yourself
]

TabbedPageDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    "MAUI TabbedPage: nav back + title, fillHeight pins TabBar to the bottom; host slides the pill."
    ^ DockPanel new
        pageKey: #tabbedPageDemo;
        fillHeight: true;
        horizontalSpacing: 0;
        verticalSpacing: 0;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
        add: ((self tabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self pageBody: model);
        yourself
]

TabbedPageDemoPageApp >> pageBody: model [
    <protocol: 'ui-views'>
    | nav anim |
    nav := ((model at: #tabbedNav) ifNil: [ #none ]) asString.
    anim := (nav = 'push')
        ifTrue: [ Anim slideInFromRight ]
        ifFalse: [
            (nav = 'pop')
                ifTrue: [ Anim slideInFromLeft ]
                ifFalse: [ nil ]
        ].
    ^ ScrollView new
        backgroundColor: '#F6F5FA';
        animationKey: #tabbedBody;
        animate: anim;
        add: (VerticalStack new
            spacing: 24;
            padding: '20,24';
            add: (Card new
                cornerRadius: 32;
                width: 160;
                height: 160;
                alignment: #center;
                borderThickness: 0;
                backgroundColor: ((model at: #tabbedColor) ifNil: [ '#FF0000' ]);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 16;
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'RGB'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                        add: (Label new text: ('R = ', (((model at: #tabbedRed) ifNil: [ 1 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        add: (Label new text: ('G = ', (((model at: #tabbedGreen) ifNil: [ 0 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        add: (Label new text: ('B = ', (((model at: #tabbedBlue) ifNil: [ 0 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 6;
                        add: (Label new text: 'HSL'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                        add: (Label new text: ('Hue = ', (((model at: #tabbedHue) ifNil: [ 0 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        add: (Label new text: ('Saturation = ', (((model at: #tabbedSaturation) ifNil: [ 1 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        add: (Label new text: ('Luminosity = ', (((model at: #tabbedLuminosity) ifNil: [ 0.5 ]) asFixed2)); fontSize: 16; color: '#17151F'; yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TimePickerDemoPage.xaml + TimePickerDemoPageViewModel"
SmalltalkMVUApp subclass: #TimePickerDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TimePickerDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #selectedTime -> '12:00:00 AM'.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TimePickerDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setSelectedTime -> [
            model at: #selectedTime putImmutable: ((msg at: #value) asString)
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

TimePickerDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #timePickerDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'INPUT';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'TimePicker';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Select a time.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 8;
                verticalAlignment: #center;
                add: (Label new
                    text: 'Time';
                    margin: '0,4';
                    fontSize: 13;
                    fontFamily: 'InterRegular';
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                add: (TimePicker new
                    value: (((model at: #selectedTime) == nil) ifTrue: [ '12:00:00 AM' ] ifFalse: [ (model at: #selectedTime) asString ]);
                    format: 'T';
                    onChange: [ :val | dispatch value: #{ #type -> #setSelectedTime. #value -> val asString } ];
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI VerticalStackLayoutDemoPage.xaml + VerticalStackLayoutDemoPageViewModel"
SmalltalkMVUApp subclass: #VerticalStackLayoutDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

VerticalStackLayoutDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

VerticalStackLayoutDemoPageApp >> update: msg model: model [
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

VerticalStackLayoutDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #verticalStackLayoutDemo;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            add: (Label new
                text: 'LAYOUTS';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'VerticalStackLayout';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Arrange children in a single vertical column.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 20;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            add: (VerticalStack new
                spacing: 10;
                add: (Label new
                    text: 'PRIMARY COLORS';
                    margin: '0,4';
                    fontSize: 13;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1;
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#F43F5E'; yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#F59E0B'; yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#3B82F6'; yourself);
                add: (Label new
                    text: 'SECONDARY COLORS';
                    margin: '0,10,0,0';
                    fontSize: 13;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1;
                    color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                    yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#16A34A'; yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#EA580C'; yourself);
                add: (Card new height: 30; cornerRadius: 0; padding: 0; borderThickness: 0; backgroundColor: '#7C5CFF'; yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI WebViewDemoPage.xaml + WebViewDemoPageViewModel"
SmalltalkMVUApp subclass: #WebViewDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

WebViewDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WebViewDemoPageApp >> update: msg model: model [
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

WebViewDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #webViewDemo;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'WEB';
                margin: '0,4';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new
                text: 'WebView';
                margin: '0,4';
                fontSize: 28;
                fontFamily: 'InterBold';
                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                yourself);
            add: (Label new
                text: 'Display web pages and HTML content.';
                margin: '0,4';
                fontSize: 16;
                fontFamily: 'InterRegular';
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            yourself);
        add: (Card new
            padding: 0;
            margin: 8;
            cornerRadius: 24;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 1;
            add: (WebView new
                source: 'https://www.microsoft.com';
                yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — ControlGalleryApp."
SmalltalkMVUApp subclass: #ControlGalleryApp
    instanceVariableNames: ''
    classVariableNames: ''.

ControlGalleryApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #stack -> (#( ) addImmutable: #main).
        #navTransition -> #none.
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #isChecked -> false.
        #selectedDate -> ('' todayDateString).
        #selectedTime -> '12:00:00 AM'.
        #indicatorIndex -> 0.
        #absTicks -> 0.
        #absOffset -> 0.0.
        #clickCount -> 0.
        #clickStatus -> '0 button clicks'.
        #imageButtonClickCount -> 0.
        #imageButtonClickStatus -> '0 ImageButton clicks'.
        #colorNames -> #('Aqua' 'Black' 'Blue' 'Fuchsia' 'Gray' 'Green' 'Lime' 'Maroon' 'Navy' 'Olive' 'Purple' 'Red' 'Silver' 'Teal' 'White' 'Yellow').
        #selectedColor -> ''.
        #backgroundColor -> '#948EA8'.
        #colorChoice -> ''.
        #fruitChoice -> ''.
        #colorStatus -> 'You have chosen:'.
        #fruitStatus -> 'You have chosen:'.
        #value -> 0.
        #isToggled -> false.
        #isRunning -> true.
        #progress -> 0.
        #animals -> ('' mauiAnimals).
        #items -> ('' mauiAnimals).
        #selectedItem -> ''.
        #searchQuery -> ''.
        #searchResults -> 'Results appear here. Try searching for Color or Margin.'
    }
]

ControlGalleryApp >> subscriptions: model [
    <protocol: 'mvu-lifecycle'>
    | stack page |
    stack := model at: #stack.
    page := stack at: (stack size).
    ((page asString) = 'absoluteLayoutDemo') ifTrue: [
        ^ Sub key: #absLayout every: 33 dispatch: #absTick
    ].
    ((page asString) = 'progressBarDemo') ifTrue: [
        ^ Sub key: #progressBar every: 100 dispatch: #progressTick
    ].
    ^ Sub none
]

ControlGalleryApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType stack page next route app |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    stack := model at: #stack.
    page := stack at: (stack size).
    ^ msgType match: #{
        #openControl -> [
            route := msg at: #route.
            (route == nil) ifTrue: [ ^ model ].
            next := model at: #stack putImmutable: (stack addImmutable: route).
            "MAUI ProgressBarDemo OnAppearing starts a fresh timer from 0."
            (((route asString) = 'progressBarDemo') ifTrue: [
                next := next at: #progress putImmutable: 0
            ]).
            "RefreshViewDemo seeds 50 color cards (shared #items was mauiAnimals)."
            next := ((route asString) = 'refreshViewDemo')
                ifTrue: [
                    | seeded |
                    seeded := next at: #isRefreshing putImmutable: false.
                    seeded := seeded at: #items putImmutable: (RefreshViewDemoPageApp new makeItems: 50 startingAt: 1).
                    seeded at: #nextItemNumber putImmutable: 51
                ]
                ifFalse: [ next ].
            "SwipeView / CollectionView need animal rows after RefreshView overwrote #items."
            next := ((route asString) = 'swipeViewDemo')
                ifTrue: [ next at: #items putImmutable: ('' mauiAnimals) ]
                ifFalse: [ next ].
            "FlyoutPage NamedColor list — dedicated #namedColors (never shared #items)."
            next := ((route asString) = 'flyoutPageDemo')
                ifTrue: [ MigratedFlyoutApp new seedFlyoutModel: next ]
                ifFalse: [ next ].
            "TabbedPage NamedColor tabs — Red/Green/Blue/Yellow."
            next := ((route asString) = 'tabbedPageDemo')
                ifTrue: [ TabbedPageDemoPageApp new seedTabbedModel: next ]
                ifFalse: [ next ].
            NavStackChrome withNav: #push model: next
        ].
        #setSearch -> [
            model at: #searchText putImmutable: ((msg at: #value) asString)
        ].
        #selectFilter -> [
            model at: #selectedFilter putImmutable: ((msg at: #value) asString)
        ].
        #pop -> [
            (stack size > 1)
                ifTrue: [
                    NavStackChrome withNav: #pop model: (model at: #stack putImmutable: (stack removeAtImmutable: (stack size)))
                ]
                ifFalse: [ model ]
        ].
        #setSelectedTime -> [
            model at: #selectedTime putImmutable: ((msg at: #value) asString)
        ].
        #_ -> [
            app := self pageAppFor: page.
            (app == nil) ifTrue: [ ^ model ].
            app update: msg model: model
        ]
    }
]

ControlGalleryApp >> pageAppFor: page [
    <protocol: 'mvu-helpers'>
    ^ (page asString) match: #{
        #absoluteLayoutDemo -> [ AbsoluteLayoutDemoPageApp new ].
        #activityIndicatorDemo -> [ ActivityIndicatorDemoPageApp new ].
        #blazorWebViewDemo -> [ BlazorWebViewDemoPageApp new ].
        #borderDemo -> [ BorderDemoPageApp new ].
        #boxViewDemo -> [ BoxViewDemoPageApp new ].
        #buttonDemo -> [ ButtonDemoPageApp new ].
        #carouselViewDemo -> [ CarouselViewDemoPageApp new ].
        #checkBox -> [ CheckBoxPageApp new ].
        #collectionViewDemo -> [ CollectionViewDemoPageApp new ].
        #contentPageDemo -> [ ContentPageDemoPageApp new ].
        #contentViewDemo -> [ ContentViewDemoPageApp new ].
        #datePickerDemo -> [ DatePickerDemoPageApp new ].
        #editorDemo -> [ EditorDemoPageApp new ].
        #ellipseDemo -> [ EllipseDemoPageApp new ].
        #entryDemo -> [ EntryDemoPageApp new ].
        #flexLayoutDemo -> [ FlexLayoutDemoPageApp new ].
        #flyoutPageDemo -> [ MigratedFlyoutApp new ].
        #graphicsViewDemo -> [ GraphicsViewDemoPageApp new ].
        #gridDemo -> [ GridDemoPageApp new ].
        #horizontalStackLayoutDemo -> [ HorizontalStackLayoutDemoPageApp new ].
        #imageButtonDemo -> [ ImageButtonDemoPageApp new ].
        #imageDemo -> [ ImageDemoPageApp new ].
        #indicatorViewDemo -> [ IndicatorViewDemoPageApp new ].
        #labelDemo -> [ LabelDemoPageApp new ].
        #lineDemo -> [ LineDemoPageApp new ].
        #main -> [ MainPageApp new ].
        #navigationPageDemo -> [ NavigationPageDemoPageApp new ].
        #pathDemo -> [ PathDemoPageApp new ].
        #pickerDemo -> [ PickerDemoPageApp new ].
        #polygonDemo -> [ PolygonDemoPageApp new ].
        #polylineDemo -> [ PolylineDemoPageApp new ].
        #progressBarDemo -> [ ProgressBarDemoPageApp new ].
        #radioButtonDemo -> [ RadioButtonDemoPageApp new ].
        #rectangleDemo -> [ RectangleDemoPageApp new ].
        #refreshViewDemo -> [ RefreshViewDemoPageApp new ].
        #relativeLayoutDemo -> [ RelativeLayoutDemoPageApp new ].
        #scrollViewDemo -> [ ScrollViewDemoPageApp new ].
        #searchBarDemo -> [ SearchBarDemoPageApp new ].
        #sliderDemo -> [ SliderDemoPageApp new ].
        #stackLayoutDemo -> [ StackLayoutDemoPageApp new ].
        #stepperDemo -> [ StepperDemoPageApp new ].
        #swipeViewDemo -> [ SwipeViewDemoPageApp new ].
        #switchDemo -> [ SwitchDemoPageApp new ].
        #tabbedPageDemo -> [ TabbedPageDemoPageApp new ].
        #timePickerDemo -> [ TimePickerDemoPageApp new ].
        #verticalStackLayoutDemo -> [ VerticalStackLayoutDemoPageApp new ].
        #webViewDemo -> [ WebViewDemoPageApp new ].
        #_ -> [ nil ]
    }
]

ControlGalleryApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body app |
    stack := model at: #stack.
    page := stack at: (stack size).
    app := self pageAppFor: page.
    body := (app == nil)
        ifTrue: [ Label new text: 'Missing page'; yourself ]
        ifFalse: [ app view: model dispatch: dispatch ].
    "Root must fillHeight: StackPanel content-sizes children so ScrollView / Grid * never scroll or expand."
    ((page asString) = 'main') ifTrue: [
        ^ DockPanel new
            pageKey: page;
            fillHeight: true;
            horizontalSpacing: 0;
            verticalSpacing: 0;
            backgroundColor: '#F6F5FA';
            userAppTheme: #light;
            add: (NavStackChrome applyToScroll: body model: model);
            yourself
    ].
    "TabbedPage: pin TabBar on the shell (below nav) so it stays viewport-bottom under fillHeight.
     Nested page DockPanel alone can content-size and leave the bar mid-scroll."
    ((page asString) = 'tabbedPageDemo') ifTrue: [
        | tabApp |
        tabApp := TabbedPageDemoPageApp new.
        ^ DockPanel new
            pageKey: page;
            fillHeight: true;
            horizontalSpacing: 0;
            verticalSpacing: 0;
            backgroundColor: '#F6F5FA';
            userAppTheme: #light;
            add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
            add: ((tabApp tabBar: model dispatch: dispatch) dock: #bottom; yourself);
            add: (NavStackChrome applyToScroll: (tabApp pageBody: model) model: model);
            yourself
    ].
    "MAUI ContentPage: nav Auto, body *. StackPanel would content-size the body and
     collapse Grid star rows (ControlGallery Grid leftover space)."
    ^ DockPanel new
        pageKey: page;
        fillHeight: true;
        horizontalSpacing: 0;
        verticalSpacing: 0;
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self navBar: model dispatch: dispatch) dock: #top; yourself);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

ControlGalleryApp >> navBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page title |
    stack := model at: #stack.
    page := stack at: (stack size).
    title := Label new
        text: (self pageTitle: page);
        fontSize: 17;
        fontFamily: 'InterSemiBold';
        color: '#17151F';
        alignment: #center;
        yourself.
    ^ DockPanel new
        horizontalSpacing: 0;
        verticalSpacing: 0;
        padding: '8,4,8,4';
        backgroundColor: '#F6F5FA';
        add: (Card new
            dock: #left;
            width: 36;
            height: 36;
            cornerRadius: 18;
            padding: 0;
            borderThickness: 0;
            backgroundColor: '#EFEDF6';
            onTap: [ dispatch value: #pop ];
            add: (Label new
                text: '‹';
                fontSize: 28;
                color: '#17151F';
                alignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        add: (Card new width: 36; height: 36; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: title;
        yourself
]

ControlGalleryApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'absoluteLayoutDemo') ifTrue: [ ^ 'AbsoluteLayout' ].
    (name = 'activityIndicatorDemo') ifTrue: [ ^ 'ActivityIndicator' ].
    (name = 'blazorWebViewDemo') ifTrue: [ ^ 'BlazorWebView' ].
    (name = 'borderDemo') ifTrue: [ ^ 'Border' ].
    (name = 'boxViewDemo') ifTrue: [ ^ 'BoxView' ].
    (name = 'buttonDemo') ifTrue: [ ^ 'Button' ].
    (name = 'carouselViewDemo') ifTrue: [ ^ 'CarouselView' ].
    (name = 'checkBox') ifTrue: [ ^ 'CheckBox' ].
    (name = 'collectionViewDemo') ifTrue: [ ^ 'CollectionView' ].
    (name = 'contentPageDemo') ifTrue: [ ^ 'ContentPage' ].
    (name = 'contentViewDemo') ifTrue: [ ^ 'ContentView' ].
    (name = 'datePickerDemo') ifTrue: [ ^ 'DatePicker' ].
    (name = 'editorDemo') ifTrue: [ ^ 'Editor' ].
    (name = 'ellipseDemo') ifTrue: [ ^ 'Ellipse' ].
    (name = 'entryDemo') ifTrue: [ ^ 'Entry' ].
    (name = 'flexLayoutDemo') ifTrue: [ ^ 'FlexLayout' ].
    (name = 'flyoutPageDemo') ifTrue: [ ^ 'FlyoutPage' ].
    (name = 'graphicsViewDemo') ifTrue: [ ^ 'GraphicsView' ].
    (name = 'gridDemo') ifTrue: [ ^ 'Grid' ].
    (name = 'horizontalStackLayoutDemo') ifTrue: [ ^ 'HorizontalStackLayout' ].
    (name = 'imageButtonDemo') ifTrue: [ ^ 'ImageButton' ].
    (name = 'imageDemo') ifTrue: [ ^ 'Image' ].
    (name = 'indicatorViewDemo') ifTrue: [ ^ 'IndicatorView' ].
    (name = 'labelDemo') ifTrue: [ ^ 'Label' ].
    (name = 'lineDemo') ifTrue: [ ^ 'Line' ].
    (name = 'main') ifTrue: [ ^ 'Control Gallery' ].
    (name = 'navigationPageDemo') ifTrue: [ ^ 'NavigationPage' ].
    (name = 'pathDemo') ifTrue: [ ^ 'Path' ].
    (name = 'pickerDemo') ifTrue: [ ^ 'Picker' ].
    (name = 'polygonDemo') ifTrue: [ ^ 'Polygon' ].
    (name = 'polylineDemo') ifTrue: [ ^ 'Polyline' ].
    (name = 'progressBarDemo') ifTrue: [ ^ 'ProgressBar' ].
    (name = 'radioButtonDemo') ifTrue: [ ^ 'RadioButton' ].
    (name = 'rectangleDemo') ifTrue: [ ^ 'Rectangle' ].
    (name = 'refreshViewDemo') ifTrue: [ ^ 'RefreshView' ].
    (name = 'relativeLayoutDemo') ifTrue: [ ^ 'RelativeLayout' ].
    (name = 'scrollViewDemo') ifTrue: [ ^ 'ScrollView' ].
    (name = 'searchBarDemo') ifTrue: [ ^ 'SearchBar' ].
    (name = 'sliderDemo') ifTrue: [ ^ 'Slider' ].
    (name = 'stackLayoutDemo') ifTrue: [ ^ 'StackLayout' ].
    (name = 'stepperDemo') ifTrue: [ ^ 'Stepper' ].
    (name = 'swipeViewDemo') ifTrue: [ ^ 'SwipeView' ].
    (name = 'switchDemo') ifTrue: [ ^ 'Switch' ].
    (name = 'tabbedPageDemo') ifTrue: [ ^ 'TabbedPage' ].
    (name = 'timePickerDemo') ifTrue: [ ^ 'TimePicker' ].
    (name = 'verticalStackLayoutDemo') ifTrue: [ ^ 'VerticalStackLayout' ].
    (name = 'webViewDemo') ifTrue: [ ^ 'WebView' ].
    ^ name
]
