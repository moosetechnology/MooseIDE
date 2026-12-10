"
I check at run time that every tool can receive a collection of entities (the rule MiToolReceivesCollectionRule only approximates it statically).

Purpose: feed each tool directly (#followEntity:) with a collection of at least two entities it accepts (#canFollowEntities:), and check that it followed them without error and that its model's #entities holds them. The Models browser receives nothing: its model must hold the Moose models of the root.
Collaborators: MiArchitecturalRuntimeTest (tool list, fixture, feeding, failure message); each tool browser and its model.
Invariants: every tool is either checked or listed in #exemptions with its reason; a tool accepting none of the fixture entities fails.
Main API: #testRule (inherited), #exemptions, #checkTool:.
"
Class {
	#name : 'MiToolReceivesCollectionTest',
	#superclass : 'MiArchitecturalRuntimeTest',
	#category : 'MooseIDE-RenrakuArchitectureRules-Tests',
	#package : 'MooseIDE-RenrakuArchitectureRules-Tests'
}

{ #category : 'accessing' }
MiToolReceivesCollectionTest >> checkDescription [

	^ 'tools do not receive a collection of entities from the buses'
]

{ #category : 'accessing' }
MiToolReceivesCollectionTest >> checkTool: aBrowser [
	"The browser followed the collection without error (see #openOn:) and its model holds all the entities it received. Adapted to the tools receiving a Moose model (the Files browser): its model holds that model itself. The Models browser receives nothing, its model holds the Moose models of the root"

	| received held |
	received := (self receptionlessTools includes: aBrowser class name)
		            ifTrue: [ MooseModel root entities ]
		            ifFalse: [ self receivedEntitiesFor: aBrowser ].
	held := aBrowser specModel entities.
	(received isKindOf: MooseModel) ifTrue: [
			^ held == received
				  ifTrue: [ nil ]
				  ifFalse: [ 'model does not hold the received Moose model' ] ].
	^ (received allSatisfy: [ :each | held includes: each ])
		  ifTrue: [ nil ]
		  ifFalse: [ 'model entities lack some received entities' ]
]

{ #category : 'accessing' }
MiToolReceivesCollectionTest >> exemptions [

	^ {
		  (#MiInspectorBrowser -> 'CI excludes MiInspectorBrowserTest (.smalltalk.ston), to check later').
		  (#MiLayerVisualizationBrowser -> 'needs a language-specific model, none is loaded').
		  (#MiLogsBrowser -> 'never follows entities, it only logs what the buses carry').
		  (#MiMetaBrowser -> 'cannot open: its properties slot clashes with Spec''s, to fix in #1704') }
]
