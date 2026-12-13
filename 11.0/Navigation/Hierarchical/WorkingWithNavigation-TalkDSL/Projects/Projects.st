TalkDSLProject subclass: #WorkingWithNavigationProject
    instanceVariableNames: ''
    classVariableNames: ''.

WorkingWithNavigationProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'WorkingWithNavigation'.
        #entryClass -> #Page1XamlApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'layers.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
