TalkDSLProject subclass: #LocalizationDemoProject
    instanceVariableNames: ''
    classVariableNames: ''.

LocalizationDemoProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'LocalizationDemo'.
        #entryClass -> #LocalizationDemoApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'flag.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
