"
I am the abstract superclass of the setting presenters that offer the choice of one value among a few, as radio buttons.

Collaborators:
- the configuration (a MiAbstractSettingsConfiguration subclass), which my subclasses read to find the current value and update when a button is activated.

Invariants:
- one radio button per item of #items, laid out top to bottom by default;
- one item must answer true to #isCurrentValue:: its button is selected at opening (#connectButtons fails otherwise).

Main API, defined by subclasses:
- #items: the values to choose from;
- #isCurrentValue: anItem: whether anItem is the value held by the configuration;
- #activate: anItem: store anItem in the configuration;
- optional: #labelForItem: and #helpForItem: (printString by default), #addButton: or #addButtons: to lay out the buttons differently.
"
Class {
	#name : 'MiAbstractRadioButtonSettingPresenter',
	#superclass : 'MiAbstractSettingPresenter',
	#instVars : [
		'selectedButton',
		'buttons'
	],
	#category : 'MooseIDE-Core-Settings',
	#package : 'MooseIDE-Core',
	#tag : 'Settings'
}

{ #category : 'event handling' }
MiAbstractRadioButtonSettingPresenter >> activate: anItem [

	self subclassResponsibility
]

{ #category : 'adding' }
MiAbstractRadioButtonSettingPresenter >> addButton: aButton [

	self layout add: aButton
]

{ #category : 'adding' }
MiAbstractRadioButtonSettingPresenter >> addButtons: aCollection [

	aCollection do: [ :button | self addButton: button ]
]

{ #category : 'building' }
MiAbstractRadioButtonSettingPresenter >> connectButtons [

	selectedButton
		associatedRadioButtons: buttons;
		state: true
]

{ #category : 'layout' }
MiAbstractRadioButtonSettingPresenter >> defaultLayout [

	^ self newBoxLayoutTopToBottom 
]

{ #category : 'building' }
MiAbstractRadioButtonSettingPresenter >> helpForItem: anItem [

	^ anItem printString
]

{ #category : 'initialization' }
MiAbstractRadioButtonSettingPresenter >> initializePresenters [

	buttons := self items collect: [ :item | self newRadioButtonFor: item ].
	self addButtons: buttons.
	self connectButtons
]

{ #category : 'testing' }
MiAbstractRadioButtonSettingPresenter >> isCurrentValue: anItem [

	self subclassResponsibility
]

{ #category : 'accessing' }
MiAbstractRadioButtonSettingPresenter >> items [

	^ self subclassResponsibility 
]

{ #category : 'building' }
MiAbstractRadioButtonSettingPresenter >> labelForItem: anItem [

	^ anItem printString
]

{ #category : 'instance creation' }
MiAbstractRadioButtonSettingPresenter >> newRadioButtonFor: anItem [

	| button |
	button := self newRadioButton.
	button
		label: (self labelForItem: anItem);
		help: (self helpForItem: anItem);
		whenActivatedDo: [ self activate: anItem ].

	(self isCurrentValue: anItem) ifTrue: [ selectedButton := button ].

	^ button
]

{ #category : 'initialization' }
MiAbstractRadioButtonSettingPresenter >> rowSize: aBoxLayout isFull: maxSize [

	^aBoxLayout children size >= maxSize 
]
