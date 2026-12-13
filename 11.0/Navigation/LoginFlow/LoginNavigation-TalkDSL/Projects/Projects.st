TalkDSLProject subclass: #LoginNavigationProject
    instanceVariableNames: ''
    classVariableNames: ''.

LoginNavigationProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'LoginNavigation'.
        #entryClass -> #LoginNavigationApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
