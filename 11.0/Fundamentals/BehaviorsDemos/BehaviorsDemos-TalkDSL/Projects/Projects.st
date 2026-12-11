TalkDSLProject subclass: #BehaviorsDemosProject
    instanceVariableNames: ''
    classVariableNames: ''.

BehaviorsDemosProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'BehaviorsDemos'.
        #entryClass -> #BehaviorsDemosApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
