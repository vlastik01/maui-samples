TalkDSLProject subclass: #WorkingWithPopupsProject
    instanceVariableNames: ''
    classVariableNames: ''.

WorkingWithPopupsProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'WorkingWithPopups'.
        #entryClass -> #WorkingWithPopupsApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'edit_note.png' 'edit_note.svg' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'list.png' 'list.svg' 'MaterialIconsRound-Regular.otf' 'notification_important.png' 'notification_important.svg' )
    }
]
