"Migrated from MAUI MainPage.xaml + MainPageViewModel"
SmalltalkMVUApp subclass: #ContextMenuSampleApp
    instanceVariableNames: ''
    classVariableNames: ''.

ContextMenuSampleApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'
    }
]

ContextMenuSampleApp >> update: msg model: model [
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

ContextMenuSampleApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #main;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            spacing: 16;
            padding: '20,16,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        spacing: 12;
                        add: (Image new
                            dock: #right;
                            source: 'dotnet_bot.png';
                            height: 56;
                            verticalAlignment: #center;
                            row: 0;
                            column: 1;
                            aspectFit;
                            yourself);
                        add: (VerticalStack new
                            spacing: 6;
                            verticalAlignment: #end;
                            add: (Label new
                                text: 'CONTEXTFLYOUT';
                                fontSize: 12;
                                fontFamily: 'InterSemiBold';
                                characterSpacing: 1.2;
                                color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                                yourself);
                            add: (Label new text: 'Add a comment'; fontSize: 28; fontFamily: 'InterBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                            yourself);                        yourself);
                    yourself);
                add: (Label new text: 'Right-click the editor to open its MenuFlyout, then make the text bigger or smaller, or clear it.'; fontSize: 16; fontFamily: 'InterRegular'; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
                yourself);
            add: (Card new
                padding: '14,10';
                cornerRadius: 12;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                row: 1;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 8;
                    add: (DockPanel new
                        spacing: 10;
                        add: (Label new
                            dock: #left;
                            text: '•';
                            alignment: #center;
                            verticalAlignment: #start;
                            fontSize: 20;
                            fontFamily: 'MaterialIcons';
                            color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            yourself);
                        add: (Label new
                            text: 'Context menus appear on Windows and Mac Catalyst. Menu item icons show on Windows only. Hover over Save to see its tooltip.';
                            row: 0;
                            column: 1;
                            fontSize: 14;
                            fontFamily: 'InterRegular';
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
                row: 2;
                column: 0;
                borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 16;
                    add: (Card new
                        padding: '8,4';
                        cornerRadius: 14;
                        backgroundColor: '{AppThemeBinding Light=#EAE7F3, Dark=#2A2737}';
                        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        borderThickness: 1;
                        add: (TextField new
                            text: (model at: #comment) asString;
                            minHeight: 120;
                            backgroundColor: #transparent;
                            multiline: true;
                            onChange: [ :val | dispatch value: #{ #type -> #setComment. #value -> val } ];
                            focusKey: #comment;
                            placeholder: 'Type here. Right-click for options.';
                            fontSize: 16;
                            fontFamily: 'InterRegular';
                            foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                            placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                            yourself);
                        yourself);
                    add: (Button new
                        text: 'Save';
                        padding: '20,12';
                        cornerRadius: 14;
                        minHeight: 48;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                        alignment: #start;
                        fontSize: 16;
                        fontFamily: 'InterSemiBold';
                        foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                        contentLayout: #left;
                        contentSpacing: 8;
                        minimumWidth: 48;
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]
