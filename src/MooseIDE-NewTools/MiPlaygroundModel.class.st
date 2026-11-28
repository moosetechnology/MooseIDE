"
I am the model of MiPlaygroundBrowser.

Purpose: keep the entities the playground received through #followEntity: (also bound in the playground as #receivedEntity), and answer the selected item, which in a playground is the result of evaluating its code.

Collaborators: MiPlaygroundBrowser (my browser), which evaluates the code of its first page for me.

Invariants: #entities always answers a collection, empty until something is received.

Main API: #entities, #entities:, #miSelectedItem.
"
Class {
	#name : 'MiPlaygroundModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'entities'
	],
	#category : 'MooseIDE-NewTools-Playground',
	#package : 'MooseIDE-NewTools',
	#tag : 'Playground'
}

{ #category : 'accessing' }
MiPlaygroundModel >> entities [
	"The entities received by the browser and made available in the playground"

	^ entities ifNil: [ #(  ) ]
]

{ #category : 'accessing' }
MiPlaygroundModel >> entities: aCollection [

	entities := aCollection
]

{ #category : 'accessing' }
MiPlaygroundModel >> miSelectedItem [
	"In a playground, the selection is the result of evaluating the code of the first page"

	^ browser evaluateFirstPage
]
