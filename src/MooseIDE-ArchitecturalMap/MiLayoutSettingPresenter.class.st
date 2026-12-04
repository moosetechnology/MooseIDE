"
I let the user choose the layout of the entities in the architectural map. The buttons are laid out on several rows (MiMultipleRowsLayout).

Collaborators:
- the configuration, which answers the available layouts (#availableLayouts), shown with their #layoutName and #layoutDescription, and stores the choice (#layout, #layout:).

Invariants:
- the current layout is recognized by equality.

Main API: that of MiAbstractRadioButtonSettingPresenter; label and help on the class side.
"
Class {
	#name : 'MiLayoutSettingPresenter',
	#superclass : 'MiAbstractRadioButtonSettingPresenter',
	#category : 'MooseIDE-ArchitecturalMap-Model',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Model'
}

{ #category : 'accessing' }
MiLayoutSettingPresenter class >> help [

	^ 'The layout used to display entities'
]

{ #category : 'accessing' }
MiLayoutSettingPresenter class >> label [

	^ 'Entities layout'
]

{ #category : 'event handling' }
MiLayoutSettingPresenter >> activate: aLayout [

	configuration layout: aLayout
]

{ #category : 'adding' }
MiLayoutSettingPresenter >> addButtons: aCollection [

	self layout addPresenters: aCollection withConstraints: [ :c | c width: 100 ;  height: self class toolbarHeight ]
]

{ #category : 'layout' }
MiLayoutSettingPresenter >> defaultLayout [

	^ MiMultipleRowsLayout new
]

{ #category : 'building' }
MiLayoutSettingPresenter >> helpForItem: aLayout [

	^ aLayout layoutDescription
]

{ #category : 'testing' }
MiLayoutSettingPresenter >> isCurrentValue: aLayout [

	^ aLayout = configuration layout
]

{ #category : 'accessing' }
MiLayoutSettingPresenter >> items [

	^ configuration availableLayouts
]

{ #category : 'building' }
MiLayoutSettingPresenter >> labelForItem: aLayout [

	^ aLayout layoutName
]
