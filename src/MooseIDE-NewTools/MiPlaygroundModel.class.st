"
I am the model of MiPlaygroundBrowser.

Purpose: keep the entities the playground received (set by MiAbstractBrowser>>#followEntities: through the inherited #entities:) (also bound in the playground as #receivedEntity), and answer the result of evaluating its code (#miSelectedEntities); the playground propagates nothing for now (#entitiesForActions answers an empty collection).

Collaborators: MiPlaygroundBrowser (my browser), which evaluates the code of its first page for me.

Invariants: #entities always answers a collection, empty until something is received.

Main API: #entities, #entities:, #miSelectedEntities, #entitiesForActions.
"
Class {
	#name : 'MiPlaygroundModel',
	#superclass : 'MiAbstractModel',
	#category : 'MooseIDE-NewTools-Playground',
	#package : 'MooseIDE-NewTools',
	#tag : 'Playground'
}

{ #category : 'accessing' }
MiPlaygroundModel >> entitiesForActions [
	"The playground propagates nothing for now"

	^ #(  )
]

{ #category : 'accessing' }
MiPlaygroundModel >> miSelectedEntities [
	"In a playground, the selection is the result of evaluating the code of the first page, when it is made of Moose entities"

	^ browser propagatableEntitiesIn: browser evaluateFirstPage
]
