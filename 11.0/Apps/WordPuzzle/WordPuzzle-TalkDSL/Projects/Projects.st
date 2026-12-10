TalkDSLProject subclass: #WordPuzzleProject
    instanceVariableNames: ''
    classVariableNames: ''.

WordPuzzleProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'WordPuzzle'.
        #entryClass -> #WordPuzzleApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'ArchivoBlack-Regular.ttf' 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'stopwatch.png' )
    }
]
