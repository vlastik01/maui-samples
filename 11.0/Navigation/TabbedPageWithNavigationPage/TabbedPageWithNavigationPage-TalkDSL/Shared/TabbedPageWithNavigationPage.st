"TabbedPage: Today + Settings ContentPages; Schedule NavigationPage with PushAsync Upcoming."
SmalltalkMVUApp subclass: #TabbedPageWithNavigationPageApp
    instanceVariableNames: ''
    classVariableNames: ''.

TabbedPageWithNavigationPageApp >> init [
    <protocol: 'mvu-lifecycle'>
    ^ #{
        #tab -> 'Today'.
        #scheduleRoute -> #thisWeek.
        #navTransition -> #none.
        #notificationsOn -> true.
        #weekNumbersOn -> false.
        #isDarkTheme -> false
    }
]

TabbedPageWithNavigationPageApp >> update: msg model: model [
    <protocol: 'mvu-lifecycle'>
    | rawType msgType |
    rawType := msg at: #type.
    msgType := (rawType == nil) ifTrue: [ msg ] ifFalse: [ rawType ].
    ^ msgType match: #{
        #selectTab -> [
            model at: #tab putImmutable: (msg at: #value) asString
        ].
        #pushUpcoming -> [
            NavStackChrome withNav: #push model: (model at: #scheduleRoute putImmutable: #upcoming)
        ].
        #popSchedule -> [
            NavStackChrome withNav: #pop model: (model at: #scheduleRoute putImmutable: #thisWeek)
        ].
        #setNotifications -> [
            model at: #notificationsOn putImmutable: ((msg at: #value) == true)
        ].
        #setWeekNumbers -> [
            model at: #weekNumbersOn putImmutable: ((msg at: #value) == true)
        ].
        #_ -> [ model ]
    }
]

TabbedPageWithNavigationPageApp >> view: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        userAppTheme: #light;
        add: ((self tabBar: model dispatch: dispatch) dock: #bottom; yourself);
        add: (self chromeBody: model dispatch: dispatch);
        yourself
]

TabbedPageWithNavigationPageApp >> chromeBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | tab body |
    tab := (model at: #tab) asString.
    (tab = 'Schedule') ifTrue: [
        body := self scheduleBody: model dispatch: dispatch.
        ^ VerticalStack new
            spacing: 0;
            backgroundColor: '#F6F5FA';
            add: (self scheduleNavBar: model dispatch: dispatch);
            add: (NavStackChrome applyToScroll: body model: model);
            yourself
    ].
    (tab = 'Settings') ifTrue: [ ^ self settingsBody: model dispatch: dispatch ].
    ^ self todayBody: model
]

