"Brushes demos — solid, linear, radial, CSS, and runtime updates."
SmalltalkMVUApp subclass: #BrushesDemosApp
    instanceVariableNames: ''
    classVariableNames: ''.

BrushesDemosApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #route -> #menu.
        #navTransition -> #none.
        #tick -> 0.
        #solidA -> '#7C5CFF'.
        #gradA -> '#0D9488'.
        #gradB -> '#3B82F6'.
        #isDarkTheme -> false
    }
]

BrushesDemosApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next route tick palette a b |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #openSolid -> [ NavStackChrome withNav: #push model: (model at: #route putImmutable: #solid) ].
        #openAllSolid -> [ NavStackChrome withNav: #push model: (model at: #route putImmutable: #allSolid) ].
        #openLinear -> [ NavStackChrome withNav: #push model: (model at: #route putImmutable: #linear) ].
        #openRadial -> [ NavStackChrome withNav: #push model: (model at: #route putImmutable: #radial) ].
        #openCss -> [ NavStackChrome withNav: #push model: (model at: #route putImmutable: #css) ].
        #openUpdate -> [
            next := model at: #route putImmutable: #update.
            next := next at: #navTransition putImmutable: #push.
            next withCmd: (Cmd batch: #(
                (Cmd animate: #navPage)
                (Cmd delay: 1000 msg: #tickBrushes)
            ))
        ].
        #pop -> [ NavStackChrome withNav: #pop model: (model at: #route putImmutable: #menu) ].
        #tickBrushes -> [
            tick := (model at: #tick) + 1.
            (tick > 10)
                ifTrue: [
                    next := model at: #tick putImmutable: 1.
                    a := self colorForTick: 1.
                    b := self colorForTick: 2.
                    next := next at: #solidA putImmutable: a.
                    next := next at: #gradA putImmutable: a.
                    next := next at: #gradB putImmutable: b.
                    next withCmd: (Cmd delay: 1000 msg: #tickBrushes)
                ]
                ifFalse: [
                    next := model at: #tick putImmutable: tick.
                    a := self colorForTick: tick.
                    b := self colorForTick: (tick + 1).
                    next := next at: #solidA putImmutable: a.
                    next := next at: #gradA putImmutable: a.
                    next := next at: #gradB putImmutable: b.
                    next withCmd: (Cmd delay: 1000 msg: #tickBrushes)
                ]
        ].
        #_ -> [ model ]
    }
]

BrushesDemosApp >> colorForTick: i [
    <protocol: 'helpers'>
    | n |
    n := i.
    (n > 10) ifTrue: [ n := 1 ].
    (n = 1) ifTrue: [ ^ '#7C5CFF' ].
    (n = 2) ifTrue: [ ^ '#F59E0B' ].
    (n = 3) ifTrue: [ ^ '#16A34A' ].
    (n = 4) ifTrue: [ ^ '#3B82F6' ].
    (n = 5) ifTrue: [ ^ '#F43F5E' ].
    (n = 6) ifTrue: [ ^ '#0D9488' ].
    (n = 7) ifTrue: [ ^ '#EC4899' ].
    (n = 8) ifTrue: [ ^ '#EA580C' ].
    (n = 9) ifTrue: [ ^ '#1D4ED8' ].
    ^ '#A893FF'
]

BrushesDemosApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route body |
    route := (model at: #route) asString.
    body := route match: #{
        #solid -> [ self solidBody ].
        #allSolid -> [ self allSolidBody ].
        #linear -> [ self linearBody ].
        #radial -> [ self radialBody ].
        #css -> [ self cssBody ].
        #update -> [ self updateBody: model ].
        #_ -> [ self menuBody: model dispatch: dispatch ]
    }.
    ^ DockPanel new
        pageKey: (model at: #route);
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self chromeFor: model dispatch: dispatch) dock: #top; yourself);
        add: (NavStackChrome applyToScroll: body model: model);
        yourself
]

