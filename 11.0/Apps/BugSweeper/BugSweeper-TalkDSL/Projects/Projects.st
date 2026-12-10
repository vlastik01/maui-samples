TalkDSLProject subclass: #BugSweeperProject
    instanceVariableNames: ''
    classVariableNames: ''.

BugSweeperProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'BugSweeper'.
        #entryClass -> #BugSweeperApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'flag.png' 'ladybug.png' 'stopwatch.png' )
    }
]
