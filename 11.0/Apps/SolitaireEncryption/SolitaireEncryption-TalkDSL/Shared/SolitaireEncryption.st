"Migrated from MAUI SolitairePage.xaml + SolitairePageViewModel"
SmalltalkMVUApp subclass: #SolitairePageApp
    instanceVariableNames: ''
    classVariableNames: ''.

SolitairePageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #isDarkTheme -> false.
        #status -> 'Light theme'.
        #message -> ''.
        #key -> ''.
        #result -> ''
    }
]

SolitairePageApp >> update: msg model: model [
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
        #setMessage -> [ model at: #message putImmutable: ((msg at: #value) asString) ].
        #setKey -> [ model at: #key putImmutable: ((msg at: #value) asString) ].
        #encryptClicked -> [ self runCipher: model encrypting: true ].
        #decryptClicked -> [ self runCipher: model encrypting: false ].
        #_ -> [ model ]
    }
]

SolitairePageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        backgroundBrushStart: '{AppThemeBinding Light=#F6F0E1, Dark=#141821}';
        backgroundBrushEnd: '{AppThemeBinding Light=#ECE2CA, Dark=#0B0D12}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (ScrollView new
            rowWeight: 1;
            add: (VerticalStack new
                padding: '20,12,20,24';
                spacing: 14;
                add: (HorizontalStack new
                    spacing: 14;
                    add: (Image new source: 'joker.png'; width: 60; height: 60; rotation: -8; verticalAlignment: #center; yourself);
                    add: (VerticalStack new
                        spacing: 0;
                        verticalAlignment: #center;
                        add: (Label new text: 'A POCKET CIPHER'; fontFamily: 'SpecialElite'; fontSize: 13; characterSpacing: 2; color: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}'; yourself);
                        add: (Label new text: 'Solitaire'; fontFamily: 'SpecialElite'; fontSize: 36; color: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}'; yourself);
                        yourself);
                    yourself);
                add: (Label new text: 'Bruce Schneier''s encryption algorithm from Neal Stephenson''s novel Cryptonomicon. Enter the plaintext and a key to encrypt, or the ciphertext and the key to decrypt.'; fontFamily: 'InterRegular'; fontSize: 15; color: '{AppThemeBinding Light=#7A6A55, Dark=#9D9483}'; yourself);
                add: (Card new
                    padding: '16,10,16,6';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}';
                    borderColor: '{AppThemeBinding Light=#E0D3B6, Dark=#2D3443}';
                    borderThickness: 1;
                    shadowColor: '#000000';
                    shadowOpacity: 0.08;
                    shadowRadius: 10;
                    shadowOffset: '0,4';
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Label new text: 'MESSAGE'; fontFamily: 'SpecialElite'; fontSize: 13; characterSpacing: 2; color: '{AppThemeBinding Light=#7A6A55, Dark=#9D9483}'; yourself);
                        add: (TextField new backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}'; borderColor: #transparent; focusBorderColor: '{AppThemeBinding Light=#E0D3B6, Dark=#2D3443}'; padding: 0; placeholder: 'Plaintext or ciphertext'; placeholderColor: '{AppThemeBinding Light=#B3A68F, Dark=#7C8496}'; fontFamily: 'SpecialElite'; fontSize: 20; characterSpacing: 1; foregroundColor: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}'; text: ((model at: #message) asString); onChange: [ :val | dispatch value: #{ #type -> #setMessage. #value -> val } ]; yourself);
                        yourself);
                    yourself);
                add: (Card new
                    padding: '16,10,16,6';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}';
                    borderColor: '{AppThemeBinding Light=#E0D3B6, Dark=#2D3443}';
                    borderThickness: 1;
                    shadowColor: '#000000';
                    shadowOpacity: 0.08;
                    shadowRadius: 10;
                    shadowOffset: '0,4';
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Label new text: 'KEY'; fontFamily: 'SpecialElite'; fontSize: 13; characterSpacing: 2; color: '{AppThemeBinding Light=#7A6A55, Dark=#9D9483}'; yourself);
                        add: (TextField new backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}'; borderColor: #transparent; focusBorderColor: '{AppThemeBinding Light=#E0D3B6, Dark=#2D3443}'; padding: 0; placeholder: 'Key'; placeholderColor: '{AppThemeBinding Light=#B3A68F, Dark=#7C8496}'; fontFamily: 'SpecialElite'; fontSize: 20; characterSpacing: 1; foregroundColor: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}'; text: ((model at: #key) asString); onChange: [ :val | dispatch value: #{ #type -> #setKey. #value -> val } ]; yourself);
                        yourself);
                    yourself);
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 12;
                    add: (Button new
                        text: 'Encrypt';
                        cornerRadius: 12;
                        height: 50;
                        backgroundColor: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}';
                        fontSize: 18;
                        fontFamily: 'SpecialElite';
                        characterSpacing: 1;
                        foregroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#141821}';
                        padding: '12,0';
                        alignment: #stretch;
                        onTap: [ dispatch value: #encryptClicked ];
                        yourself);
                    add: (Button new
                        text: 'Decrypt';
                        cornerRadius: 12;
                        height: 50;
                        backgroundColor: #transparent;
                        borderColor: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}';
                        borderThickness: 1.5;
                        hoveredBackgroundColor: #transparent;
                        fontSize: 18;
                        fontFamily: 'SpecialElite';
                        characterSpacing: 1;
                        foregroundColor: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}';
                        padding: '12,0';
                        alignment: #stretch;
                        onTap: [ dispatch value: #decryptClicked ];
                        yourself);
                    yourself);
                add: (Card new
                    padding: '16,10,16,6';
                    cornerRadius: 14;
                    backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}';
                    borderColor: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}';
                    borderThickness: 1.5;
                    strokeDashArray: '5,4';
                    add: (VerticalStack new
                        spacing: 0;
                        add: (Label new text: 'RESULT'; fontFamily: 'SpecialElite'; fontSize: 13; characterSpacing: 2; color: '{AppThemeBinding Light=#7A6A55, Dark=#9D9483}'; yourself);
                        add: (TextField new backgroundColor: '{AppThemeBinding Light=#FFFCF4, Dark=#1C212B}'; borderColor: #transparent; focusBorderColor: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}'; padding: 0; placeholder: 'Result appears here'; placeholderColor: '{AppThemeBinding Light=#B3A68F, Dark=#7C8496}'; fontFamily: 'SpecialElite'; fontSize: 24; characterSpacing: 2; foregroundColor: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}'; text: ((model at: #result) asString); yourself);
                        yourself);
                    yourself);
                yourself);
            yourself);
        add: (VerticalStack new
            padding: '20,8,20,16';
            spacing: 10;
            rowWeight: 0;
            add: (HorizontalStack new
                spacing: 14;
                alignment: #center;
                add: (Label new text: '♠︎'; fontSize: 22; color: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}'; yourself);
                add: (Label new text: '♥︎'; fontSize: 22; color: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}'; yourself);
                add: (Label new text: '♦︎'; fontSize: 22; color: '{AppThemeBinding Light=#B3261E, Dark=#FF6E61}'; yourself);
                add: (Label new text: '♣︎'; fontSize: 22; color: '{AppThemeBinding Light=#2A2118, Dark=#EEE6D4}'; yourself);
                yourself);
            add: (HorizontalStack new
                spacing: 8;
                alignment: #center;
                add: (Image new source: 'dotnet_bot.png'; height: 24; yourself);
                add: (Label new text: 'Made with .NET MAUI'; alignment: #center; fontFamily: 'InterRegular'; fontSize: 14; color: '{AppThemeBinding Light=#7A6A55, Dark=#9D9483}'; yourself);
                yourself);
            yourself);
        yourself
]