TabbedPageWithNavigationPageApp >> tabBar: model dispatch: dispatch [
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
            add: (self tabItem: 'Today' icon: 'today.png' selected: (tab = 'Today') dispatch: dispatch);
            add: (self tabItem: 'Schedule' icon: 'schedule.png' selected: (tab = 'Schedule') dispatch: dispatch);
            add: (self tabItem: 'Settings' icon: 'settings.png' selected: (tab = 'Settings') dispatch: dispatch);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> tabItem: title icon: icon selected: selected dispatch: dispatch [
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

TabbedPageWithNavigationPageApp >> scheduleNavBar: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route title showBack |
    route := (model at: #scheduleRoute) asString.
    showBack := route = 'upcoming'.
    title := showBack ifTrue: [ 'Upcoming' ] ifFalse: [ 'This Week' ].
    showBack ifTrue: [
        ^ DockPanel new
            backgroundColor: '#F6F5FA';
            padding: '8,8,8,4';
            add: (Label new
                text: '‹';
                fontSize: 32;
                color: '#17151F';
                width: 44;
                alignment: #center;
                dock: #left;
                onTap: [ dispatch value: #popSchedule ];
                yourself);
            add: (Card new width: 44; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
            add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
            yourself
    ].
    ^ DockPanel new
        backgroundColor: '#F6F5FA';
        padding: '8,8,8,4';
        add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #left; yourself);
        add: (Card new width: 16; height: 44; padding: 0; borderThickness: 0; backgroundColor: '#F6F5FA'; dock: #right; yourself);
        add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; alignment: #center; yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> todayBody: model [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #today;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,20,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'TABBEDPAGE · CONTENTPAGE'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Today'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'This tab is a plain ContentPage, so it has no navigation bar. The Schedule tab wraps its page in a NavigationPage.';
                    fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new text: 'TODAY''S APPOINTMENTS'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (self appointmentRow: '09:00' whenDetail: '15 min' title: 'Team stand-up' detail: 'Video call' accent: '#7C5CFF');
                    add: (self appointmentRow: '12:30' whenDetail: '1 h' title: 'Lunch with Sam' detail: 'Cafe Lumen' accent: '#F59E0B');
                    add: (self appointmentRow: '15:00' whenDetail: '45 min' title: 'Dentist' detail: 'Dr. Patel, Main Street' accent: '#0D9488');
                    add: (self appointmentRow: '18:30' whenDetail: '1 h' title: 'Yoga class' detail: 'Studio 4' accent: '#EC4899');
                    yourself);
                yourself);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> scheduleBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    | route |
    route := (model at: #scheduleRoute) asString.
    (route = 'upcoming') ifTrue: [ ^ self upcomingBody: model dispatch: dispatch ].
    ^ ScrollView new
        pageKey: #schedule;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'TABBEDPAGE · NAVIGATIONPAGE'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'This week'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'This tab is a NavigationPage. Tap Upcoming Appointments to push a page onto this tab''s navigation stack.';
                    fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new text: 'THIS WEEK''S APPOINTMENTS'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (self appointmentRow: 'Tue' whenDetail: '10:00' title: 'Design review' detail: 'Room 2.14' accent: '#3B82F6');
                    add: (self appointmentRow: 'Wed' whenDetail: '14:00' title: '1:1 with Alex' detail: 'Coffee corner' accent: '#7C5CFF');
                    add: (self appointmentRow: 'Thu' whenDetail: '09:30' title: 'Car service' detail: 'City Garage' accent: '#0D9488');
                    add: (self appointmentRow: 'Fri' whenDetail: '19:00' title: 'Movie night' detail: 'Riverside Cinema' accent: '#EC4899');
                    yourself);
                yourself);
            add: (Button new
                text: 'Upcoming Appointments';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '#512BD4';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '#FFFFFF';
                alignment: #stretch;
                onTap: [ dispatch value: #pushUpcoming ];
                yourself);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> upcomingBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #upcoming;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,8,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'NAVIGATIONPAGE · PUSHASYNC'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Upcoming'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'PushAsync opened this page inside the Schedule tab, so the tab bar stays visible. Tap Back to pop it.';
                    fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: 20;
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    spacing: 4;
                    add: (Label new text: 'UPCOMING APPOINTMENTS'; fontSize: 13; fontFamily: 'InterSemiBold'; characterSpacing: 1; color: '#5B5670'; yourself);
                    add: (self appointmentRow: 'Dec 8' whenDetail: '11:00' title: 'Quarterly planning' detail: 'Main office' accent: '#3B82F6');
                    add: (self appointmentRow: 'Dec 12' whenDetail: '18:00' title: 'Holiday party' detail: 'Rooftop bar' accent: '#F59E0B');
                    add: (self appointmentRow: 'Dec 19' whenDetail: '09:00' title: 'Eye exam' detail: 'VisionCare' accent: '#0D9488');
                    add: (self appointmentRow: 'Jan 6' whenDetail: '10:00' title: 'Team offsite' detail: 'Lakeside Lodge' accent: '#7C5CFF');
                    yourself);
                yourself);
            add: (Button new
                text: 'Back';
                padding: '20,12';
                cornerRadius: 14;
                backgroundColor: '#ECE7FF';
                fontSize: 16;
                fontFamily: 'InterSemiBold';
                foregroundColor: '#2A1077';
                alignment: #stretch;
                onTap: [ dispatch value: #popSchedule ];
                yourself);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> settingsBody: model dispatch: dispatch [
    <protocol: 'ui-views'>
    ^ ScrollView new
        pageKey: #settings;
        backgroundColor: '#F6F5FA';
        add: (VerticalStack new
            spacing: 16;
            padding: '20,20,20,24';
            add: (VerticalStack new
                spacing: 6;
                add: (Label new text: 'TABBEDPAGE · CONTENTPAGE'; fontSize: 12; fontFamily: 'InterSemiBold'; characterSpacing: 1.2; color: '#512BD4'; yourself);
                add: (Label new text: 'Settings'; fontSize: 28; fontFamily: 'InterBold'; color: '#17151F'; yourself);
                add: (Label new
                    text: 'Like Today, this tab is a ContentPage without a NavigationPage. Its IconImageSource is settings.png.';
                    fontSize: 16; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself);
            add: (Card new
                padding: '20,10';
                cornerRadius: 24;
                backgroundColor: '#FFFFFF';
                borderColor: '#E3E0EC';
                borderThickness: 1;
                add: (VerticalStack new
                    add: (self settingSwitchRow: 'Notifications' caption: 'Alerts before appointments' icon: '' isOn: ((model at: #notificationsOn) == true) onChange: [ :val | dispatch value: #{ #type -> #setNotifications. #value -> val } ]);
                    add: (self settingValueRow: 'Default reminder' value: '15 min' icon: '');
                    add: (self settingValueRow: 'Week starts on' value: 'Monday' icon: '');
                    add: (self settingSwitchRow: 'Show week numbers' caption: nil icon: '' isOn: ((model at: #weekNumbersOn) == true) onChange: [ :val | dispatch value: #{ #type -> #setWeekNumbers. #value -> val } ]);
                    yourself);
                yourself);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> appointmentRow: when whenDetail: whenDetail title: title detail: detail accent: accent [
    <protocol: 'ui-views'>
    ^ DockPanel new
        spacing: 12;
        padding: '0,8';
        add: (VerticalStack new
            dock: #left;
            width: 60;
            verticalAlignment: #center;
            add: (Label new text: when; fontSize: 15; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: (Label new text: whenDetail; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            yourself);
        add: (Card new
            dock: #left;
            width: 4;
            height: 36;
            cornerRadius: 2;
            padding: 0;
            backgroundColor: accent;
            borderThickness: 0;
            verticalAlignment: #center;
            yourself);
        add: (VerticalStack new
            spacing: 2;
            verticalAlignment: #center;
            add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
            add: (Label new text: detail; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> settingIconTile: icon [
    <protocol: 'ui-views'>
    ^ Card new
        dock: #left;
        width: 40;
        height: 40;
        cornerRadius: 12;
        padding: 0;
        backgroundColor: '#ECE7FF';
        borderThickness: 0;
        add: (Label new
            text: icon;
            alignment: #center;
            verticalAlignment: #center;
            fontSize: 20;
            fontFamily: 'MaterialIcons';
            color: '#2A1077';
            yourself);
        yourself
]

TabbedPageWithNavigationPageApp >> settingSwitchRow: title caption: caption icon: icon isOn: isOn onChange: onChange [
    <protocol: 'ui-views'>
    | mid |
    mid := (caption == nil)
        ifTrue: [
            Label new
                text: title;
                verticalAlignment: #center;
                fontSize: 17;
                fontFamily: 'InterSemiBold';
                color: '#17151F';
                yourself
        ]
        ifFalse: [
            VerticalStack new
                verticalAlignment: #center;
                add: (Label new text: title; fontSize: 17; fontFamily: 'InterSemiBold'; color: '#17151F'; yourself);
                add: (Label new text: caption; fontSize: 13; fontFamily: 'InterRegular'; color: '#5B5670'; yourself);
                yourself
        ].
    ^ DockPanel new
        spacing: 14;
        padding: '0,10';
        add: (self settingIconTile: icon);
        add: (Switch new
            dock: #right;
            isOn: isOn;
            verticalAlignment: #center;
            foregroundColor: '#512BD4';
            onChange: onChange;
            yourself);
        add: mid;
        yourself
]

TabbedPageWithNavigationPageApp >> settingValueRow: title value: value icon: icon [
    <protocol: 'ui-views'>
    ^ DockPanel new
        spacing: 14;
        padding: '0,10';
        add: (self settingIconTile: icon);
        add: (Label new
            dock: #right;
            text: value;
            verticalAlignment: #center;
            fontSize: 16;
            fontFamily: 'InterRegular';
            color: '#5B5670';
            yourself);
        add: (Label new
            text: title;
            verticalAlignment: #center;
            fontSize: 17;
            fontFamily: 'InterSemiBold';
            color: '#17151F';
            yourself);
        yourself
]
