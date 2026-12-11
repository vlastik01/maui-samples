TalkDSLProject subclass: #SimpleChatClientProject
    instanceVariableNames: ''
    classVariableNames: ''.

SimpleChatClientProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'SimpleChatClient'.
        #entryClass -> #SimpleChatClientApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'card_index_dividers.png' 'control_knobs.png' 'dotnet_bot.png' 'globe_with_meridians.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'key.png' 'MaterialIconsRound-Regular.otf' 'puzzle_piece.png' 'robot.png' )
    }
]
