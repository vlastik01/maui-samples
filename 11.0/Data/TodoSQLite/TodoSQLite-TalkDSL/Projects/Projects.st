TalkDSLProject subclass: #TodoSQLiteProject
    instanceVariableNames: ''
    classVariableNames: ''.

TodoSQLiteProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'TodoSQLite'.
        #entryClass -> #TodoListPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'memo.png' 'YoungSerif-Regular.ttf' )
    }
]
