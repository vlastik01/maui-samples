TalkDSLProject subclass: #SolitaireEncryptionProject
    instanceVariableNames: ''
    classVariableNames: ''.

SolitaireEncryptionProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'SolitaireEncryption'.
        #entryClass -> #SolitairePageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'joker.png' 'SpecialElite-Regular.ttf' )
    }
]
