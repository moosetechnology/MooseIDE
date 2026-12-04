"
I am a generic setting presenter for a one-line text setting.

Collaborators:
- the caller (a settings configuration's #settingsPresenters), which gives the label, the help, the initial text and what to do when it changes; I do not read the configuration myself.

Main API:
- #label:, #help:, #text:, #whenTextChangedDo:.
"
Class {
	#name : 'MiTextFieldSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'inputField'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'layout' }
MiTextFieldSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		add: inputField width: 200 ;
		yourself
]

{ #category : 'initialization' }
MiTextFieldSettingPresenter >> initializePresenters [

	inputField := self newTextInput
		help: self help;
		yourself.
]

{ #category : 'accessing' }
MiTextFieldSettingPresenter >> text: aString [

	inputField text: aString 
]

{ #category : 'enumerating' }
MiTextFieldSettingPresenter >> whenTextChangedDo: aBlock [

	inputField whenTextChangedDo: aBlock
]
