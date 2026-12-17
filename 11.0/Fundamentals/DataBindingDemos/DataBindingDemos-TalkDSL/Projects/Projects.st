TalkDSLProject subclass: #DataBindingDemosProject
    instanceVariableNames: ''
    classVariableNames: ''.

DataBindingDemosProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'DataBindingDemos'.
        #entryClass -> #DataBindingDemosApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'dotnet_bot.png' 'hear_no_evil_monkey.png' 'Inter-Bold.ttf' 'Inter-BoldItalic.ttf' 'Inter-Italic.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'monkey.png' 'monkey_face.png' 'red_question_mark.png' 'see_no_evil_monkey.png' 'speak_no_evil_monkey.png' )
    }
]
