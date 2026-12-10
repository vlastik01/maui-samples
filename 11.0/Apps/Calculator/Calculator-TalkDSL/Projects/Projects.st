TalkDSLProject subclass: #CalculatorProject
    instanceVariableNames: ''
    classVariableNames: ''.

CalculatorProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'Calculator'.
        #entryClass -> #CalculatorApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'OpenSans-Regular.ttf' 'OpenSans-Semibold.ttf' )
    }
]
