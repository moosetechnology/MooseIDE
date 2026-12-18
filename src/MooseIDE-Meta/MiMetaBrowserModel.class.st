"
I am the model of MiMetaBrowser.

Purpose: keep the class of the metamodel (an FM3 class) selected in the meta browser.

Collaborators:
- browser: MiMetaBrowser, which sets the selected class (#selectedEntities:, a collection holding it).

Invariants:
- #entities answers the received entities; the browser shows the metamodel of one of them;
- #selectedEntities (inherited) is always a collection: empty until the browser selects a class, then holding it;
- #miSelectedEntities answers #selectedEntities.

Main API: #selectedEntities, #selectedEntities:, #miSelectedEntities, #entities, #entities:.
"
Class {
	#name : 'MiMetaBrowserModel',
	#superclass : 'MiAbstractModel',
	#category : 'MooseIDE-Meta-MetaBrowser',
	#package : 'MooseIDE-Meta',
	#tag : 'MetaBrowser'
}

{ #category : 'accessing' }
MiMetaBrowserModel >> miSelectedEntities [
	"The selected class of the metamodel, as a collection (empty when none is selected)"

	^ selectedEntities
]