"Bruce Schneier's Solitaire / Pontifex, matching PontifexSolitaire.cs (joker B value is 53)."
SolitairePageApp >> runCipher: model encrypting: flag [
    | message key |
    message := (model at: #message) asString.
    key := (model at: #key) asString.
    ((message isNullOrWhiteSpace) or: [ key isNullOrWhiteSpace ]) ifTrue: [
        ^ model at: #result putImmutable: 'You must enter plaintext/ciphertext and the key'
    ].
    (flag = true) ifTrue: [
        ^ model at: #result putImmutable: (self encryptText: message key: key)
    ].
    ^ model at: #result putImmutable: (self decryptText: message key: key)
]

SolitairePageApp >> encryptText: text key: key [
    | state |
    state := self applyStream: text deck: (self deckForKey: key) encrypting: true.
    state := self padKeystream: state.
    ^ self group5: (state at: #buf)
]

SolitairePageApp >> decryptText: text key: key [
    | state |
    state := self applyStream: text deck: (self deckForKey: key) encrypting: false.
    ^ self group5: (self padDisplay: (state at: #buf))
]

SolitairePageApp >> deckForKey: key [
    | deck |
    deck := 1 to: 54.
    (key size = 0) ifTrue: [ ^ deck ].
    ^ (1 to: (key size)) inject: deck into: [ :d :i |
        | cut |
        cut := self charValue: (key copyFrom: i to: i).
        (cut > 0) ifTrue: [ self keyCut: d cut: cut ] ifFalse: [ d ]
    ]
]

SolitairePageApp >> keyCut: deck cut: cut [
    | step bottom |
    step := self nextKeyStream: deck.
    deck := step at: #deck.
    bottom := self peekBottom: deck position: 1.
    deck := self cutTop: deck size: cut.
    ^ self moveDown: deck position: (self findCard: deck card: bottom) count: ((deck size) - (self findCard: deck card: bottom))
]

SolitairePageApp >> applyStream: text deck: deck encrypting: flag [
    (text size = 0) ifTrue: [ ^ #{ #buf -> ''. #deck -> deck } ].
    ^ (1 to: (text size)) inject: #{ #buf -> ''. #deck -> deck } into: [ :state :i |
        | plain |
        plain := self charValue: (text copyFrom: i to: i).
        (plain > 0) ifTrue: [ self applyOne: plain state: state encrypting: flag ] ifFalse: [ state ]
    ]
]

SolitairePageApp >> applyOne: plain state: state encrypting: flag [
    | step shifted |
    step := self nextKeyStream: (state at: #deck).
    shifted := self shift: plain by: (step at: #value) encrypting: flag.
    ^ #{ #buf -> ((state at: #buf) , (self valueChar: shifted)). #deck -> (step at: #deck) }
]

SolitairePageApp >> shift: plain by: value encrypting: flag [
    (flag = true) ifTrue: [
        ^ ((plain + value) > 26) ifTrue: [ (plain + value) - 26 ] ifFalse: [ plain + value ]
    ].
    ^ ((plain - value) < 1) ifTrue: [ (plain - value) + 26 ] ifFalse: [ plain - value ]
]

SolitairePageApp >> padKeystream: state [
    | buf next |
    buf := state at: #buf.
    ((self mod5: (buf size)) = 0) ifTrue: [ ^ state ].
    next := self applyOne: (self charValue: 'X') state: #{ #buf -> ''. #deck -> (state at: #deck) } encrypting: true.
    ^ self padKeystream: #{ #buf -> (buf , (next at: #buf)). #deck -> (next at: #deck) }
]

SolitairePageApp >> padDisplay: s [
    | rem |
    rem := self mod5: (s size).
    (rem = 0) ifTrue: [ ^ s ].
    ^ (1 to: (5 - rem)) inject: s into: [ :acc :i | acc , 'X' ]
]

SolitairePageApp >> group5: s [
    | chunks |
    (s size = 0) ifTrue: [ ^ '' ].
    chunks := (s size / 5) asInteger.
    (chunks < 1) ifTrue: [ ^ s ].
    ^ (1 to: chunks) inject: '' into: [ :acc :i |
        | start piece |
        start := ((i - 1) * 5) + 1.
        piece := s copyFrom: start to: (start + 4).
        (acc = '') ifTrue: [ piece ] ifFalse: [ (acc , ' ') , piece ]
    ]
]

SolitairePageApp >> mod5: n [
    (n < 5) ifTrue: [ ^ n ].
    ^ (1 to: n) inject: n into: [ :left :i |
        (left >= 5) ifTrue: [ left - 5 ] ifFalse: [ left ]
    ]
]

SolitairePageApp >> charValue: ch [
    | upper alphabet |
    upper := ch asUppercase.
    alphabet := 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.
    ^ (1 to: 26) inject: 0 into: [ :found :i |
        (found = 0) ifTrue: [
            (((alphabet copyFrom: i to: i) = upper) ifTrue: [ i ] ifFalse: [ 0 ])
        ] ifFalse: [ found ]
    ]
]

SolitairePageApp >> valueChar: v [
    ^ 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' copyFrom: v to: v
]

SolitairePageApp >> cardId: raw [
    (raw = 54) ifTrue: [ ^ 53 ].
    ^ raw
]

SolitairePageApp >> findCard: deck card: card [
    ^ (1 to: (deck size)) inject: 0 into: [ :found :i |
        (found = 0) ifTrue: [
            (((deck at: i) = card) ifTrue: [ i ] ifFalse: [ 0 ])
        ] ifFalse: [ found ]
    ]
]

SolitairePageApp >> peekTop: deck position: pos [
    ^ deck at: pos
]

SolitairePageApp >> peekBottom: deck position: pos [
    ^ deck at: ((deck size) - pos + 1)
]

SolitairePageApp >> copyDeck: deck from: start to: end [
    (start > end) ifTrue: [ ^ #() ].
    ^ (start to: end) inject: #() into: [ :acc :i | acc addImmutable: (deck at: i) ]
]

SolitairePageApp >> basicCut: deck from: fromPos to: toPos [
    | upper lower head |
    ((fromPos > 0) and: [ fromPos < toPos ]) ifFalse: [ ^ deck ].
    upper := self copyDeck: deck from: (fromPos + 1) to: toPos.
    lower := self copyDeck: deck from: 1 to: fromPos.
    head := upper concat: lower.
    (toPos >= (deck size)) ifTrue: [ ^ head ].
    ^ head concat: (self copyDeck: deck from: (toPos + 1) to: (deck size))
]

SolitairePageApp >> cutTop: deck size: size [
    ^ self basicCut: deck from: size to: (deck size)
]

SolitairePageApp >> tripleCut: deck low: low high: high [
    ((low > 0) and: [ (low <= high) and: [ high <= (deck size) ] ]) ifFalse: [ ^ deck ].
    deck := self basicCut: deck from: (low - 1) to: high.
    ^ self basicCut: deck from: high to: (deck size)
]

SolitairePageApp >> moveDownOnce: deck position: pos [
    | n |
    n := deck size.
    (pos < 1) ifTrue: [ ^ deck ].
    (pos < n) ifTrue: [
        | a b |
        a := deck at: pos.
        b := deck at: (pos + 1).
        ^ (deck at: pos putImmutable: b) at: (pos + 1) putImmutable: a
    ].
    (pos = n) ifTrue: [
        | bottom rest |
        bottom := deck at: n.
        rest := deck removeAtImmutable: n.
        ^ self moveDownOnce: ((#() addImmutable: bottom) concat: rest) position: 1
    ].
    ^ deck
]

SolitairePageApp >> moveDown: deck position: pos count: count [
    | next |
    (count <= 0) ifTrue: [ ^ deck ].
    deck := self moveDownOnce: deck position: pos.
    next := (pos = (deck size)) ifTrue: [ 2 ] ifFalse: [ pos + 1 ].
    ^ self moveDown: deck position: next count: (count - 1)
]

SolitairePageApp >> nextKeyStream: deck [
    | jokerA jokerB aPos bPos low high countCard outId |
    jokerA := 53.
    jokerB := 54.
    deck := self moveDown: deck position: (self findCard: deck card: jokerA) count: 1.
    deck := self moveDown: deck position: (self findCard: deck card: jokerB) count: 2.
    aPos := self findCard: deck card: jokerA.
    bPos := self findCard: deck card: jokerB.
    low := (aPos < bPos) ifTrue: [ aPos ] ifFalse: [ bPos ].
    high := (aPos < bPos) ifTrue: [ bPos ] ifFalse: [ aPos ].
    deck := self tripleCut: deck low: low high: high.
    countCard := self peekBottom: deck position: 1.
    deck := self cutTop: deck size: (self cardId: countCard).
    deck := self moveDown: deck position: (self findCard: deck card: countCard) count: ((deck size) - (self findCard: deck card: countCard)).
    outId := self cardId: (self peekTop: deck position: ((self cardId: (self peekTop: deck position: 1)) + 1)).
    (outId = 53) ifTrue: [ ^ self nextKeyStream: deck ].
    outId := (outId > 26) ifTrue: [ outId - 26 ] ifFalse: [ outId ].
    ^ #{ #deck -> deck. #value -> outId }
]
