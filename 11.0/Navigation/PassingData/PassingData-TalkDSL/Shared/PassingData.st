"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #PassingDataApp
    instanceVariableNames: ''
    classVariableNames: ''.

PassingDataApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

PassingDataApp >> update: msg model: model [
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

PassingDataApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'PASS DATA · PAGE CONSTRUCTOR';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Main Page'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'The app passed the launch time to this page''s constructor. Tap Next Page to pass a contact to the next page as its BindingContext.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                        spacing: 12;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '•';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Passed to the constructor';
                                verticalAlignment: #center;
                                fontSize: 17;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);                            yourself);
                        add: (Card new
                            padding: '8,4';
                            cornerRadius: 8;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #start;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            add: (Label new text: 'new MainPage(string date)'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                            yourself);
                        yourself);
                    add: (Spacer new height: 1; height: 1; minLength: 1; yourself);
                    add: (VerticalStack new
                        spacing: 4;
                        add: (Label new text: 'Date'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                        add: (Label new text: ''; fontSize: 22; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: 'Next Page';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                alignment: #stretch;
                minimumWidth: 48;
                onTap: [ dispatch value: #navigateButtonClicked ];
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI SecondPage.xaml + SecondPageViewModel"
SmalltalkMVUApp subclass: #SecondPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SecondPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #initials -> ''.
        #name -> ''.
        #age -> ''.
        #occupation -> ''.
        #country -> ''.
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

SecondPageApp >> update: msg model: model [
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

SecondPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #second;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'PASS DATA · BINDINGCONTEXT';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    yourself);
                add: (Label new text: 'Second Page'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                add: (Label new text: 'Main Page set this page''s BindingContext to a Contact before pushing it. The labels below bind to its properties.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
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
                        spacing: 12;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '•';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (Label new
                                text: 'Passed as BindingContext';
                                verticalAlignment: #center;
                                fontSize: 17;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);                            yourself);
                        add: (Card new
                            padding: '8,4';
                            cornerRadius: 8;
                            backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                            alignment: #start;
                            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                            borderThickness: 0;
                            add: (Label new text: 'secondPage.BindingContext = contact'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}'; yourself);
                            yourself);
                        yourself);
                    add: (Spacer new height: 1; height: 1; minLength: 1; yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 28;
                                width: 56;
                                height: 56;
                                backgroundColor: '#4521C2';
                                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: (model at: #initials) asString;
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 20;
                                    fontFamily: 'InterSemiBold';
                                    color: '#FFFFFF';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 2;
                                verticalAlignment: #center;
                                add: (Label new text: 'Name'; fontSize: 13; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                                add: (Label new text: (model at: #name) asString; fontSize: 22; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                                yourself);                            yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (DockPanel new
                            spacing: 16;
                            add: (Label new
                                dock: #left;
                                text: 'Age';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #age) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);                            yourself);
                        add: (Spacer new height: 1; height: 1; minLength: 1; yourself);
                        add: (DockPanel new
                            spacing: 16;
                            add: (Label new
                                dock: #left;
                                text: 'Occupation';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #occupation) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);                            yourself);
                        add: (Spacer new height: 1; height: 1; minLength: 1; yourself);
                        add: (DockPanel new
                            spacing: 16;
                            add: (Label new
                                dock: #left;
                                text: 'Country';
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterRegular';
                                color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                                yourself);
                            add: (Label new
                                text: (model at: #country) asString;
                                alignment: #end;
                                verticalAlignment: #center;
                                fontSize: 16;
                                fontFamily: 'InterSemiBold';
                                color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                                yourself);                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: 'Previous Page';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                alignment: #stretch;
                minimumWidth: 48;
                onTap: [ dispatch value: #navigateButtonClicked ];
                yourself);
            yourself);
        yourself
]
