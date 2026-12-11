"Migrated from MAUI MainPage.xaml + MainPageModel"
SmalltalkMVUApp subclass: #DeveloperBalanceApp
    instanceVariableNames: ''
    classVariableNames: ''.

DeveloperBalanceApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ self freshModel
]

DeveloperBalanceApp >> freshModel [
    ^ #{
        #projects -> (self seedProjects).
        #categories -> (self seedCategories).
        #tags -> (self seedTags).
        #nextId -> 100.
        #route -> #dashboard.
        #isFlyoutOpen -> false.
        #isDarkTheme -> false.
        #toast -> ''.
        #draftId -> 0.
        #draftName -> ''.
        #draftDescription -> ''.
        #draftCategory -> 'work'.
        #draftIcon -> (self defaultIcon).
        #draftTags -> #( ).
        #draftTitle -> ''.
        #draftDone -> false.
        #draftProjectId -> 1.
        #status -> ''
    }
]

DeveloperBalanceApp >> seedCategories [
    ^ #(
        #{ #id -> 1. #title -> 'work'. #color -> '#3068df' }
        #{ #id -> 2. #title -> 'education'. #color -> '#8800FF' }
        #{ #id -> 3. #title -> 'self'. #color -> '#FF3300' }
        #{ #id -> 4. #title -> 'relationships'. #color -> '#FF9900' }
    )
]

DeveloperBalanceApp >> seedTags [
    ^ #(
        #{ #id -> 1. #title -> 'work'. #color -> '#3068df' }
        #{ #id -> 2. #title -> 'personal'. #color -> '#FF4500' }
        #{ #id -> 3. #title -> 'health'. #color -> '#32CD32' }
        #{ #id -> 4. #title -> 'family'. #color -> '#1E90FF' }
        #{ #id -> 5. #title -> 'friends'. #color -> '#FF69B4' }
    )
]

DeveloperBalanceApp >> seedProjects [
    ^ #(
        #{ #id -> 1. #name -> 'Balance'. #description -> 'Improve work-life balance.'. #category -> 'work'. #color -> '#3068df'. #icon -> ''. #tags -> #( #{ #title -> 'work'. #color -> '#3068df' } ). #tasks -> #( #{ #id -> 11. #title -> 'Survey Employees'. #done -> false. #projectId -> 1 } #{ #id -> 12. #title -> 'Analyze Survey Results'. #done -> false. #projectId -> 1 } #{ #id -> 13. #title -> 'Develop Action Plan'. #done -> false. #projectId -> 1 } ) }
        #{ #id -> 2. #name -> 'Personal'. #description -> 'Learn to speak another language.'. #category -> 'education'. #color -> '#8800FF'. #icon -> ''. #tags -> #( #{ #title -> 'personal'. #color -> '#FF4500' } ). #tasks -> #( #{ #id -> 21. #title -> 'Read a Book'. #done -> false. #projectId -> 2 } #{ #id -> 22. #title -> 'Attend a Workshop'. #done -> false. #projectId -> 2 } #{ #id -> 23. #title -> 'Practice a Hobby'. #done -> false. #projectId -> 2 } ) }
        #{ #id -> 3. #name -> 'Fitness'. #description -> 'Promote health and fitness activities'. #category -> 'self'. #color -> '#FF3300'. #icon -> ''. #tags -> #( #{ #title -> 'health'. #color -> '#32CD32' } ). #tasks -> #( #{ #id -> 31. #title -> 'Morning Yoga'. #done -> false. #projectId -> 3 } #{ #id -> 32. #title -> 'Evening Run'. #done -> false. #projectId -> 3 } #{ #id -> 33. #title -> 'Healthy Cooking Class'. #done -> false. #projectId -> 3 } ) }
        #{ #id -> 4. #name -> 'Family and Friends'. #description -> 'Strengthen relationships with family and friends.'. #category -> 'relationships'. #color -> '#FF9900'. #icon -> ''. #tags -> #( #{ #title -> 'family'. #color -> '#1E90FF' } #{ #title -> 'friends'. #color -> '#FF69B4' } ). #tasks -> #( #{ #id -> 41. #title -> 'Plan a Family Reunion'. #done -> false. #projectId -> 4 } #{ #id -> 42. #title -> 'Organize a Friends'' Get-together'. #done -> false. #projectId -> 4 } #{ #id -> 43. #title -> 'Weekly Phone Calls'. #done -> false. #projectId -> 4 } ) }
    )
]

DeveloperBalanceApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #toggleFlyout -> [
            model at: #isFlyoutOpen putImmutable: (((model at: #isFlyoutOpen) == true) not)
        ].
        #closeFlyout -> [
            model at: #isFlyoutOpen putImmutable: false
        ].
        #showDashboard -> [
            self go: #dashboard model: model
        ].
        #showProjects -> [
            self go: #projects model: model
        ].
        #showManage -> [
            self go: #manage model: model
        ].
        #switchTheme -> [
            | next |
            next := model at: #isDarkTheme putImmutable: (((model at: #isDarkTheme) == true) not).
            next at: #isFlyoutOpen putImmutable: false
        ].
        #openProject -> [
            self openProjectId: (msg at: #value) model: model
        ].
        #openTask -> [
            self openTaskId: (msg at: #value) model: model
        ].
        #addTask -> [
            self beginTaskOn: model
        ].
        #addProject -> [
            self beginProjectOn: model
        ].
        #toggleTask -> [
            | next |
            next := model at: #projects putImmutable: (self projects: (model at: #projects) setTask: (msg at: #value) done: ((msg at: #done) == true)).
            next at: #toast putImmutable: ''
        ].
        #cleanTasks -> [
            | next |
            next := model at: #projects putImmutable: (self projectsWithoutCompleted: (model at: #projects)).
            next at: #toast putImmutable: 'All cleaned up!'
        ].
        #setDraftName -> [ model at: #draftName putImmutable: (msg at: #value) ].
        #setDraftDescription -> [ model at: #draftDescription putImmutable: (msg at: #value) ].
        #setDraftTitle -> [ model at: #draftTitle putImmutable: (msg at: #value) ].
        #setDraftDone -> [ model at: #draftDone putImmutable: ((msg at: #value) == true) ].
        #setDraftCategory -> [ model at: #draftCategory putImmutable: (msg at: #value) ].
        #setDraftProject -> [ model at: #draftProjectId putImmutable: (msg at: #value) ].
        #refresh -> [ model at: #toast putImmutable: 'Refreshed' ].
        #iconSelected -> [
            | next |
            next := model at: #draftIcon putImmutable: (msg at: #value).
            next at: #toast putImmutable: (msg at: #announce)
        ].
        #toggleTag -> [ self toggleDraftTag: (msg at: #value) model: model ].
        #selectionChanged -> [ self toggleDraftTag: (msg at: #value) model: model ].
        #saveProject -> [ self saveProjectOn: model ].
        #deleteProject -> [ self deleteProjectOn: model ].
        #saveTask -> [ self saveTaskOn: model ].
        #deleteTask -> [ self deleteTaskOn: model ].
        #back -> [ self go: #dashboard model: model ].
        #addCategory -> [ self addMeta: #categories model: model ].
        #addTag -> [ self addMeta: #tags model: model ].
        #saveCategories -> [ model at: #toast putImmutable: 'Categories saved' ].
        #saveTags -> [ model at: #toast putImmutable: 'Tags saved' ].
        #deleteCategory -> [ self deleteMeta: #categories id: (msg at: #value) model: model ].
        #deleteTag -> [ self deleteMeta: #tags id: (msg at: #value) model: model ].
        #setMetaTitle -> [ self setMeta: (msg at: #list) id: (msg at: #id) field: #title value: (msg at: #value) model: model ].
        #setMetaColor -> [ self setMeta: (msg at: #list) id: (msg at: #id) field: #color value: (msg at: #value) model: model ].
        #resetApp -> [
            | fresh |
            fresh := self freshModel.
            fresh at: #toast putImmutable: 'App reset'
        ].
        #_ -> [ model ]
    }
]

