TalkDSLProject subclass: #FlyoutPageSampleProject
    instanceVariableNames: ''
    classVariableNames: ''.

FlyoutPageSampleProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'FlyoutPageSample'.
        #entryClass -> #MigratedFlyoutApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'contacts.png' 'contacts.svg' 'dotnet_bot.png' 'hamburger.png' 'hamburger.svg' 'Inter-Bold.ttf' 'Inter-Medium.ttf' 'Inter-Regular.ttf' 'Inter-SemiBold.ttf' 'MaterialIconsRound-Regular.otf' 'reminders.png' 'reminders.svg' 'todo.png' 'todo.svg' )
    }
]
