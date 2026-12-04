"
I let the user choose how the source code is cleaned (whitespace, comments) before duplication is detected. Cleaners are specific to a programming language.

Collaborators:
- the configuration, which answers the available cleaners (#availableSourceCleaners), shown with their #displayString and #description, and stores the choice (#sourcesCleaner, #sourcesCleaner:).

Invariants:
- the current cleaner is recognized by its class: the configuration may hold another instance than the one offered.

Main API: that of MiAbstractRadioButtonSettingPresenter; label and help on the class side.
"
Class {
	#name : 'MiCodeCleanerSettingPresenter',
	#superclass : 'MiAbstractRadioButtonSettingPresenter',
	#category : 'MooseIDE-Duplication-Browser',
	#package : 'MooseIDE-Duplication',
	#tag : 'Browser'
}

{ #category : 'accessing' }
MiCodeCleanerSettingPresenter class >> help [

	^ 'Cleaner used to clean the code before detecting duplication.
The cleaner removes extra whitespaces and/or comments.
Cleaners are programming language specific.'
]

{ #category : 'accessing' }
MiCodeCleanerSettingPresenter class >> label [

	^ 'Code cleaning startegy'
]

{ #category : 'event handling' }
MiCodeCleanerSettingPresenter >> activate: aCodeCleaner [

	configuration sourcesCleaner: aCodeCleaner
]

{ #category : 'layout' }
MiCodeCleanerSettingPresenter >> defaultLayout [

	^ self newBoxLayoutTopToBottom
]

{ #category : 'building' }
MiCodeCleanerSettingPresenter >> helpForItem: aCodeCleaner [

	^ aCodeCleaner description
]

{ #category : 'testing' }
MiCodeCleanerSettingPresenter >> isCurrentValue: aCodeCleanerClass [

	^ aCodeCleanerClass class = configuration sourcesCleaner class
]

{ #category : 'accessing' }
MiCodeCleanerSettingPresenter >> items [

	^ configuration availableSourceCleaners
]

{ #category : 'building' }
MiCodeCleanerSettingPresenter >> labelForItem: aCodeCleanerClass [

	^ aCodeCleanerClass displayString
]
