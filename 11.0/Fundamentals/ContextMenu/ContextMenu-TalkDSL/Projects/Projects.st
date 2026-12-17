TalkDSLProject subclass: #ContextMenuSampleProject
    instanceVariableNames: ''
    classVariableNames: ''.

ContextMenuSampleProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'ContextMenuSample'.
        #entryClass -> #ContextMenuSampleApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
