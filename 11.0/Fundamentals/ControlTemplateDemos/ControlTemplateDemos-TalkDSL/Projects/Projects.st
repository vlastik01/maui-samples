TalkDSLProject subclass: #ControlTemplateDemosProject
    instanceVariableNames: ''
    classVariableNames: ''.

ControlTemplateDemosProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'ControlTemplateDemos'.
        #entryClass -> #ControlTemplateDemosApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'man.png' 'MaterialIconsRound-Regular.otf' 'woman.png' )
    }
]
