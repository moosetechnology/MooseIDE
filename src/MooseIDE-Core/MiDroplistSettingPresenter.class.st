"
I am a generic setting presenter for the choice of one value in a drop list.

Collaborators:
- the caller (a settings configuration's #settingsPresenters), which gives the label, the help, the items, how to display them, the initial choice and what to do when it changes; I do not read the configuration myself.

Main API:
- #label:, #help:, #items:, #display:, #selectItem:, #whenSelectedDo:.
"
Class {
	#name : 'MiDroplistSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'droplist'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'layout' }
MiDroplistSettingPresenter >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: droplist;
		  yourself
]

{ #category : 'api' }
MiDroplistSettingPresenter >> display: aBlock [

	droplist display: aBlock
]

{ #category : 'initialization' }
MiDroplistSettingPresenter >> initializePresenters [

	droplist := self newDropList
]

{ #category : 'accessing' }
MiDroplistSettingPresenter >> items: aCollection [

	droplist items: aCollection
]

{ #category : 'api - selection' }
MiDroplistSettingPresenter >> selectItem: anObject [

	droplist selectItem: anObject
]

{ #category : 'api' }
MiDroplistSettingPresenter >> whenSelectedDo: aBlock [

	droplist whenSelectedItemChangedDo: aBlock
]
