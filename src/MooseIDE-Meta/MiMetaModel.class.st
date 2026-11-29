"
I am the model of MiMetaBrowser.

Purpose: keep the class of the metamodel (an FM3 class) selected in the meta browser.

Collaborators:
- browser: MiMetaBrowser, which sets the selected class (#selected:).

Invariants:
- #entities answers the received entities; the browser shows the metamodel of one of them;
- #miSelectedItem is not implemented yet (it is still the subclassResponsibility of MiAbstractModel); the browser propagates #selected.

Main API: #selected, #selected:, #entities, #entities:.
"
Class {
	#name : 'MiMetaModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'selected'
	],
	#category : 'MooseIDE-Meta-MetaBrowser',
	#package : 'MooseIDE-Meta',
	#tag : 'MetaBrowser'
}

{ #category : 'accessing' }
MiMetaModel >> selected [

	^ selected
]

{ #category : 'accessing' }
MiMetaModel >> selected: anObject [

	selected := anObject
]
