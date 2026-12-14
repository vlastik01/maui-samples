"WorkingWithPopups — TabbedPage + DisplayAlert / ActionSheet / Prompt (ModalLayer)."
SmalltalkMVUApp subclass: #WorkingWithPopupsApp
    instanceVariableNames: ''
    classVariableNames: ''.

WorkingWithPopupsApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #selectedTab -> #alerts.
        #alertResult -> 'No alert shown yet.'.
        #actionResult -> 'No action sheet shown yet.'.
        #question1Result -> 'Not answered yet.'.
        #question2Result -> 'Not answered yet.'.
        #popupKind -> #none.
        #popupTitle -> ''.
        #popupMessage -> ''.
        #popupAccept -> 'OK'.
        #popupCancel -> 'Cancel'.
        #popupActions -> #( ).
        #popupDestructive -> ''.
        #promptValue -> ''.
        #isDarkTheme -> false
    }
]

WorkingWithPopupsApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType next |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectAlerts -> [ model at: #selectedTab putImmutable: #alerts ].
        #selectActionSheets -> [ model at: #selectedTab putImmutable: #actionSheets ].
        #selectPrompts -> [ model at: #selectedTab putImmutable: #prompts ].
        #alertSimpleClicked -> [
            next := model at: #popupKind putImmutable: #alertSimple.
            next := next at: #popupTitle putImmutable: 'Alert'.
            next := next at: #popupMessage putImmutable: 'You have been alerted'.
            next at: #popupAccept putImmutable: 'OK'
        ].
        #alertYesNoClicked -> [
            next := model at: #popupKind putImmutable: #alertYesNo.
            next := next at: #popupTitle putImmutable: 'Question?'.
            next := next at: #popupMessage putImmutable: 'Would you like to play a game'.
            next := next at: #popupAccept putImmutable: 'Yes'.
            next at: #popupCancel putImmutable: 'No'
        ].
        #actionSheetSimpleClicked -> [
            next := model at: #popupKind putImmutable: #actionSimple.
            next := next at: #popupTitle putImmutable: 'ActionSheet: Send to?'.
            next := next at: #popupCancel putImmutable: 'Cancel'.
            next := next at: #popupDestructive putImmutable: ''.
            next at: #popupActions putImmutable: (((#( ) addImmutable: 'Email') addImmutable: 'Twitter') addImmutable: 'Facebook')
        ].
        #actionSheetCancelDeleteClicked -> [
            next := model at: #popupKind putImmutable: #actionDelete.
            next := next at: #popupTitle putImmutable: 'ActionSheet: SavePhoto?'.
            next := next at: #popupCancel putImmutable: 'Cancel'.
            next := next at: #popupDestructive putImmutable: 'Delete'.
            next at: #popupActions putImmutable: ((#( ) addImmutable: 'Photo Roll') addImmutable: 'Email')
        ].
        #question1ButtonClicked -> [
            next := model at: #popupKind putImmutable: #prompt1.
            next := next at: #popupTitle putImmutable: 'Question 1'.
            next := next at: #popupMessage putImmutable: 'What''s your name?'.
            next at: #promptValue putImmutable: ''
        ].
        #question2ButtonClicked -> [
            next := model at: #popupKind putImmutable: #prompt2.
            next := next at: #popupTitle putImmutable: 'Question 2'.
            next := next at: #popupMessage putImmutable: 'What''s 5 + 5?'.
            next at: #promptValue putImmutable: '10'
        ].
        #setPromptValue -> [ model at: #promptValue putImmutable: (msg at: #value) ].
        #popupAccept -> [
            | kind |
            kind := (model at: #popupKind) asString.
            (kind = 'alertSimple') ifTrue: [
                next := model at: #alertResult putImmutable: 'The alert was closed.'.
                ^ next at: #popupKind putImmutable: #none
            ].
            (kind = 'alertYesNo') ifTrue: [
                next := model at: #alertResult putImmutable: 'Answer: true (Yes)'.
                ^ next at: #popupKind putImmutable: #none
            ].
            (kind = 'prompt1') ifTrue: [
                | name |
                name := (model at: #promptValue) asString.
                next := model.
                (name size > 0) ifTrue: [
                    next := next at: #question1Result putImmutable: ('Hello ' , name , '.')
                ].
                ^ next at: #popupKind putImmutable: #none
            ].
            (kind = 'prompt2') ifTrue: [
                | ans |
                ans := (model at: #promptValue) asString.
                next := model.
                (ans size > 0) ifTrue: [
                    next := next at: #question2Result putImmutable: ((ans = '10') ifTrue: [ 'Correct.' ] ifFalse: [ 'Incorrect.' ])
                ].
                ^ next at: #popupKind putImmutable: #none
            ].
            model at: #popupKind putImmutable: #none
        ].
        #popupCancel -> [
            | kind |
            kind := (model at: #popupKind) asString.
            (kind = 'alertYesNo') ifTrue: [
                next := model at: #alertResult putImmutable: 'Answer: false (No, or dismissed)'.
                ^ next at: #popupKind putImmutable: #none
            ].
            ((kind = 'actionSimple') or: [ kind = 'actionDelete' ]) ifTrue: [
                next := model at: #actionResult putImmutable: 'Canceled, or dismissed without a choice.'.
                ^ next at: #popupKind putImmutable: #none
            ].
            model at: #popupKind putImmutable: #none
        ].
        #popupAction -> [
            | action |
            action := (msg at: #value) asString.
            next := model at: #actionResult putImmutable: ('Action: ' , action).
            next at: #popupKind putImmutable: #none
        ].
        #popupDestructive -> [
            next := model at: #actionResult putImmutable: 'Action: Delete'.
            next at: #popupKind putImmutable: #none
        ].
        #_ -> [ model ]
    }
]

WorkingWithPopupsApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | body |
    "MAUI TabbedPage: page scroll fills; floating pill tab bar docked at bottom."
    body := DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self tabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self pageBody: model dispatch: dispatch);
        yourself.
    ((model at: #popupKind) asString = 'none') ifTrue: [ ^ body ].
    ^ Overlay new
        add: body;
        add: (self popupLayer: model dispatch: dispatch);
        yourself
]

WorkingWithPopupsApp >> pageBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab |
    tab := (model at: #selectedTab) asString.
    (tab = 'actionSheets') ifTrue: [ ^ self actionSheetsView: model dispatch: dispatch ].
    (tab = 'prompts') ifTrue: [ ^ self promptsView: model dispatch: dispatch ].
    ^ self alertsView: model dispatch: dispatch
]

WorkingWithPopupsApp >> tabBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab |
    tab := (model at: #selectedTab) asString.
    "Mac Catalyst TabbedPage: centered floating pill (not a full-bleed bar)."
    ^ VerticalStack new
        spacing: 0;
        padding: '16,8,16,16';
        backgroundColor: '#F6F5FA';
        alignment: #center;
        add: (Card new
            padding: '6,6';
            cornerRadius: 28;
            backgroundColor: '#FFFFFF';
            borderColor: '#E3E0EC';
            borderThickness: 1;
            alignment: #center;
            add: (HorizontalStack new
                spacing: 4;
                alignment: #center;
                add: (self tabItem: 'Alerts' icon: 'notification_important.png' selected: (tab = 'alerts') msg: #selectAlerts dispatch: dispatch);
                add: (self tabItem: 'ActionSheets' icon: 'list.png' selected: (tab = 'actionSheets') msg: #selectActionSheets dispatch: dispatch);
                add: (self tabItem: 'Prompts' icon: 'edit_note.png' selected: (tab = 'prompts') msg: #selectPrompts dispatch: dispatch);
                yourself);
            yourself);
        yourself
]

WorkingWithPopupsApp >> tabItem: title icon: icon selected: selected msg: msg dispatch: dispatch [
    <protocol: 'ui-views'>
    | color bg |
    color := selected ifTrue: [ '#512BD4' ] ifFalse: [ '#6B6682' ].
    bg := selected ifTrue: [ '#ECE7FF' ] ifFalse: [ '#FFFFFF' ].
    ^ Card new
        padding: '14,8';
        cornerRadius: 22;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: msg ];
        add: (VerticalStack new
            spacing: 2;
            alignment: #center;
            add: (Image new source: icon; width: 22; height: 22; tintColor: color; yourself);
            add: (Label new text: title; fontSize: 11; fontFamily: 'InterSemiBold'; color: color; alignment: #center; yourself);
            yourself);
        yourself
]

WorkingWithPopupsApp >> alertsView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #alerts;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'PAGE · DISPLAYALERTASYNC'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Alerts'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'An alert shows a message with one or two buttons. Tap a button to display it.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 20;
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'Simple alert'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'DisplayAlertAsync(title, message, cancel)'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'Alert Simple';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #alertSimpleClicked ];
                            yourself);
                        yourself);
                    add: (Card new
                        height: 1;
                        padding: 0;
                        borderThickness: 0;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'Yes or no question'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'DisplayAlertAsync(title, message, accept, cancel)'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'Alert Yes/No';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #alertYesNoClicked ];
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '20,16';
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 6;
                    add: (Label new text: 'RESULT'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (Label new text: (model at: #alertResult) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

WorkingWithPopupsApp >> actionSheetsView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #actionSheets;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'PAGE · DISPLAYACTIONSHEETASYNC'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Action sheets'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'An action sheet offers a set of choices. Tap a button to display one.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 20;
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'Choose an option'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'DisplayActionSheetAsync(title, cancel, null, buttons)'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'ActionSheet Simple';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #actionSheetSimpleClicked ];
                            yourself);
                        yourself);
                    add: (Card new
                        height: 1;
                        padding: 0;
                        borderThickness: 0;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'With a destructive option'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'DisplayActionSheetAsync(title, cancel, destruction, buttons)'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'ActionSheet Cancel/Delete';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #actionSheetCancelDeleteClicked ];
                            yourself);
                        yourself);
                    yourself);
                yourself);
            add: (Card new
                padding: '20,16';
                cornerRadius: 18;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 6;
                    add: (Label new text: 'RESULT'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (Label new text: (model at: #actionResult) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

WorkingWithPopupsApp >> promptsView: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #prompts;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'PAGE · DISPLAYPROMPTASYNC'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Prompts'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new text: 'A prompt asks for text and returns it as a string. Tap a question to answer it.'; fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 20;
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'What''s your name?'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'DisplayPromptAsync(title, message, initialValue: "")'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'Question 1';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #question1ButtonClicked ];
                            yourself);
                        add: (Label new text: (model at: #question1Result) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
                        yourself);
                    add: (Card new
                        height: 1;
                        padding: 0;
                        borderThickness: 0;
                        backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
                        yourself);
                    add: (VerticalStack new
                        spacing: 14;
                        add: (DockPanel new
                            spacing: 14;
                            add: (Card new
                                dock: #left;
                                cornerRadius: 12;
                                width: 44;
                                height: 44;
                                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                                borderThickness: 0;
                                padding: 0;
                                add: (Label new
                                    text: '';
                                    alignment: #center;
                                    verticalAlignment: #center;
                                    fontSize: 24;
                                    fontFamily: 'MaterialIcons';
                                    color: '{AppThemeBinding Light=#2A1077, Dark=#E5DEFF}';
                                    yourself);
                                yourself);
                            add: (VerticalStack new
                                spacing: 6;
                                verticalAlignment: #center;
                                add: (Label new text: 'What''s 5 + 5?'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                                add: (Card new
                                    padding: '8,5';
                                    cornerRadius: 8;
                                    backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                                    alignment: #start;
                                    borderThickness: 0;
                                    add: (Label new text: 'initialValue: "10", maxLength: 2, keyboard: Keyboard.Numeric'; fontSize: 13; fontFamily: 'Menlo'; color: '{AppThemeBinding Light=#17151F, Dark=#F8F5FF}'; yourself);
                                    yourself);
                                yourself);
                            yourself);
                        add: (Button new
                            text: 'Question 2';
                            padding: '20,12';
                            cornerRadius: 14;
                            backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                            fontSize: 16;
                            fontFamily: 'InterSemiBold';
                            foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                            alignment: #stretch;
                            onTap: [ dispatch value: #question2ButtonClicked ];
                            yourself);
                        add: (Label new text: (model at: #question2Result) asString; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

WorkingWithPopupsApp >> popupLayer: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | kind vAlign |
    kind := (model at: #popupKind) asString.
    "Action sheets pin to the bottom like MAUI / iOS; alerts and prompts stay centered."
    vAlign := ((kind = 'actionSimple') or: [ kind = 'actionDelete' ]) ifTrue: [ #end ] ifFalse: [ #center ].
    ^ ModalLayer new
        backgroundColor: '#4D000000';
        onDismiss: [ dispatch value: #popupCancel ];
        horizontalAlignment: #stretch;
        verticalAlignment: vAlign;
        add: (self popupSheet: model dispatch: dispatch);
        yourself
]

WorkingWithPopupsApp >> popupSheet: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | kind |
    kind := (model at: #popupKind) asString.
    ((kind = 'actionSimple') or: [ kind = 'actionDelete' ]) ifTrue: [
        ^ self actionSheet: model dispatch: dispatch
    ].
    ((kind = 'prompt1') or: [ kind = 'prompt2' ]) ifTrue: [
        ^ self promptSheet: model dispatch: dispatch
    ].
    ^ self alertSheet: model dispatch: dispatch
]

WorkingWithPopupsApp >> alertSheet: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | kind body |
    "Mac Catalyst DisplayAlert chrome: frosted card + full-width grey capsule actions."
    kind := (model at: #popupKind) asString.
    body := VerticalStack new
        spacing: 12;
        alignment: #stretch;
        add: (Label new
            text: (model at: #popupTitle) asString;
            fontSize: 17;
            fontFamily: 'InterBold';
            color: '#1C1C1E';
            alignment: #center;
            yourself);
        add: (Label new
            text: (model at: #popupMessage) asString;
            fontSize: 13;
            fontFamily: 'InterRegular';
            color: '#3A3A3C';
            alignment: #center;
            yourself);
        yourself.
    (kind = 'alertYesNo') ifTrue: [
        body add: (HorizontalStack new
            spacing: 8;
            equalChildren: true;
            alignment: #stretch;
            add: (Button new
                text: (model at: #popupCancel) asString;
                padding: '14,12';
                cornerRadius: 14;
                backgroundColor: '#E5E5EA';
                foregroundColor: '#1C1C1E';
                fontFamily: 'InterSemiBold';
                fontSize: 17;
                alignment: #stretch;
                onTap: [ dispatch value: #popupCancel ];
                yourself);
            add: (Button new
                text: (model at: #popupAccept) asString;
                padding: '14,12';
                cornerRadius: 14;
                backgroundColor: '#E5E5EA';
                foregroundColor: '#007AFF';
                fontFamily: 'InterSemiBold';
                fontSize: 17;
                alignment: #stretch;
                onTap: [ dispatch value: #popupAccept ];
                yourself);
            yourself)
    ].
    (kind = 'alertYesNo') ifFalse: [
        body add: (Button new
            text: (model at: #popupAccept) asString;
            padding: '14,12';
            cornerRadius: 14;
            backgroundColor: '#E5E5EA';
            foregroundColor: '#1C1C1E';
            fontFamily: 'InterSemiBold';
            fontSize: 17;
            alignment: #stretch;
            onTap: [ dispatch value: #popupAccept ];
            yourself)
    ].
    ^ Card new
        width: 270;
        padding: '20,18,20,14';
        cornerRadius: 28;
        backgroundColor: '#F2F2F7';
        borderThickness: 0;
        shadowColor: '#000000';
        shadowOpacity: 0.28;
        shadowRadius: 28;
        shadowOffset: '0,12';
        alignment: #center;
        add: body;
        yourself
]

WorkingWithPopupsApp >> actionSheet: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | rows destr |
    rows := VerticalStack new spacing: 8; yourself.
    rows add: (Label new text: (model at: #popupTitle) asString; fontSize: 15; fontFamily: 'InterSemiBold'; color: '#5B5670'; alignment: #center; yourself).
    (model at: #popupActions) inject: rows into: [ :col :action |
        col add: (Button new
            text: action asString;
            padding: '12,12';
            cornerRadius: 12;
            backgroundColor: '#FFFFFF';
            foregroundColor: '#512BD4';
            fontFamily: 'InterSemiBold';
            alignment: #stretch;
            onTap: [ dispatch value: #{ #type -> #popupAction. #value -> action } ];
            yourself)
    ].
    destr := (model at: #popupDestructive) asString.
    (destr size > 0) ifTrue: [
        rows add: (Button new
            text: destr;
            padding: '12,12';
            cornerRadius: 12;
            backgroundColor: '#FFFFFF';
            foregroundColor: '#BE123C';
            fontFamily: 'InterSemiBold';
            alignment: #stretch;
            onTap: [ dispatch value: #popupDestructive ];
            yourself)
    ].
    rows add: (Button new
        text: (model at: #popupCancel) asString;
        padding: '12,12';
        cornerRadius: 12;
        backgroundColor: '#EFEDF6';
        foregroundColor: '#17151F';
        fontFamily: 'InterSemiBold';
        alignment: #stretch;
        onTap: [ dispatch value: #popupCancel ];
        yourself).
    ^ Card new
        width: 340;
        padding: 16;
        cornerRadius: 16;
        backgroundColor: '#F6F5FA';
        alignment: #center;
        verticalAlignment: #end;
        add: rows;
        yourself
]

WorkingWithPopupsApp >> promptSheet: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ Card new
        width: 320;
        padding: 20;
        cornerRadius: 16;
        backgroundColor: '#FFFFFF';
        alignment: #center;
        add: (VerticalStack new
            spacing: 12;
            add: (Label new text: (model at: #popupTitle) asString; fontSize: 18; fontFamily: 'InterBold'; color: '#17151F'; yourself);
            add: (Label new text: (model at: #popupMessage) asString; fontSize: 15; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            add: (TextField new
                text: (model at: #promptValue) asString;
                placeholder: '';
                backgroundColor: '#EAE7F3';
                fontSize: 16;
                fontFamily: 'InterRegular';
                foregroundColor: '#17151F';
                onChange: [ :val | dispatch value: #{ #type -> #setPromptValue. #value -> val } ];
                yourself);
            add: (HorizontalStack new
                spacing: 12;
                equalChildren: true;
                add: (Button new
                    text: 'Cancel';
                    padding: '12,10';
                    cornerRadius: 10;
                    backgroundColor: '#EFEDF6';
                    foregroundColor: '#2A1077';
                    fontFamily: 'InterSemiBold';
                    alignment: #stretch;
                    onTap: [ dispatch value: #popupCancel ];
                    yourself);
                add: (Button new
                    text: 'OK';
                    padding: '12,10';
                    cornerRadius: 10;
                    backgroundColor: '#512BD4';
                    foregroundColor: '#FFFFFF';
                    fontFamily: 'InterSemiBold';
                    alignment: #stretch;
                    onTap: [ dispatch value: #popupAccept ];
                    yourself);
                yourself);
            yourself);
        yourself
]
