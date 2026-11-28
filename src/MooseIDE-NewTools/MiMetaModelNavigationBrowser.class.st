"
I am the ""Navigation"" tab of the inspector when it shows a MooseModel (see MooseModel>>#miInspectionNavigation:).

Purpose: give an overview of the content of a Moose model, by kind of entity. For each class of the model's metamodel (association classes excluded) that has entities, I show two entries:
- ""Model <Kind>"": the entities of that kind, stubs excluded;
- ""<Kind>"": all the entities of that kind, stubs included.
Each entry shows its name (pluralised when it holds more than one entity) and its size. Activating an entry passes its group of entities on, so it can be inspected or propagated.

Collaborators:
- MiNavigationInspectionTab, my superclass, builds the navigation tree table, the context menu (inspect, propagate) and the optional properties pane;
- MooseModel>>#miMetaNavigationItems answers my entries, as associations from a name to a MooseSpecializedGroup.

Invariants:
- my items are flat: an entry has no children (#childrenFor: answers an empty collection);
- the inspected object is a MooseModel.
Note that, despite my name, I am an inspector tab, not a MooseIDE browser: I do not inherit from MiAbstractBrowser, do not follow buses and have no model.

Main API:
- creation: `MiMetaModelNavigationBrowser on: aMooseModel` (done by the inspector);
- #selectedObject answers the group of the selected entry;
- #whenActivatedDo: (from SpTActivable) is notified when an entry is activated.
"
Class {
	#name : 'MiMetaModelNavigationBrowser',
	#superclass : 'MiNavigationInspectionTab',
	#category : 'MooseIDE-NewTools-Inspector tabs',
	#package : 'MooseIDE-NewTools',
	#tag : 'Inspector tabs'
}

{ #category : 'private - display' }
MiMetaModelNavigationBrowser >> childrenFor: anEntity [

	^ {  }
]

{ #category : 'initialization' }
MiMetaModelNavigationBrowser >> initializeNavigationTreeTable [

	| sizeColumn |
	super initializeNavigationTreeTable.

	sizeColumn := SpStringTableColumn new
		              title: 'Size';
		              width: 50;
		              evaluated: [ :each |
			              each value isCollection
				              ifTrue: [ each value size printString ]
				              ifFalse: [ '' ] ].
	navigation columns: (navigation columns copyWithFirst: sizeColumn).

	navigation expandRoots
]

{ #category : 'private - display' }
MiMetaModelNavigationBrowser >> printEntry: anAssociation [

	^ anAssociation value size > 1
		  ifTrue: [ anAssociation key asEnglishPlural ]
		  ifFalse: [ anAssociation key ]
]
