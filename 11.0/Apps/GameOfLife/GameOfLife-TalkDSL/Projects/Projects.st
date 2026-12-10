TalkDSLProject subclass: #GameOfLifeProject
    instanceVariableNames: ''
    classVariableNames: ''.

GameOfLifeProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'GameOfLife'.
        #entryClass -> #GameOfLifeApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'microbe.png' 'SpaceMono-Bold.ttf' 'SpaceMono-Regular.ttf' )
    }
]
