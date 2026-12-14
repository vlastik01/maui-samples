TalkDSLProject subclass: #NavigationPageTitleViewProject
    instanceVariableNames: ''
    classVariableNames: ''.

NavigationPageTitleViewProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'NavigationPageTitleView'.
        #entryClass -> #NavigationPageTitleViewApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'coffee.png' 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
