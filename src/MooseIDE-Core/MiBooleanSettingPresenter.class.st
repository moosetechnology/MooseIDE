"
I am a generic setting presenter for a boolean setting, shown as a check box.

Collaborators:
- the caller (a settings configuration's #settingsPresenters), which gives the label, the help, the initial state and what to do when it changes; I do not read the configuration myself.

Invariants:
- my help is also the help of the check box.

Main API:
- #label:, #help:, #state:, #whenStateChangedDo:.
"
Class {
	#name : 'MiBooleanSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'checkbox'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'layout' }
MiBooleanSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: checkbox;
		  yourself
]

{ #category : 'accessing' }
MiBooleanSettingPresenter >> help: aString [

	super help: aString.
	checkbox help: aString
]

{ #category : 'initialization' }
MiBooleanSettingPresenter >> initializePresenters [

	checkbox := self newCheckBox
		            label: self label;
		            help: self help;
		            yourself
]

{ #category : 'initialization' }
MiBooleanSettingPresenter >> state: aBoolean [

	checkbox state: aBoolean
]

{ #category : 'enumerating' }
MiBooleanSettingPresenter >> whenStateChangedDo: aValuable [

	checkbox whenChangedDo: [ :boolean | aValuable value: boolean ]
]
