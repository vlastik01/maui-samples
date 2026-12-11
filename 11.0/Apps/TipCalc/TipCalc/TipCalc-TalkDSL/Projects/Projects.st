TalkDSLProject subclass: #TipCalcProject
    instanceVariableNames: ''
    classVariableNames: ''.

TipCalcProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'TipCalc'.
        #entryClass -> #TipCalcPageApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'plate.png' 'Lobster-Regular.ttf' 'CourierPrime-Regular.ttf' 'CourierPrime-Bold.ttf' )
    }
]
