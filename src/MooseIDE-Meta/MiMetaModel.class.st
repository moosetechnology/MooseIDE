"
I am the model of MiMetaBrowser.

Purpose: keep the class of the metamodel (an FM3 class) selected in the meta browser.

Collaborators:
- browser: MiMetaBrowser, which sets the selected class (#selected:).

Invariants:
- the entities slot is not set by the browser, so #entities usually answers nil;
- #miSelectedItem is not implemented yet (it is still the subclassResponsibility of MiAbstractModel); the browser propagates #selected.

Main API: #selected, #selected:, #entities, #entities:.
"
Class {
	#name : 'MiMetaModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'selected',
		'entities'
	],
	#category : 'MooseIDE-Meta-MetaBrowser',
	#package : 'MooseIDE-Meta',
	#tag : 'MetaBrowser'
}

{ #category : 'accessing' }
MiMetaModel >> entities [

	^ entities
]

{ #category : 'accessing' }
MiMetaModel >> entities: anObject [

	entities := anObject
]

{ #category : 'accessing' }
MiMetaModel >> selected [

	^ selected
]

{ #category : 'accessing' }
MiMetaModel >> selected: anObject [

	selected := anObject
]
