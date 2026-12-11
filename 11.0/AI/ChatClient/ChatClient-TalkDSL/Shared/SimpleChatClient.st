"Migrated from MAUI MainPage.xaml + ChatViewModel"
SmalltalkMVUApp subclass: #SimpleChatClientApp
    instanceVariableNames: ''
    classVariableNames: ''.

SimpleChatClientApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #inputText -> ''.
        #messages -> #( ).
        #isConfigured -> (self configured).
        #isDarkTheme -> false
    }
]

SimpleChatClientApp >> env: name [
    | value |
    value := Os env: name.
    (value == nil) ifTrue: [ ^ '' ].
    ^ value asString trim
]

SimpleChatClientApp >> configured [
    | platform endpoint key |
    platform := '' mauiDefaultDevicePlatform.
    (platform == nil) ifTrue: [ ^ false ].
    ((platform = 'MacCatalyst') or: [ platform = 'WinUI' ]) ifFalse: [ ^ false ].
    endpoint := self env: 'AZURE_OPENAI_ENDPOINT'.
    key := self env: 'AZURE_OPENAI_API_KEY'.
    ^ ((endpoint = '') not) and: [ (key = '') not ]
]

SimpleChatClientApp >> setupText [
    | platform |
    platform := '' mauiDefaultDevicePlatform.
    ((platform = 'MacCatalyst') or: [ platform = 'WinUI' ]) ifTrue: [
        ^ 'Chat isn''t set up. Set AZURE_OPENAI_ENDPOINT and AZURE_OPENAI_API_KEY (and optionally AZURE_OPENAI_MODEL), then restart the app.'
    ].
    ^ 'Chat isn''t set up on this platform. This sample talks to Azure OpenAI on Windows and Mac Catalyst, with AZURE_OPENAI_ENDPOINT and AZURE_OPENAI_API_KEY set.'
]

SimpleChatClientApp >> chatFrom: who text: text kind: kind [
    ^ #{
        #from -> who.
        #text -> text.
        #time -> ('' localShortTime).
        #kind -> kind
    }
]

SimpleChatClientApp >> chatUrl [
    | endpoint modelName |
    endpoint := self env: 'AZURE_OPENAI_ENDPOINT'.
    modelName := self env: 'AZURE_OPENAI_MODEL'.
    (modelName = '') ifTrue: [ modelName := 'gpt-4o-mini' ].
    ^ endpoint , '/openai/deployments/' , modelName , '/chat/completions?api-version=2024-08-01-preview'
]

SimpleChatClientApp >> chatHeaders [
    ^ #{ #'api-key' -> (self env: 'AZURE_OPENAI_API_KEY') }
]

SimpleChatClientApp >> chatBody: text [
    ^ '{"messages":[{"role":"user","content":"' , (text jsonEscape) , '"}]}'
]

