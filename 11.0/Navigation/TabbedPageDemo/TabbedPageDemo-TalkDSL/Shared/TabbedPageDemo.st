"TabbedPage Demo — ItemsSource of monkeys; ItemTemplate ContentPage per monkey."
SmalltalkMVUApp subclass: #TabbedPageDemoPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageDemoPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #tab -> 'Chimpanzee'.
        #isDarkTheme -> false
    }
]

TabbedPageDemoPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectTab -> [
            model at: #tab putImmutable: (msg at: #value) asString
        ].
        #_ -> [ model ]
    }
]

TabbedPageDemoPageApp >> monkeyFor: model [
    <protocol: 'helpers'>
    | tab |
    tab := (model at: #tab) asString.
    (tab = 'Orangutan') ifTrue: [
        ^ #{
            #name -> 'Orangutan'.
            #family -> 'Hominidae'.
            #subfamily -> 'Ponginae'.
            #tribe -> ''.
            #genus -> 'Pongo'.
            #photo -> 'orangutan.png'
        }
    ].
    (tab = 'Tamarin') ifTrue: [
        ^ #{
            #name -> 'Tamarin'.
            #family -> 'Callitrichidae'.
            #subfamily -> ''.
            #tribe -> ''.
            #genus -> 'Saguinus'.
            #photo -> 'speak_no_evil_monkey.png'
        }
    ].
    ^ #{
        #name -> 'Chimpanzee'.
        #family -> 'Hominidae'.
        #subfamily -> 'Homininae'.
        #tribe -> 'Panini'.
        #genus -> 'Pan'.
        #photo -> 'monkey_face.png'
    }
]

TabbedPageDemoPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self tabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self pageBody: model);
        yourself
]

TabbedPageDemoPageApp >> tabBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab |
    tab := (model at: #tab) asString.
    ^ Card new
        padding: '8,6,8,10';
        cornerRadius: 0;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (HorizontalStack new
            spacing: 4;
            equalChildren: true;
            add: (self tabItem: 'Chimpanzee' selected: (tab = 'Chimpanzee') dispatch: dispatch);
            add: (self tabItem: 'Orangutan' selected: (tab = 'Orangutan') dispatch: dispatch);
            add: (self tabItem: 'Tamarin' selected: (tab = 'Tamarin') dispatch: dispatch);
            yourself);
        yourself
]

TabbedPageDemoPageApp >> tabItem: title selected: selected dispatch: dispatch [
    <protocol: 'ui-views'>
    | color bg |
    color := selected ifTrue: [ '#512BD4' ] ifFalse: [ '#6B6682' ].
    bg := selected ifTrue: [ '#ECE7FF' ] ifFalse: [ '#FFFFFF' ].
    ^ Card new
        padding: '8,6';
        cornerRadius: 12;
        backgroundColor: bg;
        borderThickness: 0;
        onTap: [ dispatch value: #{ #type -> #selectTab. #value -> title } ];
        add: (VerticalStack new
            spacing: 2;
            alignment: #center;
            add: (Image new source: 'monkeyicon.png'; width: 22; height: 22; tintColor: color; yourself);
            add: (Label new text: title; fontSize: 11; fontFamily: 'InterSemiBold'; color: color; alignment: #center; yourself);
            yourself);
        yourself
]

TabbedPageDemoPageApp >> pageBody: model [
    <protocol: 'ui-views'>
    | monkey name |
    monkey := self monkeyFor: model.
    name := (monkey at: #name) asString.
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,20,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'TABBEDPAGE · ITEMTEMPLATE';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '#512BD4';
                    yourself);
                add: (Label new text: name; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'Each tab is a ContentPage that the ItemTemplate creates for one monkey in ItemsSource.';
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    yourself);
                yourself);
            add: (self photoCard: monkey);
            add: (self taxonomyCard: monkey);
            yourself);
        yourself
]

TabbedPageDemoPageApp >> photoCard: monkey [
    <protocol: 'ui-views'>
    ^ Card new
        padding: 20;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (Card new
            width: 176;
            height: 176;
            cornerRadius: 88;
            padding: 0;
            backgroundColor: '#ECE7FF';
            borderThickness: 0;
            horizontalAlignment: #center;
            add: (Image new
                source: ((monkey at: #photo) asString);
                width: 128;
                height: 128;
                horizontalAlignment: #center;
                verticalAlignment: #center;
                yourself);
            yourself);
        yourself
]

TabbedPageDemoPageApp >> taxonomyCard: monkey [
    <protocol: 'ui-views'>
    | stack subfamily tribe |
    subfamily := (monkey at: #subfamily) asString.
    tribe := (monkey at: #tribe) asString.
    stack := VerticalStack new.
    stack add: (Label new
        text: 'TAXONOMY';
        fontSize: 13;
        fontFamily: 'InterSemiBold';
        characterSpacing: 1;
        color: '#5B5670';
        margin: '0,8,0,4';
        yourself).
    stack add: (self fieldRow: 'Family' value: ((monkey at: #family) asString) divided: false).
    (subfamily size > 0) ifTrue: [
        stack add: (self fieldRow: 'Subfamily' value: subfamily divided: true)
    ].
    (tribe size > 0) ifTrue: [
        stack add: (self fieldRow: 'Tribe' value: tribe divided: true)
    ].
    stack add: (self fieldRow: 'Genus' value: ((monkey at: #genus) asString) divided: true).
    ^ Card new
        padding: '18,8';
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: stack;
        yourself
]

TabbedPageDemoPageApp >> fieldRow: name value: value divided: divided [
    <protocol: 'ui-views'>
    | row |
    row := DockPanel new
        padding: '0,12';
        add: (Label new
            dock: #left;
            text: name;
            fontSize: 16;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            verticalAlignment: #center;
            yourself);
        add: (Label new
            text: value;
            fontSize: 17;
            fontFamily: 'InterSemiBold';
            color: '#17151F';
            alignment: #end;
            yourself);
        yourself.
    divided ifFalse: [ ^ row ].
    ^ VerticalStack new
        add: (Card new height: 1; backgroundColor: '#E3E0EC'; borderThickness: 0; yourself);
        add: row;
        yourself
]
