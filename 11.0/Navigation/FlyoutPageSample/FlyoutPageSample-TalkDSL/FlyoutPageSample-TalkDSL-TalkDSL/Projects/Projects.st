TalkDSLProject subclass: #FlyoutPageSampleTalkDSLProject
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutPageSampleTalkDSLProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'FlyoutPageSampleTalkDSL'.
        #entryClass -> #FlyoutPageSampleTalkDSLApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'contacts.png' 'dotnet_bot.png' 'hamburger.png' 'reminders.png' 'todo.png' 'live_dotnet_bot.png' 'live_menu.png' 'live_web.png' 'live_contacts.png' 'live_todo.png' 'live_reminders.png' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' )
    }
]
