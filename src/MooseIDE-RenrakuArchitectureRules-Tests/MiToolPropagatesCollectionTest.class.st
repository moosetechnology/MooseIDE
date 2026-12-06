"
I check at run time that every tool propagates a collection of entities on the buses (the rule MiToolPropagatesCollectionRule only approximates it statically).

Purpose: on each tool fed directly with entities (#followEntity:), check that #miSelectedItemToPropagate (which goes through #entitiesForActions) answers a collection, first with nothing selected, then after a selection for the tools having a selection helper.
Collaborators: MiArchitecturalRuntimeTest (tool list, fixture, feeding, selection helpers #selectIn:, failure message); each tool browser and its model.
Invariants: every tool is either checked or listed in #exemptions with its reason; a tool accepting none of the fixture entities fails.
Main API: #testRule (inherited), #exemptions, #checkTool:.
"
Class {
	#name : 'MiToolPropagatesCollectionTest',
	#superclass : 'MiArchitecturalRuntimeTest',
	#category : 'MooseIDE-RenrakuArchitectureRules-Tests',
	#package : 'MooseIDE-RenrakuArchitectureRules-Tests'
}

{ #category : 'accessing' }
MiToolPropagatesCollectionTest >> checkDescription [

	^ 'tools do not propagate a collection of entities on the buses'
]

{ #category : 'accessing' }
MiToolPropagatesCollectionTest >> checkTool: aBrowser [
	"What the browser would propagate is a collection, with nothing selected then after a selection when this test knows how to select in the browser"

	aBrowser miSelectedItemToPropagate isCollection ifFalse: [ ^ 'propagates a non-collection when nothing is selected' ].
	((self hasSelectionHelperFor: aBrowser) and: [ ((self selectionExemptions collect: #key) includes: aBrowser class name) not ])
		ifFalse: [ ^ nil ].
	self selectIn: aBrowser.
	^ aBrowser miSelectedItemToPropagate isCollection
		  ifTrue: [ nil ]
		  ifFalse: [ 'propagates a non-collection after a selection' ]
]

{ #category : 'accessing' }
MiToolPropagatesCollectionTest >> exemptions [

	^ {
		  (#MiInspectorBrowser -> 'CI excludes MiInspectorBrowserTest (.smalltalk.ston), to check later').
		  (#MiLayerVisualizationBrowser -> 'needs a language-specific model, none is loaded').
		  (#MiLogsBrowser -> 'never follows entities, it only logs what the buses carry').
		  (#MiMetaBrowser -> 'cannot open: its properties slot clashes with Spec''s, to fix in #1704') }
]

{ #category : 'accessing' }
MiToolPropagatesCollectionTest >> selectionExemptions [
	"The tools whose selection is not checked, each associated with one line of reason"

	^ { (#MiClassBlueprintBrowser -> 'its selection is the displayed type, not a canvas selection, see #1707') }
]
