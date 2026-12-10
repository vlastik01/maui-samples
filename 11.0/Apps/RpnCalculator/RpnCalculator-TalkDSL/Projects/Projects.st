TalkDSLProject subclass: #RpnCalculatorProject
    instanceVariableNames: ''
    classVariableNames: ''.

RpnCalculatorProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'RpnCalculator'.
        #entryClass -> #RpnCalculatorApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'Inter-Bold.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'ShareTechMono-Regular.ttf' )
    }
]
