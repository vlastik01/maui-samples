TalkDSLProject subclass: #AnimationsProject
    instanceVariableNames: ''
    classVariableNames: ''.

AnimationsProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'Animations'.
        #entryClass -> #AnimationsApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'balloon.png' 'dotnet_bot.png' 'flying_saucer.png' 'ghost.png' )
    }
]