BrushesDemosApp >> chromeFor: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route title |
    route := (model at: #route) asString.
    (route = 'menu') ifTrue: [
        ^ Card new height: 0; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; yourself
    ].
    title := self titleFor: route.
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        padding: '8,8,8,4';
        add: (Label new text: '‹'; fontSize: 32; color: '#17151F'; width: 44; alignment: #center; dock: #left; onTap: [ dispatch value: #pop ]; yourself);
        add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
        yourself
]

BrushesDemosApp >> titleFor: route [
    <protocol: 'helpers'>
    (route = 'solid') ifTrue: [ ^ 'SolidColorBrush' ].
    (route = 'allSolid') ifTrue: [ ^ 'All solid color brushes' ].
    (route = 'linear') ifTrue: [ ^ 'LinearGradientBrush' ].
    (route = 'radial') ifTrue: [ ^ 'RadialGradientBrush' ].
    (route = 'css') ifTrue: [ ^ 'CSS gradients' ].
    (route = 'update') ifTrue: [ ^ 'Update brushes' ].
    ^ 'Brushes'
]

BrushesDemosApp >> menuBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '0,12,0,24';
            add: (VerticalStack new
                padding: '20,0';
                add: (Card new
                    padding: 0;
                    cornerRadius: 28;
                    backgroundBrushStart: '#4521C2';
                    backgroundBrushEnd: '#2563EB';
                    borderThickness: 0;
                    add: (VerticalStack new
                        padding: '22,16,18,18';
                        spacing: 4;
                        add: (DockPanel new
                            add: (Image new source: 'dotnet_bot.png'; height: 64; aspectFit; dock: #right; yourself);
                            add: (Card new
                                padding: '10,4';
                                cornerRadius: 10;
                                backgroundColor: '#26FFFFFF';
                                borderThickness: 0;
                                alignment: #start;
                                add: (Label new text: '.NET MAUI'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 0.6; color: '#FFFFFF'; yourself);
                                yourself);
                            yourself);
                        add: (Label new text: 'Brushes'; fontSize: 28; fontFamily: 'InterBold'; color: '#FFFFFF'; yourself);
                        add: (Label new text: '6 demos of solid colors, gradients, and more.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#E6FFFFFF'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Label new text: 'BRUSH TYPES'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; margin: '24,22,24,8'; yourself);
            add: (VerticalStack new
                padding: '20,0';
                spacing: 10;
                add: (self demoRow: 'SolidColorBrush' desc: 'Paint with a single color' icon: '' tile: '#7C5CFF' onTap: [ dispatch value: #openSolid ]);
                add: (self demoRow: 'All solid color brushes' desc: 'Every predefined brush, such as Brush.Indigo' icon: '' tileStart: '#F43F5E' tileEnd: '#3B82F6' onTap: [ dispatch value: #openAllSolid ]);
                add: (self demoRow: 'LinearGradientBrush' desc: 'Blend colors along a line' icon: '' tileStart: '#F59E0B' tileEnd: '#16A34A' onTap: [ dispatch value: #openLinear ]);
                add: (self demoRow: 'RadialGradientBrush' desc: 'Blend colors out from a center point' icon: '' tileStart: '#F43F5E' tileEnd: '#1D4ED8' radial: true onTap: [ dispatch value: #openRadial ]);
                yourself);
            add: (Label new text: 'TECHNIQUES'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; margin: '24,22,24,8'; yourself);
            add: (VerticalStack new
                padding: '20,0';
                spacing: 10;
                add: (self demoRow: 'Update brushes at runtime' desc: 'Replace brushes from code every second' icon: '' tileStart: '#0D9488' tileEnd: '#3B82F6' onTap: [ dispatch value: #openUpdate ]);
                add: (self demoRow: 'CSS gradients' desc: 'Define gradients in a style sheet' icon: '' tileStart: '#EA580C' tileEnd: '#EC4899' onTap: [ dispatch value: #openCss ]);
                yourself);
            yourself);
        yourself
]

BrushesDemosApp >> demoRow: title desc: desc icon: icon tile: color onTap: onTap [
    <protocol: 'ui-views'>
    ^ self demoRow: title desc: desc icon: icon tileStart: color tileEnd: color radial: false onTap: onTap
]

BrushesDemosApp >> demoRow: title desc: desc icon: icon tileStart: start tileEnd: end onTap: onTap [
    <protocol: 'ui-views'>
    ^ self demoRow: title desc: desc icon: icon tileStart: start tileEnd: end radial: false onTap: onTap
]

BrushesDemosApp >> demoRow: title desc: desc icon: icon tileStart: start tileEnd: end radial: radial onTap: onTap [
    <protocol: 'ui-views'>
    | tile |
    tile := Card new
        dock: #left;
        width: 44;
        height: 44;
        cornerRadius: 12;
        padding: 0;
        borderThickness: 0;
        add: (Label new text: icon; alignment: #center; verticalAlignment: #center; fontSize: 22; fontFamily: 'MaterialIcons'; color: '#FFFFFF'; yourself);
        yourself.
    (start = end)
        ifTrue: [ tile backgroundColor: start ]
        ifFalse: [
            tile backgroundBrushStart: start; backgroundBrushEnd: end.
            radial ifTrue: [ tile fillKind: #radial ]
        ].
    ^ Card new
        padding: 14;
        cornerRadius: 18;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        onTap: onTap;
        add: (DockPanel new
            spacing: 14;
            add: tile;
            add: (Label new dock: #right; text: ''; fontSize: 22; fontFamily: 'MaterialIcons'; color: '#6B6682'; verticalAlignment: #center; yourself);
            add: (VerticalStack new
                spacing: 2;
                verticalAlignment: #center;
                add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                add: (Label new text: desc; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            yourself);
        yourself
]

BrushesDemosApp >> swatchCard: title code: code start: start end: end radial: radial [
    <protocol: 'ui-views'>
    | swatch |
    swatch := Card new
        dock: #left;
        width: 120;
        height: 120;
        cornerRadius: 12;
        padding: 0;
        borderColor: '#D3D3D3';
        borderThickness: 1;
        yourself.
    (end == nil)
        ifTrue: [ swatch backgroundColor: start ]
        ifFalse: [
            swatch backgroundBrushStart: start; backgroundBrushEnd: end.
            radial ifTrue: [ swatch fillKind: #radial ]
        ].
    ^ Card new
        padding: 14;
        cornerRadius: 18;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 12;
            add: (DockPanel new
                spacing: 18;
                add: swatch;
                add: (Label new text: title; fontSize: 20; fontFamily: 'InterSemiBold'; color: '#17151F'; verticalAlignment: #center; yourself);
                yourself);
            add: (Label new text: code; fontSize: 14; fontFamily: 'InterMedium'; color: '#512BD4'; yourself);
            yourself);
        yourself
]

BrushesDemosApp >> solidBody [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #solid;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 12;
            add: (self pageHeader: 'BRUSH TYPES' title: 'SolidColorBrush' lead: 'A SolidColorBrush paints an area with one color. Use a predefined brush, a named color, a hexadecimal value, or a SolidColorBrush element.');
            add: (self swatchCard: 'Predefined brush' code: 'Background="{x:Static Brush.Indigo}"' start: '#4B0082' end: nil radial: false);
            add: (self swatchCard: 'Predefined color' code: 'Background="DarkBlue"' start: '#00008B' end: nil radial: false);
            add: (self swatchCard: 'Hexadecimal color' code: 'Background="#FF9988"' start: '#FF9988' end: nil radial: false);
            add: (self swatchCard: 'Property element syntax' code: '<SolidColorBrush Color="LightSteelBlue" />' start: '#B0C4DE' end: nil radial: false);
            yourself);
        yourself
]

BrushesDemosApp >> linearBody [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #linear;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 12;
            add: (self pageHeader: 'BRUSH TYPES' title: 'LinearGradientBrush' lead: 'A LinearGradientBrush blends its GradientStops along a line from StartPoint to EndPoint. Points are relative: (0,0) is the top-left corner and (1,1) is the bottom-right.');
            add: (self swatchCard: 'Horizontal' code: 'EndPoint="1,0"' start: '#FFFF00' end: '#008000' radial: false);
            add: (self swatchCard: 'Vertical' code: 'EndPoint="0,1"' start: '#FFFF00' end: '#008000' radial: false);
            add: (self swatchCard: 'Diagonal' code: 'StartPoint (0,0) and EndPoint (1,1) are the defaults' start: '#FFFF00' end: '#008000' radial: false);
            add: (self swatchCard: 'Four gradient stops' code: 'Yellow, Red, Blue, and LimeGreen' start: '#FFFF00' end: '#32CD32' radial: false);
            yourself);
        yourself
]

BrushesDemosApp >> radialBody [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #radial;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 12;
            add: (self pageHeader: 'BRUSH TYPES' title: 'RadialGradientBrush' lead: 'A RadialGradientBrush blends its GradientStops in a circle. Center and Radius are relative to the painted area.');
            add: (self swatchCard: 'Center' code: 'Center (0.5,0.5) and Radius (0.5) are the defaults' start: '#FF0000' end: '#00008B' radial: true);
            add: (self swatchCard: 'Upper left' code: 'Center="0.0,0.0"' start: '#FF0000' end: '#00008B' radial: true);
            add: (self swatchCard: 'Lower right' code: 'Center="1.0,1.0"' start: '#FF0000' end: '#00008B' radial: true);
            yourself);
        yourself
]

BrushesDemosApp >> cssBody [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #css;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 12;
            add: (self pageHeader: 'TECHNIQUES' title: 'CSS gradients' lead: 'A style sheet can set background to the linear-gradient() and radial-gradient() CSS functions. Each Border below uses StyleClass to pick one of the classes in the page''s StyleSheet.');
            add: (self cssCard: 'Linear, 90 degrees' code: 'linear-gradient(90deg, rgb(255, 0, 0),rgb(255, 153, 51))' start: '#FF0000' end: '#FF9933' radial: false);
            add: (self cssCard: 'Linear, 180 degrees' code: 'linear-gradient(180deg, rgb(255, 0, 0),rgb(255, 153, 51))' start: '#FF0000' end: '#FF9933' radial: false);
            add: (self cssCard: 'Linear, 270 degrees' code: 'linear-gradient(270deg, rgb(255, 0, 0),rgb(255, 153, 51))' start: '#FF9933' end: '#FF0000' radial: false);
            add: (self cssCard: 'Radial' code: 'radial-gradient(circle, rgb(255, 0, 0) 25%, rgb(0, 255, 0) 50%, rgb(0, 0, 255) 75%)' start: '#FF0000' end: '#0000FF' radial: true);
            add: (self cssCard: 'Radial at left' code: 'radial-gradient(circle at left, ...)' start: '#FF0000' end: '#0000FF' radial: true);
            add: (self cssCard: 'Radial at right' code: 'radial-gradient(circle at right, ...)' start: '#FF0000' end: '#0000FF' radial: true);
            yourself);
        yourself
]

BrushesDemosApp >> cssCard: title code: code start: start end: end radial: radial [
    <protocol: 'ui-views'>
    | swatch |
    swatch := Card new height: 72; cornerRadius: 12; padding: 0; borderThickness: 0; yourself.
    swatch backgroundBrushStart: start; backgroundBrushEnd: end.
    radial ifTrue: [ swatch fillKind: #radial ].
    ^ Card new
        padding: 14;
        cornerRadius: 18;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 10;
            add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: swatch;
            add: (Label new text: code; fontSize: 14; fontFamily: 'InterMedium'; color: '#512BD4'; yourself);
            yourself);
        yourself
]

BrushesDemosApp >> updateBody: model [
    <protocol: 'ui-views'>
    | solidA gradA gradB |
    solidA := (model at: #solidA) asString.
    gradA := (model at: #gradA) asString.
    gradB := (model at: #gradB) asString.
    ^ ScrollView new
        pageKey: #update;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            padding: '20,8,20,32';
            spacing: 12;
            add: (self pageHeader: 'TECHNIQUES' title: 'Update brushes at runtime' lead: 'The code-behind creates new brushes with random colors and assigns them to each Border''s Background.');
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '#EFEDF6';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (Label new text: 'The brushes are updated every second.'; fontSize: 14; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (self swatchCard: 'Solid color' code: 'SolidColorBrush with one random color' start: solidA end: nil radial: false);
            add: (self swatchCard: 'Linear gradient' code: 'LinearGradientBrush with two random colors' start: gradA end: gradB radial: false);
            add: (self swatchCard: 'Radial gradient' code: 'RadialGradientBrush with Radius 0.75' start: gradA end: gradB radial: true);
            yourself);
        yourself
]

BrushesDemosApp >> pageHeader: eyebrow title: title lead: lead [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 6;
        add: (Label new text: eyebrow; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
        add: (Label new text: title; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
        add: (Label new text: lead; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
        yourself
]

BrushesDemosApp >> allSolidBody [
    <protocol: 'ui-views'>
    ^ DockPanel new
        pageKey: #allSolid;
        backgroundColor: '#F6F5FA';
        add: ((VerticalStack new
            spacing: 6;
            padding: '20,8,20,12';
            add: (self pageHeader: 'BRUSH TYPES' title: 'All solid color brushes' lead: 'The Brush class has a static SolidColorBrush for every named color, such as Brush.Indigo. This list reads them with reflection.');
            yourself) dock: #top; yourself);
        add: (ScrollView new
            backgroundColor: '#F6F5FA';
            add: (Card new
                margin: '20,0,20,24';
                padding: 0;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 0;
            add: (self colorRow: 'AliceBlue' hex: '#FFF0F8FF');
            add: (self colorRow: 'AntiqueWhite' hex: '#FFFAEBD7');
            add: (self colorRow: 'Aqua' hex: '#FF00FFFF');
            add: (self colorRow: 'Aquamarine' hex: '#FF7FFFD4');
            add: (self colorRow: 'Azure' hex: '#FFF0FFFF');
            add: (self colorRow: 'Beige' hex: '#FFF5F5DC');
            add: (self colorRow: 'Bisque' hex: '#FFFFE4C4');
            add: (self colorRow: 'Black' hex: '#FF000000');
            add: (self colorRow: 'BlanchedAlmond' hex: '#FFFFEBCD');
            add: (self colorRow: 'Blue' hex: '#FF0000FF');
            add: (self colorRow: 'BlueViolet' hex: '#FF8A2BE2');
            add: (self colorRow: 'Brown' hex: '#FFA52A2A');
            add: (self colorRow: 'BurlyWood' hex: '#FFDEB887');
            add: (self colorRow: 'CadetBlue' hex: '#FF5F9EA0');
            add: (self colorRow: 'Chartreuse' hex: '#FF7FFF00');
            add: (self colorRow: 'Chocolate' hex: '#FFD2691E');
            add: (self colorRow: 'Coral' hex: '#FFFF7F50');
            add: (self colorRow: 'CornflowerBlue' hex: '#FF6495ED');
            add: (self colorRow: 'Cornsilk' hex: '#FFFFF8DC');
            add: (self colorRow: 'Crimson' hex: '#FFDC143C');
            add: (self colorRow: 'Cyan' hex: '#FF00FFFF');
            add: (self colorRow: 'DarkBlue' hex: '#FF00008B');
            add: (self colorRow: 'DarkCyan' hex: '#FF008B8B');
            add: (self colorRow: 'DarkGoldenrod' hex: '#FFB8860B');
            add: (self colorRow: 'DarkGray' hex: '#FFA9A9A9');
            add: (self colorRow: 'DarkGreen' hex: '#FF006400');
            add: (self colorRow: 'DarkKhaki' hex: '#FFBDB76B');
            add: (self colorRow: 'DarkMagenta' hex: '#FF8B008B');
            add: (self colorRow: 'DarkOliveGreen' hex: '#FF556B2F');
            add: (self colorRow: 'DarkOrange' hex: '#FFFF8C00');
            add: (self colorRow: 'DarkOrchid' hex: '#FF9932CC');
            add: (self colorRow: 'DarkRed' hex: '#FF8B0000');
            add: (self colorRow: 'DarkSalmon' hex: '#FFE9967A');
            add: (self colorRow: 'DarkSeaGreen' hex: '#FF8FBC8F');
            add: (self colorRow: 'DarkSlateBlue' hex: '#FF483D8B');
            add: (self colorRow: 'DarkSlateGray' hex: '#FF2F4F4F');
            add: (self colorRow: 'DarkTurquoise' hex: '#FF00CED1');
            add: (self colorRow: 'DarkViolet' hex: '#FF9400D3');
            add: (self colorRow: 'DeepPink' hex: '#FFFF1493');
            add: (self colorRow: 'DeepSkyBlue' hex: '#FF00BFFF');
            add: (self colorRow: 'DimGray' hex: '#FF696969');
            add: (self colorRow: 'DodgerBlue' hex: '#FF1E90FF');
            add: (self colorRow: 'Firebrick' hex: '#FFB22222');
            add: (self colorRow: 'FloralWhite' hex: '#FFFFFAF0');
            add: (self colorRow: 'ForestGreen' hex: '#FF228B22');
            add: (self colorRow: 'Fuchsia' hex: '#FFFF00FF');
            add: (self colorRow: 'Gainsboro' hex: '#FFDCDCDC');
            add: (self colorRow: 'GhostWhite' hex: '#FFF8F8FF');
            add: (self colorRow: 'Gold' hex: '#FFFFD700');
            add: (self colorRow: 'Goldenrod' hex: '#FFDAA520');
            add: (self colorRow: 'Gray' hex: '#FF808080');
            add: (self colorRow: 'Green' hex: '#FF008000');
            add: (self colorRow: 'GreenYellow' hex: '#FFADFF2F');
            add: (self colorRow: 'Honeydew' hex: '#FFF0FFF0');
            add: (self colorRow: 'HotPink' hex: '#FFFF69B4');
            add: (self colorRow: 'IndianRed' hex: '#FFCD5C5C');
            add: (self colorRow: 'Indigo' hex: '#FF4B0082');
            add: (self colorRow: 'Ivory' hex: '#FFFFFFF0');
            add: (self colorRow: 'Khaki' hex: '#FFF0E68C');
            add: (self colorRow: 'Lavender' hex: '#FFE6E6FA');
            add: (self colorRow: 'LavenderBlush' hex: '#FFFFF0F5');
            add: (self colorRow: 'LawnGreen' hex: '#FF7CFC00');
            add: (self colorRow: 'LemonChiffon' hex: '#FFFFFACD');
            add: (self colorRow: 'LightBlue' hex: '#FFADD8E6');
            add: (self colorRow: 'LightCoral' hex: '#FFF08080');
            add: (self colorRow: 'LightCyan' hex: '#FFE0FFFF');
            add: (self colorRow: 'LightGoldenrodYellow' hex: '#FFFAFAD2');
            add: (self colorRow: 'LightGray' hex: '#FFD3D3D3');
            add: (self colorRow: 'LightGreen' hex: '#FF90EE90');
            add: (self colorRow: 'LightPink' hex: '#FFFFB6C1');
            add: (self colorRow: 'LightSalmon' hex: '#FFFFA07A');
            add: (self colorRow: 'LightSeaGreen' hex: '#FF20B2AA');
            add: (self colorRow: 'LightSkyBlue' hex: '#FF87CEFA');
            add: (self colorRow: 'LightSlateGray' hex: '#FF778899');
            add: (self colorRow: 'LightSteelBlue' hex: '#FFB0C4DE');
            add: (self colorRow: 'LightYellow' hex: '#FFFFFFE0');
            add: (self colorRow: 'Lime' hex: '#FF00FF00');
            add: (self colorRow: 'LimeGreen' hex: '#FF32CD32');
            add: (self colorRow: 'Linen' hex: '#FFFAF0E6');
            add: (self colorRow: 'Magenta' hex: '#FFFF00FF');
            add: (self colorRow: 'Maroon' hex: '#FF800000');
            add: (self colorRow: 'MediumAquamarine' hex: '#FF66CDAA');
            add: (self colorRow: 'MediumBlue' hex: '#FF0000CD');
            add: (self colorRow: 'MediumOrchid' hex: '#FFBA55D3');
            add: (self colorRow: 'MediumPurple' hex: '#FF9370DB');
            add: (self colorRow: 'MediumSeaGreen' hex: '#FF3CB371');
            add: (self colorRow: 'MediumSlateBlue' hex: '#FF7B68EE');
            add: (self colorRow: 'MediumSpringGreen' hex: '#FF00FA9A');
            add: (self colorRow: 'MediumTurquoise' hex: '#FF48D1CC');
            add: (self colorRow: 'MediumVioletRed' hex: '#FFC71585');
            add: (self colorRow: 'MidnightBlue' hex: '#FF191970');
            add: (self colorRow: 'MintCream' hex: '#FFF5FFFA');
            add: (self colorRow: 'MistyRose' hex: '#FFFFE4E1');
            add: (self colorRow: 'Moccasin' hex: '#FFFFE4B5');
            add: (self colorRow: 'NavajoWhite' hex: '#FFFFDEAD');
            add: (self colorRow: 'Navy' hex: '#FF000080');
            add: (self colorRow: 'OldLace' hex: '#FFFDF5E6');
            add: (self colorRow: 'Olive' hex: '#FF808000');
            add: (self colorRow: 'OliveDrab' hex: '#FF6B8E23');
            add: (self colorRow: 'Orange' hex: '#FFFFA500');
            add: (self colorRow: 'OrangeRed' hex: '#FFFF4500');
            add: (self colorRow: 'Orchid' hex: '#FFDA70D6');
            add: (self colorRow: 'PaleGoldenrod' hex: '#FFEEE8AA');
            add: (self colorRow: 'PaleGreen' hex: '#FF98FB98');
            add: (self colorRow: 'PaleTurquoise' hex: '#FFAFEEEE');
            add: (self colorRow: 'PaleVioletRed' hex: '#FFDB7093');
            add: (self colorRow: 'PapayaWhip' hex: '#FFFFEFD5');
            add: (self colorRow: 'PeachPuff' hex: '#FFFFDAB9');
            add: (self colorRow: 'Peru' hex: '#FFCD853F');
            add: (self colorRow: 'Pink' hex: '#FFFFC0CB');
            add: (self colorRow: 'Plum' hex: '#FFDDA0DD');
            add: (self colorRow: 'PowderBlue' hex: '#FFB0E0E6');
            add: (self colorRow: 'Purple' hex: '#FF800080');
            add: (self colorRow: 'Red' hex: '#FFFF0000');
            add: (self colorRow: 'RosyBrown' hex: '#FFBC8F8F');
            add: (self colorRow: 'RoyalBlue' hex: '#FF4169E1');
            add: (self colorRow: 'SaddleBrown' hex: '#FF8B4513');
            add: (self colorRow: 'Salmon' hex: '#FFFA8072');
            add: (self colorRow: 'SandyBrown' hex: '#FFF4A460');
            add: (self colorRow: 'SeaGreen' hex: '#FF2E8B57');
            add: (self colorRow: 'SeaShell' hex: '#FFFFF5EE');
            add: (self colorRow: 'Sienna' hex: '#FFA0522D');
            add: (self colorRow: 'Silver' hex: '#FFC0C0C0');
            add: (self colorRow: 'SkyBlue' hex: '#FF87CEEB');
            add: (self colorRow: 'SlateBlue' hex: '#FF6A5ACD');
            add: (self colorRow: 'SlateGray' hex: '#FF708090');
            add: (self colorRow: 'Snow' hex: '#FFFFFAFA');
            add: (self colorRow: 'SpringGreen' hex: '#FF00FF7F');
            add: (self colorRow: 'SteelBlue' hex: '#FF4682B4');
            add: (self colorRow: 'Tan' hex: '#FFD2B48C');
            add: (self colorRow: 'Teal' hex: '#FF008080');
            add: (self colorRow: 'Thistle' hex: '#FFD8BFD8');
            add: (self colorRow: 'Tomato' hex: '#FFFF6347');
            add: (self colorRow: 'Turquoise' hex: '#FF40E0D0');
            add: (self colorRow: 'Violet' hex: '#FFEE82EE');
            add: (self colorRow: 'Wheat' hex: '#FFF5DEB3');
            add: (self colorRow: 'White' hex: '#FFFFFFFF');
            add: (self colorRow: 'WhiteSmoke' hex: '#FFF5F5F5');
            add: (self colorRow: 'Yellow' hex: '#FFFFFF00');
            add: (self colorRow: 'YellowGreen' hex: '#FF9ACD32');
                    yourself);
                yourself);
            yourself);
        yourself
]

BrushesDemosApp >> colorRow: name hex: hex [
    <protocol: 'ui-views'>
    ^ DockPanel new
        spacing: 14;
        padding: '16,8';
        add: (Card new
            dock: #left;
            width: 36;
            height: 36;
            cornerRadius: 10;
            padding: 0;
            backgroundColor: hex;
            borderColor: '#E3E0EC';
            borderThickness: 1;
            verticalAlignment: #center;
            yourself);
        add: (Label new dock: #right; text: hex; fontSize: 13; fontFamily: 'InterMedium'; color: '#512BD4'; verticalAlignment: #center; yourself);
        add: (Label new text: name; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; verticalAlignment: #center; yourself);
        yourself
]
