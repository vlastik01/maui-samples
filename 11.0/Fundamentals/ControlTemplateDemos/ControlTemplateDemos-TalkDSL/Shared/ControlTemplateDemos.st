"Migrated from MAUI AccessTemplateElementPage.xaml + AccessTemplateElementPageViewModel"
SmalltalkMVUApp subclass: #AccessTemplateElementPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

AccessTemplateElementPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #originalTemplate -> true.
        #isDarkTheme -> false
    }
]

AccessTemplateElementPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #changeTheme -> [
            | next |
            next := model at: #originalTemplate putImmutable: (((model at: #originalTemplate) == true) ifTrue: [ false ] ifFalse: [ true ]).
            next at: #status putImmutable: 'Theme'
        ].
        #_ -> [ model ]
    }
]

AccessTemplateElementPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (((model at: #originalTemplate) == true)
        ifTrue: [
            VerticalStack new
        pageKey: #accessTemplateElement;
                    equalChildren: true;
                    spacing: 0;
                    userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'MyApp';
                            margin: '20,0,0,0';
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'InterBold';
                            color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                            yourself);
                    yourself);
                    add: (ScrollView new
                        row: 1;
                        column: 0;
                        rowWeight: 0.8;
                        add: (VerticalStack new
                            spacing: 16;
                            padding: '20,8,20,24';
                            add: (VerticalStack new
                                spacing: 6;
                                add: (Label new
                                    text: 'GETTEMPLATECHILD';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 1.2;
                                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                    yourself);
                                add: (Label new text: 'Change template at runtime'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'Tap the theme button in the footer to swap templates. OnApplyTemplate gets the footer label with GetTemplateChild and changes its text.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            add: (Card new
                                padding: 10;
                                cornerRadius: 24;
                                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                                row: 1;
                                column: 0;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    margin: 10;
                                    spacing: 12;
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter username';
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter password';
                                        isPassword: true;
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (Button new
                                        text: 'Login';
                                        padding: '20,12';
                                        cornerRadius: 14;
                                        minHeight: 48;
                                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                        fontSize: 16;
                                        fontFamily: 'InterSemiBold';
                                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                                        alignment: #stretch;
                                        minimumWidth: 48;
                                        yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                            row: 2;
                            column: 0;
                            borderThickness: 0;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '20,0';
                            add: (Overlay new
                                add: (Card new
                                    cornerRadius: 18;
                                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                    alignment: #start;
                                    verticalAlignment: #center;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    add: (Label new
                                        text: (((model at: #originalTemplate) == true) ifTrue: [ 'Teal Theme' ] ifFalse: [ 'Violet Theme' ]);
                                        padding: '14,8';
                                        fontSize: 15;
                                        fontFamily: 'InterSemiBold';
                                        color: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                                        onTap: [ dispatch value: #changeTheme ];
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: 'Help';
                                    alignment: #end;
                                    verticalAlignment: #center;
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    underline;
                                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/' } ];
                                    yourself);
                            yourself);
                            yourself);
                    yourself);
                    yourself
        ]
        ifFalse: [
            VerticalStack new
                    equalChildren: true;
                    spacing: 0;
                    userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '#0F766E';
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'MyApp';
                            margin: '20,0,0,0';
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'InterBold';
                            color: '#FFFFFF';
                            yourself);
                    yourself);
                    add: (ScrollView new
                        row: 1;
                        column: 0;
                        rowWeight: 0.8;
                        add: (VerticalStack new
                            spacing: 16;
                            padding: '20,8,20,24';
                            add: (VerticalStack new
                                spacing: 6;
                                add: (Label new
                                    text: 'GETTEMPLATECHILD';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 1.2;
                                    color: '#FFFFFF';
                                    yourself);
                                add: (Label new text: 'Change template at runtime'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'Tap the theme button in the footer to swap templates. OnApplyTemplate gets the footer label with GetTemplateChild and changes its text.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            add: (Card new
                                padding: 10;
                                cornerRadius: 24;
                                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                                row: 1;
                                column: 0;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    margin: 10;
                                    spacing: 12;
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter username';
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter password';
                                        isPassword: true;
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (Button new
                                        text: 'Login';
                                        padding: '20,12';
                                        cornerRadius: 14;
                                        minHeight: 48;
                                        backgroundColor: '#FFFFFF';
                                        fontSize: 16;
                                        fontFamily: 'InterSemiBold';
                                        foregroundColor: '#0F766E';
                                        alignment: #stretch;
                                        minimumWidth: 48;
                                        yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '#0F766E';
                            row: 2;
                            column: 0;
                            borderThickness: 0;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '20,0';
                            add: (Overlay new
                                add: (Card new
                                    cornerRadius: 18;
                                    backgroundColor: '#FFFFFF';
                                    alignment: #start;
                                    verticalAlignment: #center;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    add: (Label new
                                        text: (((model at: #originalTemplate) == true) ifTrue: [ 'Teal Theme' ] ifFalse: [ 'Violet Theme' ]);
                                        padding: '14,8';
                                        fontSize: 15;
                                        fontFamily: 'InterSemiBold';
                                        color: '#0F766E';
                                        onTap: [ dispatch value: #changeTheme ];
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: 'Help';
                                    alignment: #end;
                                    verticalAlignment: #center;
                                    color: '#FFFFFF';
                                    underline;
                                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/' } ];
                                    yourself);
                            yourself);
                            yourself);
                    yourself);
                    yourself
        ])
]

AccessTemplateElementPageApp >> headerFooterChrome: body model: model [
    <protocol: 'ui-views'>
    | bar ink buttonInk |
    ((model at: #originalTemplate) == true)
        ifTrue: [
            bar := '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}'.
            ink := '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'.
            buttonInk := '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}'
        ]
        ifFalse: [
            bar := '#0F766E'.
            ink := '#FFFFFF'.
            buttonInk := '#0F766E'
        ].
    ^ body
]

"Migrated from MAUI BindToViewModelPage.xaml + PeopleViewModel"
SmalltalkMVUApp subclass: #BindToViewModelPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

BindToViewModelPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #people -> #( #{ #name -> 'John Doe'. #description -> 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.' } #{ #name -> 'Jane Doe'. #description -> 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.' } #{ #name -> '.NET Bot'. #description -> 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.' } ).
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

BindToViewModelPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #deletePerson -> [
            model at: #people putImmutable: ((model at: #people) select: [ :item | ((((item at: #name) asString) = ((msg at: #value)) asString) not) ])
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

BindToViewModelPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #bindToViewModel;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'RELATIVESOURCE ANCESTORTYPE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Bind to a viewmodel'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The template binds to each CardView, while Delete binds to the PeopleViewModel''s DeletePersonCommand. Tap Delete to remove a person.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 20;
                row: 1;
                column: 0;
                add: (self bindableRows: (model at: #people) dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

BindToViewModelPageApp >> bindableRows: items dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ items inject: (VerticalStack new spacing: 20; yourself) into: [ :col :item |
        col add: (self bindableRow: item dispatch: dispatch)
    ]
]

BindToViewModelPageApp >> bindableRow: item dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
                        padding: 16;
                        cornerRadius: 20;
                        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                        alignment: #stretch;
                        verticalAlignment: #center;
                        borderColor: '#7C5CFF';
                        borderThickness: 1;
                        shadowColor: 'Black';
                        shadowOpacity: 0.12;
                        shadowRadius: 16;
                        shadowOffset: '0,6';
                        add: (Grid new
                            columns: 1;
                            rows: 3;
                            columnWidths: '*';
                            rowHeights: '75,4,auto';
                            spacing: 8;
                            add: (Overlay new
                                add: (Label new
                                    text: (item at: #name) asString;
                                    alignment: #start;
                                    verticalAlignment: #center;
                                    fontSize: 20;
                                    bold;
                                    fontFamily: 'InterRegular';
                                    color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                    yourself);
                                add: (Button new
                                    text: 'Delete';
                                    padding: '20,12';
                                    cornerRadius: 14;
                                    minHeight: 48;
                                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                    alignment: #end;
                                    verticalAlignment: #center;
                                    fontSize: 16;
                                    fontFamily: 'InterSemiBold';
                                    foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    minimumWidth: 48;
                                    onTap: [ dispatch value: #{ #type -> #deletePerson. #value -> (item at: #name) } ];
                                    yourself);
                            yourself);
                            add: (Card new
                                height: 2;
                                backgroundColor: '#7C5CFF';
                                alignment: #stretch;
                                row: 1;
                                column: 0;
                                borderThickness: 0;
                                yourself);
                            add: (Label new
                                text: (item at: #description) asString;
                                alignment: #stretch;
                                verticalAlignment: #stretch;
                                row: 2;
                                column: 0;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            yourself);
                        yourself
]

"Migrated from MAUI ContentPresenterPage.xaml + ContentPresenterPageViewModel"
SmalltalkMVUApp subclass: #ContentPresenterPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ContentPresenterPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #status -> 'Light theme'.
        #originalTemplate -> true.
        #isDarkTheme -> false
    }
]

ContentPresenterPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #tapped -> [
            model at: #status putImmutable: 'tapped fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #changeTheme -> [
            | next |
            next := model at: #originalTemplate putImmutable: (((model at: #originalTemplate) == true) ifTrue: [ false ] ifFalse: [ true ]).
            next at: #status putImmutable: 'Theme'
        ].
        #_ -> [ model ]
    }
]

ContentPresenterPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ (((model at: #originalTemplate) == true)
        ifTrue: [
            VerticalStack new
        pageKey: #contentPresenter;
                    equalChildren: true;
                    spacing: 0;
                    userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'MyApp';
                            margin: '20,0,0,0';
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'InterBold';
                            color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                            yourself);
                    yourself);
                    add: (ScrollView new
                        row: 1;
                        column: 0;
                        rowWeight: 0.8;
                        add: (VerticalStack new
                            spacing: 16;
                            padding: '20,8,20,24';
                            add: (VerticalStack new
                                spacing: 6;
                                add: (Label new
                                    text: 'TEMPLATED PAGE';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 1.2;
                                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                    yourself);
                                add: (Label new text: 'ContentPresenter'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'The page''s template draws the MyApp header and footer. This content appears where the template places its ContentPresenter.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            add: (Card new
                                padding: 10;
                                cornerRadius: 24;
                                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                                row: 1;
                                column: 0;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    margin: 10;
                                    spacing: 12;
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter username';
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter password';
                                        isPassword: true;
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (Button new
                                        text: 'Login';
                                        padding: '20,12';
                                        cornerRadius: 14;
                                        minHeight: 48;
                                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                        fontSize: 16;
                                        fontFamily: 'InterSemiBold';
                                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                                        alignment: #stretch;
                                        minimumWidth: 48;
                                        yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                            row: 2;
                            column: 0;
                            borderThickness: 0;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '20,0';
                            add: (Overlay new
                                add: (Card new
                                    cornerRadius: 18;
                                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                    alignment: #start;
                                    verticalAlignment: #center;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    add: (Label new
                                        text: 'Change Theme';
                                        padding: '14,8';
                                        fontSize: 15;
                                        fontFamily: 'InterSemiBold';
                                        color: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                                        onTap: [ dispatch value: #changeTheme ];
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: 'Help';
                                    alignment: #end;
                                    verticalAlignment: #center;
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    underline;
                                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/' } ];
                                    yourself);
                            yourself);
                            yourself);
                    yourself);
                    yourself
        ]
        ifFalse: [
            VerticalStack new
                    equalChildren: true;
                    spacing: 0;
                    userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '#0F766E';
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'MyApp';
                            margin: '20,0,0,0';
                            verticalAlignment: #center;
                            fontSize: 24;
                            fontFamily: 'InterBold';
                            color: '#FFFFFF';
                            yourself);
                    yourself);
                    add: (ScrollView new
                        row: 1;
                        column: 0;
                        rowWeight: 0.8;
                        add: (VerticalStack new
                            spacing: 16;
                            padding: '20,8,20,24';
                            add: (VerticalStack new
                                spacing: 6;
                                add: (Label new
                                    text: 'TEMPLATED PAGE';
                                    fontSize: 12;
                                    fontFamily: 'InterSemiBold';
                                    characterSpacing: 1.2;
                                    color: '#FFFFFF';
                                    yourself);
                                add: (Label new text: 'ContentPresenter'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                add: (Label new text: 'The page''s template draws the MyApp header and footer. This content appears where the template places its ContentPresenter.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                yourself);
                            add: (Card new
                                padding: 10;
                                cornerRadius: 24;
                                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                                row: 1;
                                column: 0;
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 1;
                                add: (VerticalStack new
                                    margin: 10;
                                    spacing: 12;
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter username';
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (TextField new
                                        minHeight: 44;
                                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                                        placeholder: 'Enter password';
                                        isPassword: true;
                                        fontSize: 16;
                                        fontFamily: 'InterRegular';
                                        foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                        placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                                        yourself);
                                    add: (Button new
                                        text: 'Login';
                                        padding: '20,12';
                                        cornerRadius: 14;
                                        minHeight: 48;
                                        backgroundColor: '#FFFFFF';
                                        fontSize: 16;
                                        fontFamily: 'InterSemiBold';
                                        foregroundColor: '#0F766E';
                                        alignment: #stretch;
                                        minimumWidth: 48;
                                        yourself);
                                    yourself);
                                yourself);
                            yourself);
                        yourself);
                    add: (Overlay new
                        rowWeight: 0.1;
                        add: (Card new
                            backgroundColor: '#0F766E';
                            row: 2;
                            column: 0;
                            borderThickness: 0;
                            yourself);
                        add: (VerticalStack new
                            spacing: 8;
                            padding: '20,0';
                            add: (Overlay new
                                add: (Card new
                                    cornerRadius: 18;
                                    backgroundColor: '#FFFFFF';
                                    alignment: #start;
                                    verticalAlignment: #center;
                                    borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                    borderThickness: 0;
                                    add: (Label new
                                        text: 'Change Theme';
                                        padding: '14,8';
                                        fontSize: 15;
                                        fontFamily: 'InterSemiBold';
                                        color: '#0F766E';
                                        onTap: [ dispatch value: #changeTheme ];
                                        yourself);
                                    yourself);
                                add: (Label new
                                    text: 'Help';
                                    alignment: #end;
                                    verticalAlignment: #center;
                                    color: '#FFFFFF';
                                    underline;
                                    onTap: [ dispatch value: #{ #type -> #openUrl. #value -> 'https://learn.microsoft.com/dotnet/maui/' } ];
                                    yourself);
                            yourself);
                            yourself);
                    yourself);
                    yourself
        ])
]

ContentPresenterPageApp >> headerFooterChrome: body model: model [
    <protocol: 'ui-views'>
    | bar ink buttonInk |
    ((model at: #originalTemplate) == true)
        ifTrue: [
            bar := '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}'.
            ink := '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'.
            buttonInk := '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}'
        ]
        ifFalse: [
            bar := '#0F766E'.
            ink := '#FFFFFF'.
            buttonInk := '#0F766E'
        ].
    ^ body
]

"Migrated from MAUI ControlTemplateStylePage.xaml + ControlTemplateStylePageViewModel"
SmalltalkMVUApp subclass: #ControlTemplateStylePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ControlTemplateStylePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ControlTemplateStylePageApp >> update: msg model: model [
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

ControlTemplateStylePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #controlTemplateStyle;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'IMPLICIT STYLE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Template in a style'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'An implicit Style sets the ControlTemplate of every CardView on this page, so the cards don''t set it themselves.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 20;
                row: 1;
                column: 0;
                add: (Card new
                    padding: 16;
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#0284C7';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#0284C7';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'man.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'John Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#0284C7';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#EC4899';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#EC4899';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'woman.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'Jane Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#EC4899';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#7C5CFF';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#7C5CFF';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'dotnet_bot.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: '.NET Bot';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#7C5CFF';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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

"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #MainPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

MainPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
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
                                text: 'Control templates';
                                row: 1;
                                column: 0;
                                columnSpan: 2;
                                fontSize: 28;
                                fontFamily: 'InterBold';
                                color: '#FFFFFF';
                                yourself);
                            add: (Label new
                                text: 'Define the visual structure of custom controls and pages.';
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
                text: 'TEMPLATED CONTROLS';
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #templateBindingCardView } ];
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
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'TemplateBinding'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Template parameters with TemplateBinding'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #relativeSourceBindingCardView } ];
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
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'RelativeSource binding'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Bind to the TemplatedParent'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #controlTemplateStyle } ];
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
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Template in a style'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'An implicit Style sets ControlTemplate'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #replaceTemplateCardView } ];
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
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Redefine a control''s UI'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Replace a ContentView''s XAML UI'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #bindToViewModel } ];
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
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Bind to a viewmodel'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'RelativeSource AncestorType in a template'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            add: (Label new
                text: 'TEMPLATED PAGES';
                margin: '4,14,4,0';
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #contentPresenter } ];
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
                        backgroundColor: '#0D9488';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'ContentPresenter'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'Show page content inside a template'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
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
                onTap: [ dispatch value: #{ #type -> #pushPage. #value -> #accessTemplateElement } ];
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
                        backgroundColor: '#0D9488';
                        add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: #white; alignment: #center; yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 2;
                        column: 1;
                        verticalAlignment: #center;
                        add: (Label new text: 'Change template at runtime'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                        add: (Label new text: 'GetTemplateChild in OnApplyTemplate'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                        yourself);
                    add: (Label new text: ''; fontFamily: 'MaterialIcons'; fontSize: 22; color: '#6B6682'; alignment: #center; margin: '0,0,-5,0'; column: 2; verticalAlignment: #center; yourself);
                    yourself);
                yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI RelativeSourceBindingCardViewPage.xaml + RelativeSourceBindingCardViewPageViewModel"
SmalltalkMVUApp subclass: #RelativeSourceBindingCardViewPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

RelativeSourceBindingCardViewPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

RelativeSourceBindingCardViewPageApp >> update: msg model: model [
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

RelativeSourceBindingCardViewPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #relativeSourceBindingCardView;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'CONTROLTEMPLATE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'RelativeSource binding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The template''s root Border sets its BindingContext to the TemplatedParent, so ordinary Bindings resolve against each CardView.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 20;
                row: 1;
                column: 0;
                add: (Card new
                    padding: 16;
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#0284C7';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#0284C7';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'man.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'John Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#0284C7';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#EC4899';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#EC4899';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'woman.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'Jane Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#EC4899';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#7C5CFF';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#7C5CFF';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'dotnet_bot.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: '.NET Bot';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#7C5CFF';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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

"Migrated from MAUI ReplaceTemplateCardViewPage.xaml + ReplaceTemplateCardViewPageViewModel"
SmalltalkMVUApp subclass: #ReplaceTemplateCardViewPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ReplaceTemplateCardViewPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ReplaceTemplateCardViewPageApp >> update: msg model: model [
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

ReplaceTemplateCardViewPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #replaceTemplateCardView;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'CONTROLTEMPLATE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Redefine a control''s UI'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'CardViewUI defines its own card UI in XAML. A ControlTemplate replaces it with a compact row for dense lists.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                    spacing: 20;
                    add: (Grid new
                        columns: 2;
                        rows: 1;
                        columnWidths: '100,*';
                        rowHeights: '100';
                        spacing: 16;
                        add: (Card new
                            padding: 12;
                            cornerRadius: 20;
                            width: 100;
                            height: 100;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            add: (Image new source: 'man.png'; aspectFit; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            add: (Label new
                                text: 'John Doe';
                                fontSize: 22;
                                bold;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        yourself);
                    add: (Grid new
                        columns: 2;
                        rows: 1;
                        columnWidths: '100,*';
                        rowHeights: '100';
                        spacing: 16;
                        add: (Card new
                            padding: 12;
                            cornerRadius: 20;
                            width: 100;
                            height: 100;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            add: (Image new source: 'woman.png'; aspectFit; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            add: (Label new
                                text: 'Jane Doe';
                                fontSize: 22;
                                bold;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        yourself);
                    add: (Grid new
                        columns: 2;
                        rows: 1;
                        columnWidths: '100,*';
                        rowHeights: '100';
                        spacing: 16;
                        add: (Card new
                            padding: 12;
                            cornerRadius: 20;
                            width: 100;
                            height: 100;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            add: (Image new source: 'dotnet_bot.png'; aspectFit; yourself);
                            yourself);
                        add: (VerticalStack new
                            spacing: 4;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            add: (Label new
                                text: '.NET Bot';
                                fontSize: 22;
                                bold;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);
                            add: (Label new text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI TemplateBindingCardViewPage.xaml + TemplateBindingCardViewPageViewModel"
SmalltalkMVUApp subclass: #TemplateBindingCardViewPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TemplateBindingCardViewPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

TemplateBindingCardViewPageApp >> update: msg model: model [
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

TemplateBindingCardViewPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #templateBindingCardView;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'CONTROLTEMPLATE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'TemplateBinding'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The template binds to each CardView''s properties with TemplateBinding, so every card shows its own title, colors, and avatar.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (VerticalStack new
                spacing: 20;
                row: 1;
                column: 0;
                add: (Card new
                    padding: 16;
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#0284C7';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#0284C7';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'man.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'John Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#0284C7';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#EC4899';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#EC4899';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'woman.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: 'Jane Doe';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#EC4899';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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
                    cornerRadius: 20;
                    backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                    alignment: #stretch;
                    verticalAlignment: #center;
                    borderColor: '#7C5CFF';
                    borderThickness: 1;
                    shadowColor: 'Black';
                    shadowOpacity: 0.12;
                    shadowRadius: 16;
                    shadowOffset: '0,6';
                    add: (Grid new
                        columns: 2;
                        rows: 3;
                        columnWidths: '75,*';
                        rowHeights: '75,4,auto';
                        spacing: 8;
                        add: (Card new
                            cornerRadius: 30;
                            width: 60;
                            height: 60;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #center;
                            verticalAlignment: #center;
                            borderColor: '#7C5CFF';
                            borderThickness: 2;
                            padding: 0;
                            add: (Image new source: 'dotnet_bot.png'; width: 40; height: 40; aspectFit; yourself);
                            yourself);
                        add: (Label new
                            text: '.NET Bot';
                            alignment: #start;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            fontSize: 20;
                            bold;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            yourself);
                        add: (Card new
                            height: 2;
                            backgroundColor: '#7C5CFF';
                            alignment: #stretch;
                            row: 1;
                            column: 0;
                            columnSpan: 2;
                            borderThickness: 0;
                            yourself);
                        add: (Label new
                            text: 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.';
                            alignment: #stretch;
                            verticalAlignment: #stretch;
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

"NavigationPage PushAsync / PopAsync — ControlTemplateDemosApp."
SmalltalkMVUApp subclass: #ControlTemplateDemosApp
    instanceVariableNames: ''
    classVariableNames: ''.

ControlTemplateDemosApp >> init [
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
        #originalTemplate -> true.
        #status -> 'Light theme'.
        #people -> #( #{ #name -> 'John Doe'. #description -> 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla elit dolor, convallis non interdum.' } #{ #name -> 'Jane Doe'. #description -> 'Phasellus eu convallis mi. In tempus augue eu dignissim fermentum. Morbi ut lacus vitae eros lacinia.' } #{ #name -> '.NET Bot'. #description -> 'Aliquam sagittis, odio lacinia fermentum dictum, mi erat scelerisque erat, quis aliquet arcu.' } ).
        #navReady -> true
    }
]

ControlTemplateDemosApp >> update: msg model: model [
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
                    NavStackChrome withNav: #push model: (next at: #stack putImmutable: (stack addImmutable: #accessTemplateElement))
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
            next := model at: #stack putImmutable: (stack addImmutable: dest).
            NavStackChrome withNav: #push model: next
        ].
        #_ -> [ self forwardPage: page msg: msg model: model ]
    }
]

ControlTemplateDemosApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | stack page body |
    stack := model at: #stack.
    page := stack at: (stack size).
    body := (page asString) match: #{
        #accessTemplateElement -> [ AccessTemplateElementPageApp new view: model dispatch: dispatch ].
        #bindToViewModel -> [ BindToViewModelPageApp new view: model dispatch: dispatch ].
        #contentPresenter -> [ ContentPresenterPageApp new view: model dispatch: dispatch ].
        #controlTemplateStyle -> [ ControlTemplateStylePageApp new view: model dispatch: dispatch ].
        #main -> [ MainPageApp new view: model dispatch: dispatch ].
        #relativeSourceBindingCardView -> [ RelativeSourceBindingCardViewPageApp new view: model dispatch: dispatch ].
        #replaceTemplateCardView -> [ ReplaceTemplateCardViewPageApp new view: model dispatch: dispatch ].
        #templateBindingCardView -> [ TemplateBindingCardViewPageApp new view: model dispatch: dispatch ].
        #_ -> [ AccessTemplateElementPageApp new view: model dispatch: dispatch ]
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

ControlTemplateDemosApp >> navBar: model dispatch: dispatch [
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

ControlTemplateDemosApp >> hidesNavBar: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'main') ifTrue: [ ^ true ].
    ^ false
]

ControlTemplateDemosApp >> pageTitle: page [
    <protocol: 'mvu-helpers'>
    | name |
    name := page asString.
    (name = 'accessTemplateElement') ifTrue: [ ^ 'Change template at runtime' ].
    (name = 'bindToViewModel') ifTrue: [ ^ 'Bind to a viewmodel' ].
    (name = 'contentPresenter') ifTrue: [ ^ 'ContentPresenter' ].
    (name = 'controlTemplateStyle') ifTrue: [ ^ 'Template in a style' ].
    (name = 'main') ifTrue: [ ^ 'Control templates' ].
    (name = 'relativeSourceBindingCardView') ifTrue: [ ^ 'RelativeSource binding' ].
    (name = 'replaceTemplateCardView') ifTrue: [ ^ 'Redefine a control''s UI' ].
    (name = 'templateBindingCardView') ifTrue: [ ^ 'TemplateBinding' ].
    ^ name
]
ControlTemplateDemosApp >> forwardPage: page msg: msg model: model [
    <protocol: 'mvu-lifecycle'>
    ^ (page asString) match: #{
        #accessTemplateElement -> [ AccessTemplateElementPageApp new update: msg model: model ].
        #bindToViewModel -> [ BindToViewModelPageApp new update: msg model: model ].
        #contentPresenter -> [ ContentPresenterPageApp new update: msg model: model ].
        #controlTemplateStyle -> [ ControlTemplateStylePageApp new update: msg model: model ].
        #main -> [ MainPageApp new update: msg model: model ].
        #relativeSourceBindingCardView -> [ RelativeSourceBindingCardViewPageApp new update: msg model: model ].
        #replaceTemplateCardView -> [ ReplaceTemplateCardViewPageApp new update: msg model: model ].
        #templateBindingCardView -> [ TemplateBindingCardViewPageApp new update: msg model: model ].
        #_ -> [ model ]
    }
]

