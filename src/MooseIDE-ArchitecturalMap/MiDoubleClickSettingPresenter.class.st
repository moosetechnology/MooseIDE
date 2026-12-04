"
I let the user choose the action run when an entity of the architectural map is double-clicked.

Collaborators:
- the configuration, which answers the available actions (#availableDoubleClickActions), commands shown with their #name and #description, and stores the choice (#doubleClickAction, #doubleClickAction:).

Invariants:
- the current action is recognized by its class: the configuration may hold another instance than the one offered.

Main API: that of MiAbstractRadioButtonSettingPresenter; label and help on the class side.
"
Class {
	#name : 'MiDoubleClickSettingPresenter',
	#superclass : 'MiAbstractRadioButtonSettingPresenter',
	#category : 'MooseIDE-ArchitecturalMap-Model',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Model'
}

{ #category : 'accessing' }
MiDoubleClickSettingPresenter class >> help [

	^ 'What happens when double-clicking on an entity? '
]

{ #category : 'accessing' }
MiDoubleClickSettingPresenter class >> label [

	^ 'Double click action'
]

{ #category : 'event handling' }
MiDoubleClickSettingPresenter >> activate: aCommand [

	configuration doubleClickAction: aCommand
]

{ #category : 'building' }
MiDoubleClickSettingPresenter >> helpForItem: aCommand [

	^ aCommand description
]

{ #category : 'testing' }
MiDoubleClickSettingPresenter >> isCurrentValue: aCommand [

	^ aCommand class = configuration doubleClickAction class
]

{ #category : 'accessing' }
MiDoubleClickSettingPresenter >> items [

	^ configuration availableDoubleClickActions
]

{ #category : 'building' }
MiDoubleClickSettingPresenter >> labelForItem: aCommand [

	^ aCommand name
]
