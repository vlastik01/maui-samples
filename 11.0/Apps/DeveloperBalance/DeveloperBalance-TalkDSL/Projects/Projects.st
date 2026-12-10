TalkDSLProject subclass: #DeveloperBalanceProject
    instanceVariableNames: ''
    classVariableNames: ''.

DeveloperBalanceProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'DeveloperBalance'.
        #entryClass -> #DeveloperBalanceApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'FluentSystemIcons-Regular.ttf' 'OpenSans-Regular.ttf' 'OpenSans-Semibold.ttf' 'SegoeUI-Semibold.ttf' )
    }
]
