"Deterministic chrome animation specs. Host plays #kind."
SmalltalkObject subclass: #Anim
    instanceVariableNames: ''
    classVariableNames: ''.

Anim class >> slideInFromRight [
    <protocol: 'animation'>
    "NavigationPage push — same 320ms CubicEaseOut as Live Flyout chrome."
    ^ #{ #kind -> #slideInFromRight. #ms -> 320. #easing -> #CubicOut }
]

Anim class >> slideInFromLeft [
    <protocol: 'animation'>
    "NavigationPage pop — revealed page enters from the leading edge."
    ^ #{ #kind -> #slideInFromLeft. #ms -> 320. #easing -> #CubicOut }
]