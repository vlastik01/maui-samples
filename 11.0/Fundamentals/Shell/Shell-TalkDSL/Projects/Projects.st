TalkDSLProject subclass: #XaminalsProject
    instanceVariableNames: ''
    classVariableNames: ''.

XaminalsProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'Xaminals'.
        #entryClass -> #XaminalsApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'back.png' 'back.svg' 'bear.png' 'black_cat.png' 'cat.png' 'cat_face.png' 'dog.png' 'dog_face.png' 'dotnet_bot.png' 'elephant.png' 'flyout_pattern.png' 'globe.png' 'guide_dog.png' 'hear_no_evil_monkey.png' 'house_with_garden.png' 'icon_bear.png' 'icon_bear.svg' 'icon_cat.png' 'icon_cat.svg' 'icon_dog.png' 'icon_dog.svg' 'icon_domestic.png' 'icon_domestic.svg' 'icon_elephant.png' 'icon_elephant.svg' 'icon_monkey.png' 'icon_monkey.svg' 'information.png' 'mammoth.png' 'monkey.png' 'monkey_face.png' 'Nunito-ExtraBold.ttf' 'Nunito-Regular.ttf' 'Nunito-SemiBold.ttf' 'panda.png' 'polar_bear.png' 'red_question_mark.png' 'see_no_evil_monkey.png' 'service_dog.png' 'speak_no_evil_monkey.png' )
    }
]
