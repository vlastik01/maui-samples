TalkDSLProject subclass: #DataTemplatesProject
    instanceVariableNames: ''
    classVariableNames: ''.

DataTemplatesProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'DataTemplates'.
        #entryClass -> #DataTemplatesApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
