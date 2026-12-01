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
