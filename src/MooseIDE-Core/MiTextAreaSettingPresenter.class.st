"
I am a generic setting presenter for a multi-line text setting. My text area is 200 wide and about 3 lines high, unless the caller sets its size.

Collaborators:
- the caller (a settings configuration's #settingsPresenters), which gives the label, the help, the initial text and what to do when it changes; I do not read the configuration myself.

Main API:
- #label:, #help:, #text:, #whenTextChangedDo:;
- #inputFieldWidth:, #inputFieldHeight:.
"
Class {
	#name : 'MiTextAreaSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'inputField',
		'inputFieldWidth',
		'inputFieldHeight'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> defaultInputFieldHeight [
	"about 3 lines"

	^60
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> defaultInputFieldWidth [

	^200
]

{ #category : 'layout' }
MiTextAreaSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		add: inputField withConstraints: [ :constraints |
			constraints
				expand: true ;
				fill: true ;
				width: self inputFieldWidth ;
				height: self inputFieldHeight
		] ;
		yourself
]

{ #category : 'initialization' }
MiTextAreaSettingPresenter >> initializePresenters [

	inputField := self newText
		help: self help;
		yourself.
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> inputFieldHeight [

	^inputFieldHeight ifNil: [ self defaultInputFieldHeight ]
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> inputFieldHeight: aNumber [

	inputFieldHeight := aNumber
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> inputFieldWidth [

	^inputFieldWidth ifNil: [ self defaultInputFieldWidth ]
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> inputFieldWidth: aNumber [

	inputFieldWidth := aNumber
]

{ #category : 'accessing' }
MiTextAreaSettingPresenter >> text: aString [

	inputField text: aString 
]

{ #category : 'enumerating' }
MiTextAreaSettingPresenter >> whenTextChangedDo: aBlock [

	inputField whenTextChangedDo: aBlock
]