DeveloperBalanceApp >> go: route model: model [
    | next |
    next := model at: #route putImmutable: route.
    next := next at: #isFlyoutOpen putImmutable: false.
    next at: #toast putImmutable: ''
]

DeveloperBalanceApp >> findProjectId: id in: projects [
    | matches |
    matches := projects select: [ :project | (project at: #id) = id ].
    (matches size = 0) ifTrue: [ ^ nil ].
    ^ matches at: 1
]

DeveloperBalanceApp >> findTaskId: id in: projects [
    ^ projects inject: nil into: [ :found :project |
        (found == nil) ifFalse: [ found ] ifTrue: [
            | tasks |
            tasks := (project at: #tasks) select: [ :task | (task at: #id) = id ].
            (tasks size = 0) ifTrue: [ nil ] ifFalse: [ tasks at: 1 ]
        ]
    ]
]

DeveloperBalanceApp >> projects: projects setTask: id done: done [
    ^ projects collect: [ :project |
        project at: #tasks putImmutable: (
            (project at: #tasks) collect: [ :task |
                ((task at: #id) = id) ifTrue: [ task at: #done putImmutable: done ] ifFalse: [ task ]
            ]
        )
    ]
]

DeveloperBalanceApp >> projectsWithoutCompleted: projects [
    ^ projects collect: [ :project |
        project at: #tasks putImmutable: ((project at: #tasks) select: [ :task | (task at: #done) == false ])
    ]
]

DeveloperBalanceApp >> hasCompleted: projects [
    ^ projects inject: false into: [ :any :project |
        (any == true) ifTrue: [ true ] ifFalse: [
            (((project at: #tasks) select: [ :task | (task at: #done) == true ]) size > 0)
        ]
    ]
]

DeveloperBalanceApp >> allTasks: projects [
    ^ projects inject: #( ) into: [ :acc :project |
        acc concat: (project at: #tasks)
    ]
]

DeveloperBalanceApp >> seedIcons [
    ^ #(
        #{ #glyph -> ''. #announce -> 'Ribbon Icon selected' }
        #{ #glyph -> ''. #announce -> 'Ribbon Star Icon selected' }
        #{ #glyph -> ''. #announce -> 'Trophy Icon selected' }
        #{ #glyph -> ''. #announce -> 'Badge Icon selected' }
        #{ #glyph -> ''. #announce -> 'Book Icon selected' }
        #{ #glyph -> ''. #announce -> 'People Icon selected' }
        #{ #glyph -> ''. #announce -> 'Bot Icon selected' }
    )
]

DeveloperBalanceApp >> defaultIcon [
    ^ ((self seedIcons) at: 1) at: #glyph
]

DeveloperBalanceApp >> iconOf: project [
    | icon |
    icon := project at: #icon.
    (icon == nil) ifTrue: [ ^ self defaultIcon ].
    (icon = '') ifTrue: [ ^ self defaultIcon ].
    ^ icon
]

DeveloperBalanceApp >> findTagTitle: title in: tags [
    | matches |
    matches := tags select: [ :tag | (tag at: #title) = title ].
    (matches size = 0) ifTrue: [ ^ nil ].
    ^ matches at: 1
]

DeveloperBalanceApp >> projects: projects setTags: tags id: id [
    ^ projects collect: [ :project |
        ((project at: #id) = id) ifTrue: [ project at: #tags putImmutable: tags ] ifFalse: [ project ]
    ]
]

DeveloperBalanceApp >> toggleDraftTag: title model: model [
    | tags on catalog kept next toast |
    tags := model at: #draftTags.
    on := (self findTagTitle: title in: tags) notNil.
    catalog := self findTagTitle: title in: (model at: #tags).
    (catalog == nil) ifTrue: [ ^ model ].
    kept := on ifTrue: [ tags select: [ :tag | ((tag at: #title) = title) not ] ] ifFalse: [ tags addImmutable: catalog ].
    next := model at: #draftTags putImmutable: kept.
    toast := on ifTrue: [ 'Tag unselected' ] ifFalse: [ 'Tag selected' ].
    ^ ((model at: #draftId) = 0) ifTrue: [
        next at: #toast putImmutable: toast
    ] ifFalse: [
        | saved |
        saved := next at: #projects putImmutable: (self projects: (next at: #projects) setTags: kept id: (model at: #draftId)).
        saved at: #toast putImmutable: toast
    ]
]

DeveloperBalanceApp >> colorFor: title in: categories [
    | matches |
    matches := categories select: [ :item | (item at: #title) = title ].
    (matches size = 0) ifTrue: [ ^ '#512BD4' ].
    ^ (matches at: 1) at: #color
]

DeveloperBalanceApp >> openProjectId: id model: model [
    | project next |
    project := self findProjectId: id in: (model at: #projects).
    (project == nil) ifTrue: [ ^ model ].
    next := model at: #route putImmutable: #project.
    next := next at: #isFlyoutOpen putImmutable: false.
    next := next at: #draftId putImmutable: (project at: #id).
    next := next at: #draftName putImmutable: (project at: #name).
    next := next at: #draftDescription putImmutable: (project at: #description).
    next := next at: #draftCategory putImmutable: (project at: #category).
    next := next at: #draftIcon putImmutable: (self iconOf: project).
    next := next at: #draftTags putImmutable: (project at: #tags).
    next at: #toast putImmutable: ''
]

DeveloperBalanceApp >> openTaskId: id model: model [
    | task next |
    task := self findTaskId: id in: (model at: #projects).
    (task == nil) ifTrue: [ ^ model ].
    next := model at: #route putImmutable: #task.
    next := next at: #isFlyoutOpen putImmutable: false.
    next := next at: #draftId putImmutable: (task at: #id).
    next := next at: #draftTitle putImmutable: (task at: #title).
    next := next at: #draftDone putImmutable: ((task at: #done) == true).
    next := next at: #draftProjectId putImmutable: (task at: #projectId).
    next at: #toast putImmutable: ''
]

DeveloperBalanceApp >> beginTaskOn: model [
    | projects next |
    projects := model at: #projects.
    next := model at: #route putImmutable: #task.
    next := next at: #isFlyoutOpen putImmutable: false.
    next := next at: #draftId putImmutable: 0.
    next := next at: #draftTitle putImmutable: ''.
    next := next at: #draftDone putImmutable: false.
    next := next at: #draftProjectId putImmutable: (((projects size = 0) ifTrue: [ 0 ] ifFalse: [ ((projects at: 1) at: #id) ])).
    next at: #toast putImmutable: ''
]

DeveloperBalanceApp >> beginProjectOn: model [
    | next |
    next := model at: #route putImmutable: #project.
    next := next at: #isFlyoutOpen putImmutable: false.
    next := next at: #draftId putImmutable: 0.
    next := next at: #draftName putImmutable: ''.
    next := next at: #draftDescription putImmutable: ''.
    next := next at: #draftCategory putImmutable: 'work'.
    next := next at: #draftIcon putImmutable: (self defaultIcon).
    next := next at: #draftTags putImmutable: #( ).
    next at: #toast putImmutable: ''
]

DeveloperBalanceApp >> saveProjectOn: model [
    | id name description category color projects next |
    id := model at: #draftId.
    name := (model at: #draftName) asString.
    description := (model at: #draftDescription) asString.
    category := (model at: #draftCategory) asString.
    color := self colorFor: category in: (model at: #categories).
    projects := model at: #projects.
    (id = 0) ifTrue: [
        | project |
        id := model at: #nextId.
        project := #{ #id -> id. #name -> name. #description -> description. #category -> category. #color -> color. #icon -> (model at: #draftIcon). #tags -> (model at: #draftTags). #tasks -> #( ) }.
        next := model at: #projects putImmutable: (projects addImmutable: project).
        next := next at: #nextId putImmutable: (id + 1).
        next := next at: #route putImmutable: #projects.
        ^ next at: #toast putImmutable: 'Project saved'
    ].
    next := model at: #projects putImmutable: (projects collect: [ :project |
        ((project at: #id) = id) ifTrue: [
            | updated |
            updated := project at: #name putImmutable: name.
            updated := updated at: #description putImmutable: description.
            updated := updated at: #category putImmutable: category.
            updated := updated at: #color putImmutable: color.
            updated := updated at: #icon putImmutable: (model at: #draftIcon).
            updated at: #tags putImmutable: (model at: #draftTags)
        ] ifFalse: [ project ]
    ]).
    next := next at: #route putImmutable: #projects.
    ^ next at: #toast putImmutable: 'Project saved'
]

DeveloperBalanceApp >> deleteProjectOn: model [
    | id next |
    id := model at: #draftId.
    next := model at: #projects putImmutable: ((model at: #projects) select: [ :project | ((project at: #id) = id) not ]).
    next := next at: #route putImmutable: #projects.
    next at: #toast putImmutable: 'Project deleted'
]

DeveloperBalanceApp >> saveTaskOn: model [
    | id title done projectId projects next |
    id := model at: #draftId.
    title := (model at: #draftTitle) asString.
    done := (model at: #draftDone) == true.
    projectId := model at: #draftProjectId.
    projects := model at: #projects.
    (id = 0) ifTrue: [
        id := model at: #nextId.
        next := model at: #nextId putImmutable: (id + 1).
        next := next at: #projects putImmutable: (self projects: projects addTaskId: id title: title done: done projectId: projectId).
        next := next at: #route putImmutable: #dashboard.
        ^ next at: #toast putImmutable: 'Task saved'
    ].
    projects := self projects: projects removeTask: id.
    next := model at: #projects putImmutable: (self projects: projects addTaskId: id title: title done: done projectId: projectId).
    next := next at: #route putImmutable: #dashboard.
    next at: #toast putImmutable: 'Task saved'
]

DeveloperBalanceApp >> deleteTaskOn: model [
    | next |
    next := model at: #projects putImmutable: (self projects: (model at: #projects) removeTask: (model at: #draftId)).
    next := next at: #route putImmutable: #dashboard.
    next at: #toast putImmutable: 'Task deleted'
]

DeveloperBalanceApp >> projects: projects addTaskId: id title: title done: done projectId: projectId [
    ^ projects collect: [ :project |
        ((project at: #id) = projectId) ifTrue: [
            project at: #tasks putImmutable: ((project at: #tasks) addImmutable: #{ #id -> id. #title -> title. #done -> done. #projectId -> projectId })
        ] ifFalse: [ project ]
    ]
]

DeveloperBalanceApp >> projects: projects removeTask: id [
    ^ projects collect: [ :project |
        project at: #tasks putImmutable: ((project at: #tasks) select: [ :task | ((task at: #id) = id) not ])
    ]
]

DeveloperBalanceApp >> addMeta: key model: model [
    | items id item next |
    items := model at: key.
    id := model at: #nextId.
    item := #{ #id -> id. #title -> 'new'. #color -> '#888888' }.
    next := model at: key putImmutable: (items addImmutable: item).
    next at: #nextId putImmutable: (id + 1)
]

DeveloperBalanceApp >> deleteMeta: key id: id model: model [
    model at: key putImmutable: ((model at: key) select: [ :item | ((item at: #id) = id) not ])
]

DeveloperBalanceApp >> setMeta: key id: id field: field value: value model: model [
    model at: key putImmutable: ((model at: key) collect: [ :item |
        ((item at: #id) = id) ifTrue: [ item at: field putImmutable: value ] ifFalse: [ item ]
    ])
]

DeveloperBalanceApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | page |
    page := ((model at: #route) == #projects) ifTrue: [ self projectsView: model dispatch: dispatch ] ifFalse: [
        ((model at: #route) == #manage) ifTrue: [ self manageView: model dispatch: dispatch ] ifFalse: [
            ((model at: #route) == #project) ifTrue: [ self projectForm: model dispatch: dispatch ] ifFalse: [
                ((model at: #route) == #task) ifTrue: [ self taskForm: model dispatch: dispatch ] ifFalse: [
                    self dashboardView: model dispatch: dispatch
                ]
            ]
        ]
    ].
    ^ Flyout new
        isOpen: ((model at: #isFlyoutOpen) == true);
        paneWidth: 260;
        onDismiss: [ dispatch value: #closeFlyout ];
        flyout: (self menu: model dispatch: dispatch);
        detail: page;
        yourself
]

DeveloperBalanceApp >> pageShell: model title: title dispatch: dispatch body: body [
    ^ VerticalStack new
        equalChildren: true;
        spacing: 0;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        backgroundColor: '{AppThemeBinding Light=#F2F2F2, Dark=#17171a}';
        add: (Overlay new
            margin: '0,10,0,4';
            rowWeight: 0;
            add: (Label new
                text: title;
                fontSize: 22;
                bold;
                alignment: #center;
                verticalAlignment: #center;
                color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                yourself);
            add: (Hamburger new
                color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                margin: '4,0,0,0';
                alignment: #start;
                verticalAlignment: #center;
                onTap: [ dispatch value: #toggleFlyout ];
                yourself);
            add: (Button new
                text: 'Reset App';
                fontFamily: 'OpenSans';
                fontSize: 15;
                padding: '14,6';
                cornerRadius: 8;
                borderColor: '#D0D0D0';
                borderThickness: 1;
                backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#222228}';
                foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                alignment: #end;
                verticalAlignment: #center;
                margin: '0,0,12,0';
                visible: ((model at: #route) == #manage);
                onTap: [ dispatch value: #resetApp ];
                yourself);
            yourself);
        add: (Label new
            text: (model at: #toast) asString;
            margin: '16,0,16,4';
            color: '#512BD4';
            visible: ((((model at: #toast) asString) size) > 0);
            rowWeight: 0;
            yourself);
        add: body;
        yourself
]

DeveloperBalanceApp >> menu: model dispatch: dispatch [
    ^ VerticalStack new
        padding: 16;
        spacing: 8;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#17171a}';
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Label new text: 'Developer Balance'; fontSize: 20; bold; color: '#512BD4'; yourself);
        add: (Button new text: 'Dashboard'; alignment: #stretch; backgroundColor: '#00000000'; foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; onTap: [ dispatch value: #showDashboard ]; yourself);
        add: (Button new text: 'Projects'; alignment: #stretch; backgroundColor: '#00000000'; foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; onTap: [ dispatch value: #showProjects ]; yourself);
        add: (Button new text: 'Manage Meta'; alignment: #stretch; backgroundColor: '#00000000'; foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; onTap: [ dispatch value: #showManage ]; yourself);
        add: (Button new text: (((model at: #isDarkTheme) == true) ifTrue: [ 'Use light mode' ] ifFalse: [ 'Use dark mode' ]); alignment: #stretch; backgroundColor: '#DFD8F7'; foregroundColor: '#2B0B98'; onTap: [ dispatch value: #switchTheme ]; yourself);
        yourself
]

DeveloperBalanceApp >> dashboardView: model dispatch: dispatch [
    | projects categories cards tasks body |
    projects := model at: #projects.
    categories := model at: #categories.
    cards := projects inject: (HorizontalStack new spacing: 12; yourself) into: [ :row :project |
        row add: (self projectCard: project dispatch: dispatch)
    ].
    tasks := (self allTasks: projects) inject: (VerticalStack new spacing: 12; yourself) into: [ :col :task |
        col add: (self taskRow: task dispatch: dispatch)
    ].
    body := ScrollView new
        rowWeight: 1;
        add: (VerticalStack new
            spacing: 16;
            margin: '16,8,16,80';
            add: (Label new text: 'Task Categories'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: (self categoryChart: categories projects: projects);
            add: (Label new text: 'Projects'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: (ScrollView new orientation: #horizontal; add: cards; yourself);
            add: (HorizontalStack new
                add: (Label new text: 'Tasks'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
                add: (Button new
                    text: 'Clean';
                    backgroundColor: '#00000000';
                    foregroundColor: '#512BD4';
                    visible: ((self hasCompleted: projects) == true);
                    onTap: [ dispatch value: #cleanTasks ];
                    yourself);
                yourself);
            add: tasks;
            yourself);
        yourself.
    ^ Overlay new
        add: (self pageShell: model title: ('' headingDateString) dispatch: dispatch body: body);
        add: (Button new
            text: '+';
            fontSize: 28;
            width: 60;
            height: 60;
            cornerRadius: 30;
            margin: 24;
            backgroundColor: '#512BD4';
            foregroundColor: '#FFFFFF';
            alignment: #end;
            verticalAlignment: #bottom;
            onTap: [ dispatch value: #addTask ];
            yourself);
        yourself
]

DeveloperBalanceApp >> categoryChart: categories projects: projects [
    | slices |
    slices := categories collect: [ :category |
        | title count |
        title := category at: #title.
        count := (projects select: [ :project | (project at: #category) = title ]) inject: 0 into: [ :n :project | n + ((project at: #tasks) size) ].
        #{ #title -> title. #value -> count. #color -> (category at: #color) }
    ].
    ^ Card new
        height: 200;
        cornerRadius: 20;
        borderThickness: 0;
        padding: 0;
        backgroundColor: '{AppThemeBinding Light=#E0E0E0, Dark=#222228}';
        add: (DoughnutChart new
            height: 200;
            slices: slices;
            yourself);
        yourself
]

DeveloperBalanceApp >> projectCard: project dispatch: dispatch [
    | tags |
    tags := (project at: #tags) inject: (HorizontalStack new spacing: 6; yourself) into: [ :row :tag |
        row add: (Label new
            text: (tag at: #title);
            padding: '12,6';
            cornerRadius: 16;
            fontSize: 14;
            backgroundColor: (tag at: #color);
            color: '#FFFFFF';
            yourself)
    ].
    ^ Card new
        width: 200;
        padding: 15;
        spacing: 15;
        cornerRadius: 20;
        borderThickness: 0;
        backgroundColor: '{AppThemeBinding Light=#E0E0E0, Dark=#222228}';
        onTap: [ dispatch value: #{ #type -> #openProject. #value -> (project at: #id) } ];
        add: (Label new
            text: (self iconOf: project);
            fontFamily: 'FluentSystemIcons';
            fontSize: 22;
            color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
            yourself);
        add: (Label new text: ((project at: #name) asString) asUppercase; fontSize: 14; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
        add: (Label new text: (project at: #description); fontSize: 16; color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
        add: tags;
        yourself
]

DeveloperBalanceApp >> taskRow: task dispatch: dispatch [
    ^ Card new
        padding: 15;
        cornerRadius: 20;
        borderThickness: 0;
        backgroundColor: '{AppThemeBinding Light=#E0E0E0, Dark=#222228}';
        add: (HorizontalStack new
            spacing: 8;
            add: (CheckBox new
                isChecked: ((task at: #done) == true);
                onChange: [ :val | dispatch value: #{ #type -> #toggleTask. #value -> (task at: #id). #done -> val } ];
                yourself);
            add: (Label new
                text: (task at: #title);
                fontSize: 16;
                color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                onTap: [ dispatch value: #{ #type -> #openTask. #value -> (task at: #id) } ];
                yourself);
            yourself);
        yourself
]

DeveloperBalanceApp >> projectsView: model dispatch: dispatch [
    | cards body |
    cards := (model at: #projects) inject: (VerticalStack new spacing: 10; yourself) into: [ :col :project |
        col add: (Card new
            padding: 12;
            cornerRadius: 8;
            borderThickness: 0;
            backgroundColor: '{AppThemeBinding Light=#E0E0E0, Dark=#222228}';
            onTap: [ dispatch value: #{ #type -> #openProject. #value -> (project at: #id) } ];
            add: (Label new text: (project at: #name); fontSize: 24; color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
            add: (Label new text: (project at: #description); color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
            yourself)
    ].
    body := ScrollView new
        margin: 16;
        rowWeight: 1;
        add: cards;
        yourself.
    ^ Overlay new
        add: (self pageShell: model title: 'Projects' dispatch: dispatch body: body);
        add: (Button new
            text: '+';
            fontSize: 28;
            width: 60;
            height: 60;
            cornerRadius: 30;
            margin: 24;
            backgroundColor: '#512BD4';
            foregroundColor: '#FFFFFF';
            alignment: #end;
            verticalAlignment: #bottom;
            onTap: [ dispatch value: #addProject ];
            yourself);
        yourself
]

DeveloperBalanceApp >> projectForm: model dispatch: dispatch [
    | chips icons tagChips body |
    chips := (model at: #categories) inject: (HorizontalStack new spacing: 8; yourself) into: [ :row :category |
        | on |
        on := (category at: #title) = (model at: #draftCategory).
        row add: (Button new
            text: (category at: #title);
            cornerRadius: 16;
            padding: '12,6';
            backgroundColor: (on ifTrue: [ category at: #color ] ifFalse: [ '#E0E0E0' ]);
            foregroundColor: (on ifTrue: [ '#FFFFFF' ] ifFalse: [ '#0D0D0D' ]);
            onTap: [ dispatch value: #{ #type -> #setDraftCategory. #value -> (category at: #title) } ];
            yourself)
    ].
    icons := (self seedIcons) inject: (HorizontalStack new spacing: 12; yourself) into: [ :row :icon |
        | on |
        on := (icon at: #glyph) = (model at: #draftIcon).
        row add: (VerticalStack new
            spacing: 4;
            add: (Label new
                text: (icon at: #glyph);
                fontFamily: 'FluentSystemIcons';
                fontSize: 24;
                alignment: #center;
                color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                onTap: [ dispatch value: #{ #type -> #iconSelected. #value -> (icon at: #glyph). #announce -> (icon at: #announce) } ];
                yourself);
            add: (Card new
                width: 28;
                height: 4;
                padding: 0;
                borderThickness: 0;
                cornerRadius: 2;
                backgroundColor: '#512BD4';
                visible: on;
                yourself);
            yourself)
    ].
    tagChips := (model at: #tags) inject: (HorizontalStack new spacing: 8; yourself) into: [ :row :tag |
        | on |
        on := (self findTagTitle: (tag at: #title) in: (model at: #draftTags)) notNil.
        row add: (Button new
            text: (tag at: #title);
            cornerRadius: 22;
            padding: '18,8';
            backgroundColor: (on ifTrue: [ tag at: #color ] ifFalse: [ '{AppThemeBinding Light=#E0E0E0, Dark=#222228}' ]);
            foregroundColor: (on ifTrue: [ '{AppThemeBinding Light=#F2F2F2, Dark=#17171a}' ] ifFalse: [ '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}' ]);
            onTap: [ dispatch value: #{ #type -> #selectionChanged. #value -> (tag at: #title) } ];
            yourself)
    ].
    body := ScrollView new
        rowWeight: 1;
        add: (VerticalStack new
            spacing: 12;
            margin: 16;
            add: (Label new text: 'Name'; color: '#512BD4'; yourself);
            add: (TextField new text: (model at: #draftName) asString; onChange: [ :val | dispatch value: #{ #type -> #setDraftName. #value -> val } ]; yourself);
            add: (Label new text: 'Description'; color: '#512BD4'; yourself);
            add: (TextField new text: (model at: #draftDescription) asString; onChange: [ :val | dispatch value: #{ #type -> #setDraftDescription. #value -> val } ]; yourself);
            add: (Label new text: 'Category'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: chips;
            add: (Label new text: 'Icon'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: icons;
            add: (Label new text: 'Tags'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: tagChips;
            add: (Button new text: 'Save'; backgroundColor: '#512BD4'; foregroundColor: '#FFFFFF'; padding: 12; onTap: [ dispatch value: #saveProject ]; yourself);
            add: (Button new text: 'Delete'; backgroundColor: '#00000000'; foregroundColor: '#B00020'; visible: (((model at: #draftId) = 0) not); onTap: [ dispatch value: #deleteProject ]; yourself);
            yourself);
        yourself.
    ^ self pageShell: model title: 'Project' dispatch: dispatch body: body
]

DeveloperBalanceApp >> taskForm: model dispatch: dispatch [
    | chips body |
    chips := (model at: #projects) inject: (VerticalStack new spacing: 6; yourself) into: [ :col :project |
        | on |
        on := (project at: #id) = (model at: #draftProjectId).
        col add: (Button new
            text: (project at: #name);
            alignment: #stretch;
            backgroundColor: (on ifTrue: [ '#512BD4' ] ifFalse: [ '#E0E0E0' ]);
            foregroundColor: (on ifTrue: [ '#FFFFFF' ] ifFalse: [ '#0D0D0D' ]);
            onTap: [ dispatch value: #{ #type -> #setDraftProject. #value -> (project at: #id) } ];
            yourself)
    ].
    body := ScrollView new
        rowWeight: 1;
        add: (VerticalStack new
            spacing: 12;
            margin: 16;
            add: (Label new text: 'Task'; color: '#512BD4'; yourself);
            add: (TextField new text: (model at: #draftTitle) asString; onChange: [ :val | dispatch value: #{ #type -> #setDraftTitle. #value -> val } ]; yourself);
            add: (HorizontalStack new
                spacing: 8;
                add: (CheckBox new isChecked: ((model at: #draftDone) == true); onChange: [ :val | dispatch value: #{ #type -> #setDraftDone. #value -> val } ]; yourself);
                add: (Label new text: 'Completed'; color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
                yourself);
            add: (Label new text: 'Project'; fontSize: 20; bold; color: '{AppThemeBinding Light=#404040, Dark=#919191}'; yourself);
            add: chips;
            add: (Button new text: 'Save'; backgroundColor: '#512BD4'; foregroundColor: '#FFFFFF'; padding: 12; onTap: [ dispatch value: #saveTask ]; yourself);
            add: (Button new text: 'Delete'; backgroundColor: '#00000000'; foregroundColor: '#B00020'; visible: (((model at: #draftId) = 0) not); onTap: [ dispatch value: #deleteTask ]; yourself);
            yourself);
        yourself.
    ^ self pageShell: model title: 'Task' dispatch: dispatch body: body
]

DeveloperBalanceApp >> manageView: model dispatch: dispatch [
    | categories tags body |
    categories := (model at: #categories) inject: (VerticalStack new spacing: 15; yourself) into: [ :col :item |
        col add: (self metaRow: item list: #categories dispatch: dispatch)
    ].
    tags := (model at: #tags) inject: (VerticalStack new spacing: 15; yourself) into: [ :col :item |
        col add: (self metaRow: item list: #tags dispatch: dispatch)
    ].
    body := ScrollView new
        rowWeight: 1;
        add: (VerticalStack new
            spacing: 15;
            margin: 30;
            add: (Label new text: 'Categories'; fontFamily: 'SegoeUI'; fontSize: 22; color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
            add: categories;
            add: (self metaSaveBar: #saveCategories addMsg: #addCategory dispatch: dispatch);
            add: (Label new text: 'Tags'; fontFamily: 'SegoeUI'; fontSize: 22; color: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}'; yourself);
            add: tags;
            add: (self metaSaveBar: #saveTags addMsg: #addTag dispatch: dispatch);
            yourself);
        yourself.
    ^ self pageShell: model title: 'Categories and Tags' dispatch: dispatch body: body
]

DeveloperBalanceApp >> metaField: text onChange: change [
    ^ TextField new
        text: text;
        fontFamily: 'OpenSans';
        fontSize: 24;
        height: 52;
        cornerRadius: 8;
        borderColor: '{AppThemeBinding Light=#C8C8C8, Dark=#3A3A40}';
        borderThickness: 1;
        backgroundColor: '{AppThemeBinding Light=#FFFFFF, Dark=#222228}';
        foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
        onChange: change;
        yourself
]

DeveloperBalanceApp >> metaSaveBar: saveMsg addMsg: addMsg dispatch: dispatch [
    ^ Grid new
        columns: 2;
        columnWidths: '*,auto';
        spacing: 15;
        margin: '0,10,0,0';
        add: (Button new
            column: 0;
            text: 'Save';
            fontFamily: 'OpenSans';
            fontSize: 18;
            height: 60;
            cornerRadius: 8;
            backgroundColor: '#512BD4';
            foregroundColor: '#FFFFFF';
            onTap: [ dispatch value: saveMsg ];
            yourself);
        add: (Button new
            column: 1;
            text: '';
            fontFamily: 'FluentSystemIcons';
            fontSize: 26;
            width: 60;
            height: 60;
            cornerRadius: 8;
            backgroundColor: '#512BD4';
            foregroundColor: '#FFFFFF';
            onTap: [ dispatch value: addMsg ];
            yourself);
        yourself
]

DeveloperBalanceApp >> metaRow: item list: list dispatch: dispatch [
    | deleteMsg |
    deleteMsg := (list == #categories) ifTrue: [ #deleteCategory ] ifFalse: [ #deleteTag ].
    ^ Grid new
        columns: 4;
        columnWidths: '4*,3*,30,auto';
        spacing: 15;
        add: (self metaField: (item at: #title) asString onChange: [ :val | dispatch value: #{ #type -> #setMetaTitle. #list -> list. #id -> (item at: #id). #value -> val } ]);
        add: ((self metaField: (item at: #color) asString onChange: [ :val | dispatch value: #{ #type -> #setMetaColor. #list -> list. #id -> (item at: #id). #value -> val } ]) column: 1);
        add: (Card new
            column: 2;
            width: 30;
            height: 30;
            padding: 0;
            borderThickness: 0;
            cornerRadius: 2;
            backgroundColor: (item at: #color);
            yourself);
        add: (Button new
            column: 3;
            text: '';
            fontFamily: 'FluentSystemIcons';
            fontSize: 28;
            width: 44;
            height: 44;
            backgroundColor: '#00000000';
            foregroundColor: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
            onTap: [ dispatch value: #{ #type -> deleteMsg. #value -> (item at: #id) } ];
            yourself);
        yourself
]

"Migrated from MAUI ManageMetaPage.xaml + ManageMetaPageModel"
SmalltalkMVUApp subclass: #ManageMetaPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ManageMetaPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #categories -> #( ).
        #tags -> #( ).
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

ManageMetaPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #appearing -> [
            "TODO (MAUI line 1): LoadData();"
            model at: #status putImmutable: 'appearing fired'
        ].
        #saveCategories -> [
            "TODO (MAUI line 44): foreach (var category in Categories) 		{ 			await _categoryRepository.SaveItemAsync(category); 		}"
            "TODO (MAUI line 49): await AppShell.DisplayToastAsync('Categories saved');"
            "TODO (MAUI line 50): SemanticScreenReader.Announce('Categories saved');"
            model at: #status putImmutable: 'saveCategories fired'
        ].
        #deleteCategory -> [
            "TODO (MAUI line 56): Categories.Remove(category);"
            "TODO (MAUI line 57): await _categoryRepository.DeleteItemAsync(category);"
            "TODO (MAUI line 58): await AppShell.DisplayToastAsync('Category deleted');"
            "TODO (MAUI line 59): SemanticScreenReader.Announce('Category deleted');"
            model at: #status putImmutable: 'deleteCategory fired'
        ].
        #addCategory -> [
            "TODO (MAUI line 65): var category = new Category();"
            "TODO (MAUI line 66): Categories.Add(category);"
            "TODO (MAUI line 67): await _categoryRepository.SaveItemAsync(category);"
            "TODO (MAUI line 68): await AppShell.DisplayToastAsync('Category added');"
            "TODO (MAUI line 69): SemanticScreenReader.Announce('Category added');"
            model at: #status putImmutable: 'addCategory fired'
        ].
        #saveTags -> [
            "TODO (MAUI line 75): foreach (var tag in Tags) 		{ 			await _tagRepository.SaveItemAsync(tag); 		}"
            "TODO (MAUI line 80): await AppShell.DisplayToastAsync('Tags saved');"
            "TODO (MAUI line 81): SemanticScreenReader.Announce('Tags saved');"
            model at: #status putImmutable: 'saveTags fired'
        ].
        #deleteTag -> [
            "TODO (MAUI line 87): Tags.Remove(tag);"
            "TODO (MAUI line 88): await _tagRepository.DeleteItemAsync(tag);"
            "TODO (MAUI line 89): await AppShell.DisplayToastAsync('Tag deleted');"
            "TODO (MAUI line 90): SemanticScreenReader.Announce('Tags deleted');"
            model at: #status putImmutable: 'deleteTag fired'
        ].
        #addTag -> [
            "TODO (MAUI line 96): var tag = new Tag();"
            "TODO (MAUI line 97): Tags.Add(tag);"
            "TODO (MAUI line 98): await _tagRepository.SaveItemAsync(tag);"
            "TODO (MAUI line 99): await AppShell.DisplayToastAsync('Tag added');"
            "TODO (MAUI line 100): SemanticScreenReader.Announce('Tags added');"
            model at: #status putImmutable: 'addTag fired'
        ].
        #reset -> [
            "TODO (MAUI line 106): Preferences.Default.Remove('is_seeded');"
            "TODO (MAUI line 107): await _seedDataService.LoadSeedDataAsync();"
            "TODO (MAUI line 108): Preferences.Default.Set('is_seeded', true);"
            "TODO (MAUI line 109): await Shell.Current.GoToAsync('//main');"
            model at: #status putImmutable: 'reset fired'
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

ManageMetaPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (VerticalStack new
            padding: 30;
            spacing: 15;
            add: (Label new
                text: 'Categories';
                fontSize: 22;
                bold;
                fontFamily: '{OnPlatform WinUI=SegoeSemibold, iOS=.SFUI-SemiBold, MacCatalyst=.SFUI-SemiBold, Default=''''}';
                color: '#1C1C1E';
                yourself);
            add: (VerticalStack new
                spacing: 15;
                yourself);
            add: (VerticalStack new
                spacing: 8;
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 15;
                    add: (Button new
                        text: 'Save';
                        padding: '14,10';
                        cornerRadius: 8;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                        fontSize: 18;
                        fontFamily: 'OpenSansRegular';
                        foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                        alignment: #stretch;
                        minimumWidth: 44;
                        onTap: [ dispatch value: #saveCategories ];
                        yourself);
                    add: (Button new
                        text: 'Button';
                        padding: '14,10';
                        cornerRadius: 8;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                        fontSize: 18;
                        fontFamily: 'OpenSansRegular';
                        foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                        alignment: #stretch;
                        imageSource: '{AppThemeBinding Light=White, Dark=#C3C3C3}';
                        minimumWidth: 44;
                        onTap: [ dispatch value: #addCategory ];
                        yourself);
                    yourself);
                yourself);
            add: (Label new
                text: 'Tags';
                fontSize: 22;
                bold;
                fontFamily: '{OnPlatform WinUI=SegoeSemibold, iOS=.SFUI-SemiBold, MacCatalyst=.SFUI-SemiBold, Default=''''}';
                color: '#1C1C1E';
                yourself);
            add: (VerticalStack new
                spacing: 15;
                yourself);
            add: (VerticalStack new
                spacing: 8;
                add: (DockPanel new
                    equalChildren: true;
                    spacing: 15;
                    add: (Button new
                        text: 'Save';
                        padding: '14,10';
                        cornerRadius: 8;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                        fontSize: 18;
                        fontFamily: 'OpenSansRegular';
                        foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                        alignment: #stretch;
                        minimumWidth: 44;
                        onTap: [ dispatch value: #saveTags ];
                        yourself);
                    add: (Button new
                        text: 'Button';
                        padding: '14,10';
                        cornerRadius: 8;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                        fontSize: 18;
                        fontFamily: 'OpenSansRegular';
                        foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                        alignment: #stretch;
                        imageSource: '{AppThemeBinding Light=White, Dark=#C3C3C3}';
                        minimumWidth: 44;
                        onTap: [ dispatch value: #addTag ];
                        yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

"Migrated from MAUI ProjectDetailPage.xaml + ProjectDetailPageModel"
SmalltalkMVUApp subclass: #ProjectDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ProjectDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #name -> ''.
        #description -> ''.
        #tasks -> #( ).
        #categories -> #( ).
        #category -> nil.
        #categoryIndex -> -1.
        #allTags -> #( ).
        #icon -> ''.
        #isBusy -> false.
        #icons -> #( ).
        #selectedTags -> #( ).
        #status -> 'Light theme'.
        #hasCompletedTasks -> ''.
        #isDarkTheme -> false
    }
]

ProjectDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setDescription -> [
            model at: #description putImmutable: (msg at: #value)
        ].
        #setName -> [
            model at: #name putImmutable: (msg at: #value)
        ].
        #taskCompleted -> [
            "TODO (MAUI line 183): await _taskRepository.SaveItemAsync(task);"
            "TODO (MAUI line 184): OnPropertyChanged(nameof(HasCompletedTasks));"
            model at: #status putImmutable: 'taskCompleted fired'
        ].
        #save -> [
    | opt summary next log |
    opt := model at: #selectedOutputOption.
    summary := (opt asString = 'Lines')
        ifTrue: [ 'Save: JustLines' ]
        ifFalse: [ 'Save: All' ].
    log := summary, ' — save requested', String crlf, (model at: #logs) asString.
    next := model at: #logs putImmutable: log.
    next at: #status putImmutable: summary
].
        #addTask -> [
            "TODO (MAUI line 228): if (_project is null) 		{ 			_errorHandler.HandleError( 				new Exception('Project is null. Canno..."
            "TODO (MAUI line 238): await Shell.Current.GoToAsync($'task', 			new ShellNavigationQueryParameters(){ 				{TaskDetailPa..."
            model at: #status putImmutable: 'addTask fired'
        ].
        #delete -> [
            "TODO (MAUI line 247): if (_project.IsNullOrNew()) 		{ 			await Shell.Current.GoToAsync('..'); 			return; 		}"
            "TODO (MAUI line 253): await _projectRepository.DeleteItemAsync(_project);"
            "TODO (MAUI line 254): await Shell.Current.GoToAsync('..');"
            "TODO (MAUI line 255): await AppShell.DisplayToastAsync('Project deleted');"
            model at: #status putImmutable: 'delete fired'
        ].
        #navigateToTask -> [
            "TODO (MAUI line 1): Shell.Current.GoToAsync($'task?id={task.ID}');"
            model at: #status putImmutable: 'navigateToTask fired'
        ].
        #toggleTag -> [
            "TODO (MAUI line 265): tag.IsSelected = !tag.IsSelected;"
            "TODO (MAUI line 267): if (!_project.IsNullOrNew()) 		{ 			if (tag.IsSelected) 			{ 				await _tagRepository.SaveItemAsy..."
            "TODO (MAUI line 279): AllTags = new(AllTags);"
            "TODO (MAUI line 280): SemanticScreenReader.Announce($'{tag.Title} {(tag.IsSelected ? 'selected' : 'unselected')}');"
            model at: #status putImmutable: 'toggleTag fired'
        ].
        #iconSelected -> [
            "TODO (MAUI line 286): SemanticScreenReader.Announce($'{icon.Description} selected');"
            model at: #status putImmutable: 'iconSelected fired'
        ].
        #cleanTasks -> [
            "TODO (MAUI line 292): var completedTasks = Tasks.Where(t => t.IsCompleted).ToArray();"
            "TODO (MAUI line 293): foreach (var task in completedTasks) 		{ 			await _taskRepository.DeleteItemAsync(task); 			Tasks..."
            "TODO (MAUI line 299): Tasks = new(Tasks);"
            "TODO (MAUI line 300): OnPropertyChanged(nameof(HasCompletedTasks));"
            "TODO (MAUI line 301): await AppShell.DisplayToastAsync('All cleaned up!');"
            model at: #status putImmutable: 'cleanTasks fired'
        ].
        #selectionChanged -> [
            "TODO (MAUI line 307): if (parameter is IEnumerable<object> enumerableParameter) 		{ 			var currentSelection = enumerabl..."
            model at: #status putImmutable: 'selectionChanged fired'
        ].
        #selectCategory -> [
            model at: #category putImmutable: (msg at: #value) asString
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

ProjectDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (Overlay new
            add: (ScrollView new
                add: (VerticalStack new
                    padding: 30;
                    spacing: 15;
                    add: (Label new text: 'Name'; fontSize: 13; color: '#6E6E73'; yourself);
                    add: (TextField new text: (model at: #name); placeholder: 'Name'; onChange: [ :val | dispatch value: #{ #type -> #setName. #value -> val } ]; yourself);
                    add: (Label new text: 'Description'; fontSize: 13; color: '#6E6E73'; yourself);
                    add: (TextField new text: (model at: #description); placeholder: 'Description'; onChange: [ :val | dispatch value: #{ #type -> #setDescription. #value -> val } ]; yourself);
                    add: (Label new text: 'Category'; fontSize: 13; color: '#6E6E73'; yourself);
                    add: (TextField new text: (model at: #category); placeholder: 'Category'; onChange: [ :val | dispatch value: #{ #type -> #setCategory. #value -> val } ]; yourself);
                    add: (Label new
                        text: 'Icon';
                        fontSize: 22;
                        bold;
                        fontFamily: '{OnPlatform WinUI=SegoeSemibold, iOS=.SFUI-SemiBold, MacCatalyst=.SFUI-SemiBold, Default=''''}';
                        color: '#1C1C1E';
                        yourself);
                    add: (ListView new
                        items: (model at: #icons);
                        margin: '0,0,0,15';
                        height: 44;
                        spacing: 8;
                        selectedItem: (model at: #icon);
                        yourself);
                    add: (Label new
                        text: 'Tags';
                        fontSize: 22;
                        bold;
                        fontFamily: '{OnPlatform WinUI=SegoeSemibold, iOS=.SFUI-SemiBold, MacCatalyst=.SFUI-SemiBold, Default=''''}';
                        color: '#1C1C1E';
                        yourself);
                    add: (ListView new items: (model at: #allTags); margin: '0,0,0,15'; height: 44; spacing: 8; yourself);
                    add: (Button new
                        text: 'Save';
                        padding: '14,10';
                        cornerRadius: 8;
                        backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                        fontSize: 18;
                        fontFamily: 'OpenSansRegular';
                        foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                        alignment: #stretch;
                        minimumWidth: 44;
                        onTap: [ dispatch value: #save ];
                        yourself);
                    add: (VerticalStack new
                        spacing: 8;
                        add: (Overlay new
                            add: (Label new
                                text: 'Tasks';
                                alignment: #center;
                                fontSize: 22;
                                bold;
                                fontFamily: '{OnPlatform WinUI=SegoeSemibold, iOS=.SFUI-SemiBold, MacCatalyst=.SFUI-SemiBold, Default=''''}';
                                color: '#1C1C1E';
                                yourself);
                            add: (ImageButton new
                                source: '{AppThemeBinding Light=#0D0D0D, Dark=#C3C3C3}';
                                cornerRadius: 0;
                                width: 44;
                                height: 44;
                                opacity: 1;
                                backgroundColor: '{AppThemeBinding Light=#F2F2F2, Dark=#17171a}';
                                alignment: #end;
                                yourself);
                        yourself);
                        yourself);
                    add: (VerticalStack new
                        spacing: 15;
                        yourself);
                    yourself);
                yourself);
            add: (Button new
                text: '+';
                width: 60;
                height: 60;
                cornerRadius: 30;
                fontSize: 28;
                backgroundColor: '#512BD4';
                foregroundColor: '#FFFFFF';
                alignment: #end;
                verticalAlignment: #end;
                margin: 30;
                onTap: [ dispatch value: #addProject ];
                yourself);
        yourself);
        yourself
]

"Migrated from MAUI ProjectListPage.xaml + ProjectListPageModel"
SmalltalkMVUApp subclass: #ProjectListPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

ProjectListPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #projects -> #( ).
        #selectedProject -> nil.
        #status -> ''
    }
]

ProjectListPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #appearing -> [
            "TODO (MAUI line 27): Projects = await _projectRepository.ListAsync();"
            model at: #status putImmutable: 'appearing fired'
        ].
        #navigateToProject -> [
            "TODO (MAUI line 1): project is null ? null : Shell.Current.GoToAsync($'project?id={project.ID}');"
            model at: #status putImmutable: 'navigateToProject fired'
        ].
        #addProject -> [
            "TODO (MAUI line 37): await Shell.Current.GoToAsync($'project');"
            model at: #status putImmutable: 'addProject fired'
        ].
        #_ -> [ model ]
    }
]

ProjectListPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        add: (Overlay new
            add: (ListView new items: (model at: #projects); margin: 30; spacing: 8; selectedItem: (model at: #selectedProject); yourself);
            add: (Button new
                text: '+';
                width: 60;
                height: 60;
                cornerRadius: 30;
                fontSize: 28;
                backgroundColor: '#512BD4';
                foregroundColor: '#FFFFFF';
                alignment: #end;
                verticalAlignment: #end;
                margin: 30;
                onTap: [ dispatch value: #addProject ];
                yourself);
        yourself);
        yourself
]

"Migrated from MAUI TaskDetailPage.xaml + TaskDetailPageModel"
SmalltalkMVUApp subclass: #TaskDetailPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TaskDetailPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #title -> ''.
        #isCompleted -> false.
        #projects -> #( ).
        #project -> nil.
        #selectedProjectIndex -> -1.
        #isExistingProject -> false.
        #status -> 'Light theme'.
        #isDarkTheme -> false
    }
]

TaskDetailPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #setIsCompleted -> [
            model at: #isCompleted putImmutable: (msg at: #value)
        ].
        #setTitle -> [
            model at: #title putImmutable: (msg at: #value)
        ].
        #save -> [
            "TODO (MAUI line 124): if (_task is null) 		{ 			_errorHandler.HandleError( 				new Exception('Task or project is null. ..."
            "TODO (MAUI line 132): _task.Title = Title;"
            "TODO (MAUI line 134): int projectId = Project?.ID ?? 0;"
            "TODO (MAUI line 136): if (Projects.Count > SelectedProjectIndex && SelectedProjectIndex >= 0) 			_task.ProjectID = proj..."
            "TODO (MAUI line 139): _task.IsCompleted = IsCompleted;"
            "TODO (MAUI line 141): if (Project?.ID == projectId && !Project.Tasks.Contains(_task)) 			Project.Tasks.Add(_task);"
            "TODO (MAUI line 144): if (_task.ProjectID > 0) 			_taskRepository.SaveItemAsync(_task).FireAndForgetSafeAsync(_errorHan..."
            "TODO (MAUI line 147): await Shell.Current.GoToAsync('..?refresh=true');"
            "TODO (MAUI line 149): if (_task.ID > 0) 			await AppShell.DisplayToastAsync('Task saved');"
            model at: #status putImmutable: 'save fired'
        ].
        #delete -> [
            "TODO (MAUI line 156): if (_task is null || Project is null) 		{ 			_errorHandler.HandleError( 				new Exception('Task i..."
            "TODO (MAUI line 164): if (Project.Tasks.Contains(_task)) 			Project.Tasks.Remove(_task);"
            "TODO (MAUI line 167): if (_task.ID > 0) 			await _taskRepository.DeleteItemAsync(_task);"
            "TODO (MAUI line 170): await Shell.Current.GoToAsync('..?refresh=true');"
            "TODO (MAUI line 171): await AppShell.DisplayToastAsync('Task deleted');"
            model at: #status putImmutable: 'delete fired'
        ].
        #selectProject -> [
            model at: #project putImmutable: (msg at: #value) asString
        ].
        #switch_Toggled -> [
            | next dark |
            dark := (msg at: #value) == true.
            next := model at: #isDarkTheme putImmutable: dark.
            next at: #status putImmutable: (dark ifTrue: [ 'Dark theme' ] ifFalse: [ 'Light theme' ])
        ].
        #_ -> [ model ]
    }
]

TaskDetailPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ VerticalStack new
        spacing: 8;
        userAppTheme: (((model at: #isDarkTheme) == true) ifTrue: [ #dark ] ifFalse: [ #light ]);
        add: (ScrollView new
            add: (VerticalStack new
                padding: 30;
                spacing: 15;
                add: (Label new text: 'Task'; fontSize: 13; color: '#6E6E73'; yourself);
                add: (TextField new text: (model at: #title); placeholder: 'Task'; onChange: [ :val | dispatch value: #{ #type -> #setTitle. #value -> val } ]; yourself);
                add: (Label new text: 'Completed'; fontSize: 13; color: '#6E6E73'; yourself);
                add: (Switch new isOn: ((model at: #isCompleted) == true); onChange: [ :val | dispatch value: #{ #type -> #switch_Toggled. #value -> val } ]; yourself);
                add: (Label new text: 'Project'; fontSize: 13; color: '#6E6E73'; yourself);
                add: (TextField new text: (model at: #project); placeholder: 'Project'; onChange: [ :val | dispatch value: #{ #type -> #selectProject. #value -> val } ]; yourself);
                add: (Button new
                    text: 'Save';
                    padding: '14,10';
                    cornerRadius: 8;
                    backgroundColor: '{AppThemeBinding Light=#512BD4, Dark=#512BD4}';
                    fontSize: 18;
                    fontFamily: 'OpenSansRegular';
                    foregroundColor: '{AppThemeBinding Light=White, Dark=White}';
                    alignment: #stretch;
                    minimumWidth: 44;
                    onTap: [ dispatch value: #save ];
                    yourself);
                yourself);
            yourself);
        yourself
]
