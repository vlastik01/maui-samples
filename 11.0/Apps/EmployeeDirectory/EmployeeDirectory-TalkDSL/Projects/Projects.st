TalkDSLProject subclass: #EmployeeDirectoryProject
    instanceVariableNames: ''
    classVariableNames: ''.

EmployeeDirectoryProject class >> spec [
    <protocol: 'project-spec'>
    ^ #{
        #name -> 'EmployeeDirectory'.
        #entryClass -> #EmployeeListXamlApp.
        #packages -> #( ).
        #targets -> #( #swift #kotlin #csharp #csharpDesktop ).
        #excludeProtocols -> #( 'tests' 'dev-playground' 'project-spec' ).
        #interopLibraries -> #( ).
        #assets -> #( 'detailsplaceholder.jpg' 'dotnet_bot.png' 'OpenSans-Regular.ttf' 'OpenSans-Semibold.ttf' 'placeholder.jpg' 'questionmark.png' 'search.png' )
    }
]