SimpleChatClientApp >> replace: messages index: idx text: text kind: kind [
    ^ messages at: idx putImmutable: (self chatFrom: #assistant text: text kind: kind)
]

SimpleChatClientApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setInputText -> [
            model at: #inputText putImmutable: (msg at: #value)
        ].
        #send -> [
            | text messages next idx |
            text := ((model at: #inputText) asString) trim.
            (text = '') ifTrue: [ ^ model ].
            messages := (model at: #messages) addImmutable: (self chatFrom: #user text: text kind: #user).
            messages := messages addImmutable: (self chatFrom: #assistant text: '...' kind: #typing).
            idx := messages size.
            next := model at: #messages putImmutable: messages.
            next := next at: #inputText putImmutable: ''.
            ((model at: #isConfigured) == true) ifFalse: [
                ^ next at: #messages putImmutable: (self replace: messages index: idx text: 'Error: No chat client is configured. See the setup note above.' kind: #error)
            ].
            next withCmd: ((Http post: (self chatUrl) headers: (self chatHeaders) body: (self chatBody: text))
                toCmdKey: #chat
                onSuccess: [ :body | #{ #type -> #chatReply. #value -> body. #index -> idx } ]
                onError: [ :err | #{ #type -> #chatFailed. #value -> err. #index -> idx } ])
        ].
        #sendPrompt -> [
            | prompt |
            prompt := ((msg at: #value) asString) trim.
            (prompt = '') ifTrue: [ ^ model ].
            self update: #{ #type -> #send } model: (model at: #inputText putImmutable: prompt)
        ].
        #chatReply -> [
            | reply idx messages |
            reply := ((msg at: #value) asString) jsonField: 'content'.
            (reply trim = '') ifTrue: [ reply := '(no response)' ].
            idx := msg at: #index.
            messages := self replace: (model at: #messages) index: idx text: reply kind: #message.
            model at: #messages putImmutable: messages
        ].
        #chatFailed -> [
            | idx messages |
            idx := msg at: #index.
            messages := self replace: (model at: #messages) index: idx text: ('Error: ' , ((msg at: #value) asString)) kind: #error.
            model at: #messages putImmutable: messages
        ].
        #switch_Toggled -> [
            | dark |
            dark := (msg at: #value) == true.
            (model at: #isDarkTheme putImmutable: dark)
        ].
        #_ -> [ model ]
    }
]

SimpleChatClientApp >> bubble: item [
    | who kind text time user error |
    who := item at: #from.
    kind := item at: #kind.
    text := (item at: #text) asString.
    time := (item at: #time) asString.
    user := who == #user.
    error := kind == #error.
    user ifTrue: [
        ^ Card new
            padding: '14,10';
            cornerRadius: 18;
            borderThickness: 0;
            backgroundColor: '#6E3FF3';
            alignment: #end;
            add: (VerticalStack new
                spacing: 4;
                add: (Label new text: text; fontSize: 16; fontFamily: 'InterRegular'; color: '#FFFFFF'; yourself);
                add: (Label new text: time; fontSize: 11; alignment: #end; color: '#EEE9FF'; yourself);
                yourself);
            yourself
    ].
    ^ HorizontalStack new
        spacing: 10;
        alignment: #start;
        add: (Card new
            padding: 6;
            cornerRadius: 18;
            width: 36;
            height: 36;
            borderThickness: 0;
            backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
            add: (Image new source: 'robot.png'; yourself);
            yourself);
        add: (Card new
            padding: '14,10';
            cornerRadius: 18;
            borderThickness: 1;
            backgroundColor: (error ifTrue: [ '{AppThemeBinding Light=#FFE4E8, Dark=#3A1521}' ] ifFalse: [ '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}' ]);
            borderColor: (error ifTrue: [ '{AppThemeBinding Light=#FECDD3, Dark=#5B2333}' ] ifFalse: [ '{AppThemeBinding Light=#E3E0EC, Dark=#353146}' ]);
            add: (VerticalStack new
                spacing: 4;
                add: (Label new
                    text: text;
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: (error ifTrue: [ '{AppThemeBinding Light=#9F1239, Dark=#FDA4AF}' ] ifFalse: [ '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}' ]);
                    yourself);
                add: (Label new text: time; fontSize: 11; alignment: #end; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
                yourself);
            yourself);
        yourself
]

SimpleChatClientApp >> suggestionIcon: icon text: label prompt: prompt dispatch: dispatch [
    ^ Card new
        padding: 0;
        cornerRadius: 18;
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
        borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
        onTap: [ dispatch value: #{ #type -> #sendPrompt. #value -> prompt } ];
        add: (DockPanel new
            spacing: 14;
            padding: '14,12';
            add: (Card new
                padding: 7;
                cornerRadius: 12;
                width: 44;
                height: 44;
                borderThickness: 0;
                backgroundColor: '{AppThemeBinding Light=#EFEDF6, Dark=#2A2737}';
                add: (Image new source: icon; yourself);
                yourself);
            add: (Label new text: label; fontSize: 15; fontFamily: 'InterMedium'; alignment: #center; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: '↗'; fontSize: 18; fontFamily: 'MaterialIconsRound'; alignment: #end; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
            yourself);
        yourself
]

SimpleChatClientApp >> conversation: model dispatch: dispatch [
    | messages |
    messages := model at: #messages.
    (messages size = 0) ifTrue: [
        ^ VerticalStack new
            spacing: 12;
            padding: '20,12,20,24';
            add: (Card new
                padding: 14;
                cornerRadius: 40;
                width: 80;
                height: 80;
                borderThickness: 0;
                alignment: #center;
                backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                add: (Image new source: 'robot.png'; yourself);
                yourself);
            add: (Label new text: 'Ask me anything'; fontSize: 28; fontFamily: 'InterBold'; alignment: #center; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
            add: (Label new text: 'Questions about .NET MAUI work best. Pick a suggestion or type your own below.'; fontSize: 16; fontFamily: 'InterRegular'; alignment: #center; color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}'; yourself);
            add: (Label new text: 'TRY ASKING'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}'; yourself);
            add: (self suggestionIcon: 'card_index_dividers.png' text: 'How do I create a MAUI CollectionView with grouping?' prompt: 'How do I create a .NET MAUI CollectionView with grouping and headers?' dispatch: dispatch);
            add: (self suggestionIcon: 'control_knobs.png' text: 'What''s the best way to structure MVVM commands?' prompt: 'What are best practices for structuring MVVM commands with CommunityToolkit in .NET MAUI?' dispatch: dispatch);
            add: (self suggestionIcon: 'globe_with_meridians.png' text: 'Show me a sample HTTP call in MAUI.' prompt: 'Provide a simple example of calling a REST API with HttpClient in .NET MAUI and displaying results.' dispatch: dispatch);
            add: (self suggestionIcon: 'puzzle_piece.png' text: 'How do I use DI to resolve services?' prompt: 'How do I register and resolve services with Microsoft.Extensions.DependencyInjection in a .NET MAUI app?' dispatch: dispatch);
            yourself
    ].
    ^ messages inject: (VerticalStack new spacing: 12; padding: '16,12'; yourself) into: [ :column :item |
        column add: (self bubble: item)
    ]
]

SimpleChatClientApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page configured |
    configured := (model at: #isConfigured) == true.
    page := VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=#F6F5FA, Dark=#0F0E14}';
        add: (VerticalStack new
            spacing: 2;
            padding: '16,10';
            rowWeight: 0;
            add: (HorizontalStack new
                spacing: 12;
                add: (Card new
                    padding: 6;
                    cornerRadius: 20;
                    width: 40;
                    height: 40;
                    borderThickness: 0;
                    backgroundColor: '{AppThemeBinding Light=#ECE7FF, Dark=#2D2363}';
                    alignment: #center;
                    add: (Image new source: 'robot.png'; yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    alignment: #center;
                    add: (Label new text: 'Simple Chat'; fontSize: 17; fontFamily: 'InterSemiBold'; color: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}'; yourself);
                    add: (HorizontalStack new
                        spacing: 6;
                        add: (Card new
                            width: 8;
                            height: 8;
                            cornerRadius: 4;
                            borderThickness: 0;
                            alignment: #center;
                            backgroundColor: (configured ifTrue: [ '#16A34A' ] ifFalse: [ '#F59E0B' ]);
                            yourself);
                        add: (Label new
                            text: (configured ifTrue: [ 'Azure OpenAI · Microsoft.Extensions.AI' ] ifFalse: [ 'Not configured' ]);
                            fontSize: 13;
                            alignment: #center;
                            color: '{AppThemeBinding Light=#5B5670, Dark=#ADA8BF}';
                            yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        add: (Spacer new height: 1; minLength: 1; rowWeight: 0; backgroundColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}'; yourself);
        yourself.
    configured ifFalse: [
        page add: (Card new
            padding: '16,8';
            borderThickness: 0;
            rowWeight: 0;
            backgroundColor: '{AppThemeBinding Light=#FEF3C7, Dark=#3B2F0C}';
            add: (HorizontalStack new
                spacing: 10;
                add: (Image new source: 'key.png'; width: 22; height: 22; alignment: #center; yourself);
                add: (Label new text: (self setupText); fontSize: 13; alignment: #center; color: '{AppThemeBinding Light=#78350F, Dark=#FDE68A}'; yourself);
                yourself);
            yourself)
    ].
    page add: (ScrollView new
        rowWeight: 1;
        backgroundColor: #transparent;
        add: (self conversation: model dispatch: dispatch);
        yourself).
    page add: (VerticalStack new
        spacing: 6;
        padding: '16,10';
        rowWeight: 0;
        add: (Card new
            padding: '16,5,5,5';
            cornerRadius: 27;
            borderThickness: 1;
            backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1D1B27}';
            borderColor: '{AppThemeBinding Light=#E3E0EC, Dark=#353146}';
            add: (DockPanel new
                spacing: 8;
                add: (TextField new
                    text: (model at: #inputText) asString;
                    backgroundColor: #transparent;
                    alignment: #center;
                    placeholder: 'Ask something…';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    foregroundColor: '{AppThemeBinding Light=#17151F, Dark=#F4F2FA}';
                    placeholderColor: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}';
                    onChange: [ :val | dispatch value: #{ #type -> #setInputText. #value -> val } ];
                    onSubmit: [ dispatch value: #send ];
                    yourself);
                add: (Button new
                    text: '↑';
                    padding: 0;
                    cornerRadius: 22;
                    width: 44;
                    height: 44;
                    minimumWidth: 44;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#A893FF}';
                    foregroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#1B0C52}';
                    fontSize: 22;
                    fontFamily: 'MaterialIconsRound';
                    alignment: #end;
                    onTap: [ dispatch value: #send ];
                    yourself);
                yourself);
            yourself);
        add: (Label new text: 'AI-generated answers can be wrong. Check important information.'; alignment: #center; fontSize: 12; color: '{AppThemeBinding Light=#6B6682, Dark=#8C879F}'; yourself);
        yourself).
    ^ page
]
