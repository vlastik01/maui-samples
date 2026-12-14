"TabbedPage SVG icons — apple / android / windows tabs with large previews."
SmalltalkMVUApp subclass: #TabbedPageSVGIconsApp
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageSVGIconsApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #tab -> 'Tab 1'.
        #isDarkTheme -> false
    }
]

TabbedPageSVGIconsApp >> update: msg model: model [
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

TabbedPageSVGIconsApp >> tabSpecFor: model [
    <protocol: 'helpers'>
    | tab |
    tab := (model at: #tab) asString.
    (tab = 'Tab 2') ifTrue: [
        ^ #{
            #title -> 'Tab 2'.
            #icon -> 'android.png'.
            #svg -> 'android.svg'.
            #lead -> 'This tab''s icon is android.svg, converted to android.png at build time.'.
            #sourcePath -> 'Resources/Images/android.svg'.
            #iconSource -> 'IconImageSource="android.png"'
        }
    ].
    (tab = 'Tab 3') ifTrue: [
        ^ #{
            #title -> 'Tab 3'.
            #icon -> 'windows.png'.
            #svg -> 'windows.svg'.
            #lead -> 'This tab''s icon is windows.svg, converted to windows.png at build time.'.
            #sourcePath -> 'Resources/Images/windows.svg'.
            #iconSource -> 'IconImageSource="windows.png"'
        }
    ].
    ^ #{
        #title -> 'Tab 1'.
        #icon -> 'apple.png'.
        #svg -> 'apple.svg'.
        #lead -> 'This tab''s icon is apple.svg, converted to apple.png at build time.'.
        #sourcePath -> 'Resources/Images/apple.svg'.
        #iconSource -> 'IconImageSource="apple.png"'
    }
]

TabbedPageSVGIconsApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self tabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self pageBody: model);
        yourself
]

TabbedPageSVGIconsApp >> tabBar: model dispatch: dispatch [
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
            add: (self tabItem: 'Tab 1' icon: 'apple.png' selected: (tab = 'Tab 1') dispatch: dispatch);
            add: (self tabItem: 'Tab 2' icon: 'android.png' selected: (tab = 'Tab 2') dispatch: dispatch);
            add: (self tabItem: 'Tab 3' icon: 'windows.png' selected: (tab = 'Tab 3') dispatch: dispatch);
            yourself);
        yourself
]

TabbedPageSVGIconsApp >> tabItem: title icon: icon selected: selected dispatch: dispatch [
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
            add: (Image new source: icon; width: 22; height: 22; tintColor: color; yourself);
            add: (Label new text: title; fontSize: 11; fontFamily: 'InterSemiBold'; color: color; alignment: #center; yourself);
            yourself);
        yourself
]

TabbedPageSVGIconsApp >> pageBody: model [
    <protocol: 'ui-views'>
    | spec |
    spec := self tabSpecFor: model.
    ^ ScrollView new
        pageKey: #main;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,20,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new
                    text: 'TABBEDPAGE · SVG ICON';
                    fontSize: 12;
                    fontFamily: 'InterSemiBold';
                    characterSpacing: 1.2;
                    color: '#512BD4';
                    yourself);
                add: (Label new text: ((spec at: #title) asString); fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: ((spec at: #lead) asString);
                    fontSize: 16;
                    fontFamily: 'InterRegular';
                    color: '#5B5670';
                    yourself);
                yourself);
            add: (self iconCard: spec);
            add: (self hintCard);
            yourself);
        yourself
]

TabbedPageSVGIconsApp >> iconCard: spec [
    <protocol: 'ui-views'>
    ^ Card new
        padding: 20;
        cornerRadius: 24;
        backgroundColor: '#FFFFFF';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (VerticalStack new
            spacing: 20;
            add: (Card new
                width: 136;
                height: 136;
                cornerRadius: 32;
                padding: 0;
                backgroundColor: '#ECE7FF';
                borderThickness: 0;
                horizontalAlignment: #center;
                add: (Image new
                    source: ((spec at: #icon) asString);
                    width: 72;
                    height: 72;
                    horizontalAlignment: #center;
                    verticalAlignment: #center;
                    yourself);
                yourself);
            add: (VerticalStack new
                spacing: 12;
                add: (VerticalStack new
                    spacing: 2;
                    add: (Label new text: 'Source file'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                    add: (Label new text: ((spec at: #sourcePath) asString); fontSize: 14; fontFamily: 'Menlo'; color: '#17151F'; yourself);
                    yourself);
                add: (VerticalStack new
                    spacing: 2;
                    add: (Label new text: 'Tab icon'; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                    add: (Label new text: ((spec at: #iconSource) asString); fontSize: 14; fontFamily: 'Menlo'; color: '#17151F'; yourself);
                    yourself);
                yourself);
            yourself);
        yourself
]

TabbedPageSVGIconsApp >> hintCard [
    <protocol: 'ui-views'>
    ^ Card new
        padding: '14,10';
        cornerRadius: 12;
        backgroundColor: '#EFEDF6';
        borderColor: '#E3E0EC';
        borderThickness: 1;
        add: (Label new
            text: 'The tab bar tints each icon with SelectedTabColor or UnselectedTabColor, so single-color SVGs work best.';
            fontSize: 14;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            yourself);
        yourself
]
