"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #demoCount -> 4.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'Demos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'Demos'. #count -> 4. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'No data template'. #description -> 'CollectionView displays each item''s ToString()'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withoutDataTemplate. #pageName -> 'WithoutDataTemplatePage' } #{ #title -> 'Inline template'. #description -> 'A DataTemplate set as the ItemTemplate'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplate. #pageName -> 'WithDataTemplatePage' } #{ #title -> 'Template from a type'. #description -> 'A DataTemplate that creates a ContentView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplatePageFromType. #pageName -> 'WithDataTemplatePageFromType' } #{ #title -> 'Template selector'. #description -> 'A DataTemplateSelector picks a template per item'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplateSelector. #pageName -> 'WithDataTemplateSelectorPage' } ) } ).
        #groups -> #( #{ #name -> 'Demos'. #count -> 4. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'No data template'. #description -> 'CollectionView displays each item''s ToString()'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withoutDataTemplate. #pageName -> 'WithoutDataTemplatePage' } #{ #title -> 'Inline template'. #description -> 'A DataTemplate set as the ItemTemplate'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplate. #pageName -> 'WithDataTemplatePage' } #{ #title -> 'Template from a type'. #description -> 'A DataTemplate that creates a ContentView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplatePageFromType. #pageName -> 'WithDataTemplatePageFromType' } #{ #title -> 'Template selector'. #description -> 'A DataTemplateSelector picks a template per item'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplateSelector. #pageName -> 'WithDataTemplateSelectorPage' } ) } ).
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
        #_ -> [ model ]
    }
]

MainPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: '20,12,20,24';
            spacing: 10;
            add: (Card new
                padding: 0;
                margin: '0,0,0,10';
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
                                    text: '.NET MAUI FUNDAMENTALS';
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
                                text: 'Data templates';
                                row: 1;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 28;
                                fontFamily: 'InterBold';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'Define how each item looks, and pick a template per item at runtime.';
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
            add: (Label new
                text: 'DEMOS';
                margin: '4,0';
                fontSize: 13;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1;
                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                yourself);
            add: (VerticalStack new
                spacing: 10;
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #withoutDataTemplate } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'No data template'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'CollectionView displays each item''s ToString()'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #withDataTemplate } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Inline template'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A DataTemplate set as the ItemTemplate'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #withDataTemplatePageFromType } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Template from a type'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A DataTemplate that creates a ContentView'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                add: (Card new
                padding: 14;
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #withDataTemplateSelector } ];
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
                        backgroundColor: '#7C5CFF';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Template selector'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'A DataTemplateSelector picks a template per item'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI WithDataTemplatePage.xaml + WithDataTemplatePageViewModel"
SmalltalkMVUApp subclass: #WithDataTemplatePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

WithDataTemplatePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( #{ #age -> 21. #location -> 'USA'. #name -> 'Steve' } #{ #age -> 37. #location -> 'USA'. #name -> 'John' } #{ #age -> 42. #location -> 'UK'. #name -> 'Tom' } #{ #age -> 29. #location -> 'Germany'. #name -> 'Lucas' } #{ #age -> 39. #location -> 'UK'. #name -> 'Tariq' } #{ #age -> 30. #location -> 'USA'. #name -> 'Jane' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WithDataTemplatePageApp >> update: msg model: model [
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

WithDataTemplatePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #withDataTemplate;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'DATATEMPLATE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Inline template'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The ItemTemplate is an inline DataTemplate. Its Labels bind to each Person''s Name, Age, and Location.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                margin: '0,8';
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #items) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

WithDataTemplatePageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

WithDataTemplatePageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
                    columns: 4;
                    rows: 1;
                    columnWidths: 'auto,0.5*,0.2*,0.3*';
                    rowHeights: '*';
                    spacing: 12;
                    padding: '16,10';
                    add: (Card new
                        cornerRadius: 22;
                        width: 44;
                        height: 44;
                        backgroundColor: '#7C5CFF';
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        padding: 0;
                        add: (Label new
                            text: '';
                            alignment: #center;
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'MaterialIcons';
                            color: '#FFFFFF';
                            yourself);
                        yourself);
                    add: (Label new
                        text: (item at: #name) asString;
                        verticalAlignment: #center;
                        row: 0;
                        column: 1;
                        fontSize: 16;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: (item at: #age) asString;
                        verticalAlignment: #center;
                        row: 0;
                        column: 2;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: (item at: #location) asString;
                        alignment: #end;
                        verticalAlignment: #center;
                        row: 0;
                        column: 3;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself
]

"Migrated from MAUI WithDataTemplatePageFromType.xaml + WithDataTemplatePageFromTypeViewModel"
SmalltalkMVUApp subclass: #WithDataTemplatePageFromTypeApp
    instanceVariableNames: ''
    classVariableNames: ''.

WithDataTemplatePageFromTypeApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( #{ #age -> 21. #location -> 'USA'. #name -> 'Steve' } #{ #age -> 37. #location -> 'USA'. #name -> 'John' } #{ #age -> 42. #location -> 'UK'. #name -> 'Tom' } #{ #age -> 29. #location -> 'Germany'. #name -> 'Lucas' } #{ #age -> 39. #location -> 'UK'. #name -> 'Tariq' } #{ #age -> 30. #location -> 'USA'. #name -> 'Jane' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WithDataTemplatePageFromTypeApp >> update: msg model: model [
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

WithDataTemplatePageFromTypeApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #withDataTemplatePageFromType;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'DATATEMPLATE';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Template from a type'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'The DataTemplate creates a PersonView, a ContentView whose Labels bind to each Person''s Name, Age, and Location.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                margin: '0,8';
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #items) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

WithDataTemplatePageFromTypeApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

WithDataTemplatePageFromTypeApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Grid new
                    columns: 4;
                    rows: 1;
                    columnWidths: 'auto,0.5*,0.2*,0.3*';
                    rowHeights: '*';
                    spacing: 12;
                    padding: '16,10';
                    add: (Card new
                        cornerRadius: 22;
                        width: 44;
                        height: 44;
                        backgroundColor: '#0D9488';
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 0;
                        padding: 0;
                        add: (Label new
                            text: '';
                            alignment: #center;
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'MaterialIcons';
                            color: '#FFFFFF';
                            yourself);
                        yourself);
                    add: (Label new
                        text: (item at: #name) asString;
                        verticalAlignment: #center;
                        row: 0;
                        column: 1;
                        fontSize: 16;
                        fontFamily: 'InterBold';
                        color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                        yourself);
                    add: (Label new
                        text: (item at: #age) asString;
                        verticalAlignment: #center;
                        row: 0;
                        column: 2;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    add: (Label new
                        text: (item at: #location) asString;
                        alignment: #end;
                        verticalAlignment: #center;
                        row: 0;
                        column: 3;
                        fontSize: 16;
                        fontFamily: 'InterRegular';
                        color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                        yourself);
                    yourself
]

"Migrated from MAUI WithDataTemplateSelectorPage.xaml + WithDataTemplateSelectorPageViewModel"
SmalltalkMVUApp subclass: #WithDataTemplateSelectorPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

WithDataTemplateSelectorPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( #{ #dateOfBirth -> '11/20/1985'. #dateOfBirthYear -> 1985. #location -> 'France'. #name -> 'Kath' } #{ #dateOfBirth -> '1/15/1975'. #dateOfBirthYear -> 1975. #location -> 'USA'. #name -> 'Steve' } #{ #dateOfBirth -> '2/5/1988'. #dateOfBirthYear -> 1988. #location -> 'Germany'. #name -> 'Lucas' } #{ #dateOfBirth -> '2/20/1976'. #dateOfBirthYear -> 1976. #location -> 'USA'. #name -> 'John' } #{ #dateOfBirth -> '1/10/1987'. #dateOfBirthYear -> 1987. #location -> 'UK'. #name -> 'Tariq' } #{ #dateOfBirth -> '8/30/1982'. #dateOfBirthYear -> 1982. #location -> 'USA'. #name -> 'Jane' } #{ #dateOfBirth -> '3/10/1977'. #dateOfBirthYear -> 1977. #location -> 'UK'. #name -> 'Tom' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WithDataTemplateSelectorPageApp >> update: msg model: model [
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

WithDataTemplateSelectorPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #withDataTemplateSelector;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'DATATEMPLATESELECTOR';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'Template selector'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'PersonDataTemplateSelector picks ValidTemplate (green) for people born in 1980 or later, and InvalidTemplate (red) for everyone else.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                margin: '0,8';
                add: (VerticalStack new
                    spacing: 0;
                    add: (self itemRows: (model at: #items) dispatch: dispatch);
                    yourself);
                yourself);
            yourself);
        yourself
]

WithDataTemplateSelectorPageApp >> itemRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 0; yourself) into: [ :col :item |
        col add: (self itemRow: item dispatch: dispatch)
    ]
]

WithDataTemplateSelectorPageApp >> itemRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (((item at: #dateOfBirthYear) asNumber) >= 1980)
        ifTrue: [
            Grid new
                                columns: 3;
                                rows: 2;
                                columnWidths: 'auto,*,auto';
                                rowHeights: 'auto,auto';
                                spacing: 12;
                                padding: '16,10';
                                add: (Card new
                                    cornerRadius: 22;
                                    width: 44;
                                    height: 44;
                                    backgroundColor: '#16A34A';
                                    row: 0;
                                    column: 0;
                                    rowSpan: 2;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    padding: 0;
                                    add: (Label new
                                        text: '';
                                        alignment: #center;
                                        verticalAlignment: #center;
                                        fontSize: 24;
                                        fontFamily: 'MaterialIcons';
                                        color: '#FFFFFF';
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: (item at: #name) asString;
                                    row: 0;
                                    column: 1;
                                    fontSize: 16;
                                    fontFamily: 'InterBold';
                                    color: '{AppThemeBinding Light=#15803D, Dark=#16A34A}';
                                    yourself);
                                add: (Label new
                                    text: ((item at: #dateOfBirth) asString);
                                    verticalAlignment: #center;
                                    row: 0;
                                    column: 2;
                                    rowSpan: 2;
                                    fontSize: 16;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#15803D, Dark=#16A34A}';
                                    yourself);
                                add: (Label new
                                    text: (item at: #location) asString;
                                    row: 1;
                                    column: 1;
                                    fontSize: 14;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#15803D, Dark=#16A34A}';
                                    yourself);
                                yourself
        ]
        ifFalse: [
            Grid new
                                columns: 3;
                                rows: 2;
                                columnWidths: 'auto,*,auto';
                                rowHeights: 'auto,auto';
                                spacing: 12;
                                padding: '16,10';
                                add: (Card new
                                    cornerRadius: 22;
                                    width: 44;
                                    height: 44;
                                    backgroundColor: '#F43F5E';
                                    row: 0;
                                    column: 0;
                                    rowSpan: 2;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    padding: 0;
                                    add: (Label new
                                        text: '';
                                        alignment: #center;
                                        verticalAlignment: #center;
                                        fontSize: 24;
                                        fontFamily: 'MaterialIcons';
                                        color: '#FFFFFF';
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: (item at: #name) asString;
                                    row: 0;
                                    column: 1;
                                    fontSize: 16;
                                    fontFamily: 'InterBold';
                                    color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                                    yourself);
                                add: (Label new
                                    text: ((item at: #dateOfBirth) asString);
                                    verticalAlignment: #center;
                                    row: 0;
                                    column: 2;
                                    rowSpan: 2;
                                    fontSize: 16;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                                    yourself);
                                add: (Label new
                                    text: (item at: #location) asString;
                                    row: 1;
                                    column: 1;
                                    fontSize: 14;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#BE123C, Dark=#F43F5E}';
                                    yourself);
                                yourself
        ]
]

"Migrated from MAUI WithoutDataTemplatePage.xaml + WithoutDataTemplatePageViewModel"
SmalltalkMVUApp subclass: #WithoutDataTemplatePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

WithoutDataTemplatePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #items -> #( 'Steve' 'John' 'Tom' 'Lucas' 'Tariq' 'Jane' ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

WithoutDataTemplatePageApp >> update: msg model: model [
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

WithoutDataTemplatePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        pageKey: #withoutDataTemplate;
        equalChildren: true;
        spacing: 16;
        padding: '20,8,20,24';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 6;
            rowWeight: 0;
            add: (Label new
                text: 'COLLECTIONVIEW';
                fontSize: 12;
                fontFamily: 'InterSemiBold';
                characterSpacing: 1.2;
                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                yourself);
            add: (Label new text: 'No data template'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Without an ItemTemplate, CollectionView displays each Person''s ToString(), which returns only the Name.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
            add: (ListView new items: (model at: #items); margin: '20,12'; spacing: 8; yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 12;
            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
            row: 2;
            column: 0;
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            borderThickness: 1;
            rowWeight: 0;
            add: (Label new text: 'Age and Location are hidden. The next demos add a DataTemplate to show them.'; fontSize: 14; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            yourself);
        yourself
]

"NavigationPage PushAsync / PopAsync — DataTemplatesApp."
SmalltalkMVUApp subclass: #DataTemplatesApp
    instanceVariableNames: ''
    classVariableNames: ''.

DataTemplatesApp >> init [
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
        #demoCount -> 4.
        #filterOptions -> #( #{ #name -> 'All' } #{ #name -> 'Demos' } ).
        #searchText -> ''.
        #selectedFilter -> 'All'.
        #demoCatalog -> #( #{ #name -> 'Demos'. #count -> 4. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'No data template'. #description -> 'CollectionView displays each item''s ToString()'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withoutDataTemplate. #pageName -> 'WithoutDataTemplatePage' } #{ #title -> 'Inline template'. #description -> 'A DataTemplate set as the ItemTemplate'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplate. #pageName -> 'WithDataTemplatePage' } #{ #title -> 'Template from a type'. #description -> 'A DataTemplate that creates a ContentView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplatePageFromType. #pageName -> 'WithDataTemplatePageFromType' } #{ #title -> 'Template selector'. #description -> 'A DataTemplateSelector picks a template per item'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplateSelector. #pageName -> 'WithDataTemplateSelectorPage' } ) } ).
        #groups -> #( #{ #name -> 'Demos'. #count -> 4. #accent -> '#EC4899'. #demos -> #( #{ #title -> 'No data template'. #description -> 'CollectionView displays each item''s ToString()'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withoutDataTemplate. #pageName -> 'WithoutDataTemplatePage' } #{ #title -> 'Inline template'. #description -> 'A DataTemplate set as the ItemTemplate'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplate. #pageName -> 'WithDataTemplatePage' } #{ #title -> 'Template from a type'. #description -> 'A DataTemplate that creates a ContentView'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplatePageFromType. #pageName -> 'WithDataTemplatePageFromType' } #{ #title -> 'Template selector'. #description -> 'A DataTemplateSelector picks a template per item'. #glyph -> ''. #accent -> '#EC4899'. #category -> 'Demos'. #page -> #withDataTemplateSelector. #pageName -> 'WithDataTemplateSelectorPage' } ) } ).
        #status -> 'Light theme'.
        #items -> #( #{ #age -> 21. #location -> 'USA'. #name -> 'Steve' } #{ #age -> 37. #location -> 'USA'. #name -> 'John' } #{ #age -> 42. #location -> 'UK'. #name -> 'Tom' } #{ #age -> 29. #location -> 'Germany'. #name -> 'Lucas' } #{ #age -> 39. #location -> 'UK'. #name -> 'Tariq' } #{ #age -> 30. #location -> 'USA'. #name -> 'Jane' } ).
        #location -> ''.
        #dateOfBirth -> ''.
        #navReady -> true
    }
]

DataTemplatesApp >> update: msg model: model [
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
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #withDataTemplate))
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
                #withDataTemplate -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( #{ #age -> 21. #location -> 'USA'. #name -> 'Steve' } #{ #age -> 37. #location -> 'USA'. #name -> 'John' } #{ #age -> 42. #location -> 'UK'. #name -> 'Tom' } #{ #age -> 29. #location -> 'Germany'. #name -> 'Lucas' } #{ #age -> 39. #location -> 'UK'. #name -> 'Tariq' } #{ #age -> 30. #location -> 'USA'. #name -> 'Jane' } ).
                    seeded
                ].
                #withDataTemplatePageFromType -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( #{ #age -> 21. #location -> 'USA'. #name -> 'Steve' } #{ #age -> 37. #location -> 'USA'. #name -> 'John' } #{ #age -> 42. #location -> 'UK'. #name -> 'Tom' } #{ #age -> 29. #location -> 'Germany'. #name -> 'Lucas' } #{ #age -> 39. #location -> 'UK'. #name -> 'Tariq' } #{ #age -> 30. #location -> 'USA'. #name -> 'Jane' } ).
                    seeded
                ].
                #withDataTemplateSelector -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( #{ #dateOfBirth -> '11/20/1985'. #dateOfBirthYear -> 1985. #location -> 'France'. #name -> 'Kath' } #{ #dateOfBirth -> '1/15/1975'. #dateOfBirthYear -> 1975. #location -> 'USA'. #name -> 'Steve' } #{ #dateOfBirth -> '2/5/1988'. #dateOfBirthYear -> 1988. #location -> 'Germany'. #name -> 'Lucas' } #{ #dateOfBirth -> '2/20/1976'. #dateOfBirthYear -> 1976. #location -> 'USA'. #name -> 'John' } #{ #dateOfBirth -> '1/10/1987'. #dateOfBirthYear -> 1987. #location -> 'UK'. #name -> 'Tariq' } #{ #dateOfBirth -> '8/30/1982'. #dateOfBirthYear -> 1982. #location -> 'USA'. #name -> 'Jane' } #{ #dateOfBirth -> '3/10/1977'. #dateOfBirthYear -> 1977. #location -> 'UK'. #name -> 'Tom' } ).
                    seeded
                ].
                #withoutDataTemplate -> [
                    | seeded |
                    seeded := next.
                    seeded := seeded at: #items putImmutable: #( 'Steve' 'John' 'Tom' 'Lucas' 'Tariq' 'Jane' ).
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

DataTemplatesApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #withDataTemplate -> [ WithDataTemplatePageApp new view: model dispatch: dispatch ].
        #withDataTemplatePageFromType -> [ WithDataTemplatePageFromTypeApp new view: model dispatch: dispatch ].
        #withDataTemplateSelector -> [ WithDataTemplateSelectorPageApp new view: model dispatch: dispatch ].
        #withoutDataTemplate -> [ WithoutDataTemplatePageApp new view: model dispatch: dispatch ].
        #_ -> [ MainPageApp new view: model dispatch: dispatch ]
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

DataTemplatesApp >> navBar: model dispatch: dispatch [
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

DataTemplatesApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ true ].
    ^ false
]

DataTemplatesApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ 'Data templates' ].
    (name = 'withDataTemplate') ifTrue: [ ^ 'Inline template' ].
    (name = 'withDataTemplatePageFromType') ifTrue: [ ^ 'Template from a type' ].
    (name = 'withDataTemplateSelector') ifTrue: [ ^ 'Template selector' ].
    (name = 'withoutDataTemplate') ifTrue: [ ^ 'No data template' ].
    ^ name
]
DataTemplatesApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #main -> [ MainPageApp new update: msg model: model ].
        #withDataTemplate -> [ WithDataTemplatePageApp new update: msg model: model ].
        #withDataTemplatePageFromType -> [ WithDataTemplatePageFromTypeApp new update: msg model: model ].
        #withDataTemplateSelector -> [ WithDataTemplateSelectorPageApp new update: msg model: model ].
        #withoutDataTemplate -> [ WithoutDataTemplatePageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

