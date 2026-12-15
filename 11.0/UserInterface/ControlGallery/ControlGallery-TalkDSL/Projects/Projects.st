TalkDSLProject subclass: #ControlGalleryProject
    instanceVariableNames: ''
    classVariableNames: ''.

ControlGalleryProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'ControlGallery'.
        #entryClass -> #ControlGalleryApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'banana.jpg' 'campus.jpg' 'dotnet_bot.png' 'elephant.png' 'facepalm.jpg' 'flamingo.png' 'fox.png' 'giraffe.png' 'gorilla.png' 'icon.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'kangaroo.png' 'koala.png' 'lion.png' 'MaterialIconsRound-Regular.otf' 'monkey.png' 'orangutan.png' 'panda.png' 'penguin.png' 'polar_bear.png' 'seatedmonkey.jpg' 'sloth.png' 'tiger.png' 'xamarinlogo.png' 'zebra.png' )
    }
]
