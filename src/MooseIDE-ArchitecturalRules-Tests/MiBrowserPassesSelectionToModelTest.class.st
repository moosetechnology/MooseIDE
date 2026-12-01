"
I check at run time that the browser informs the model of any change in the selected entities, so that #miSelectedItem of the browser (answered by its model) follows what the user selects.

Purpose: on every tool, select one item in its selection widget and check that the model answers exactly the selected entity (for BusLog, the entities of the selected log; for Models, the selected Moose model; for Meta, the selected metamodel class).
Collaborators: MiArchitecturalRuntimeTest (tool list, fixture, failure message); each tool browser, reached through #instVarNamed: since the application has no accessor for its widgets.
Invariants: one helper per tool, named #selectIn<ToolClassName>: and answering the entities expected from the model; the visualization browsers share #selectInVisualizationBrowser:. A tool without helper fails the test. Every tool is either checked or listed in #exemptions with its reason.
Main API: #testRule (inherited), #exemptions, #checkTool:, the #selectIn...: helpers.
"
Class {
	#name : 'MiBrowserPassesSelectionToModelTest',
	#superclass : 'MiArchitecturalRuntimeTest',
	#category : 'MooseIDE-ArchitecturalRules-Tests',
	#package : 'MooseIDE-ArchitecturalRules-Tests'
}

{ #category : 'accessing' }
MiBrowserPassesSelectionToModelTest >> checkDescription [

	^ 'browsers do not pass the selection to their model'
]

{ #category : 'accessing' }
MiBrowserPassesSelectionToModelTest >> checkTool: aBrowser [
	"Select one item in the widget of aBrowser, then compare what its model answers with what was selected"

	| selector expected |
	selector := ('selectIn{1}:' format: { aBrowser class name }) asSymbol.
	expected := (self class canUnderstand: selector)
		            ifTrue: [ self perform: selector with: aBrowser ]
		            ifFalse: [ self selectInVisualizationBrowser: aBrowser ].
	expected isEmpty ifTrue: [ ^ 'nothing was selected' ].
	^ aBrowser miSelectedItem asArray = expected asArray
		  ifTrue: [ nil ]
		  ifFalse: [ 'model selection unchanged' ]
]

{ #category : 'accessing' }
MiBrowserPassesSelectionToModelTest >> exemptions [

	^ {
		  (#MiInspectorBrowser -> 'CI excludes MiInspectorBrowserTest (.smalltalk.ston), to check later').
		  (#MiLogsBrowser -> 'no entity selection in its UI').
		  (#MiModelReportBrowser -> 'no entity selection in its UI').
		  (#MiNotebookBrowser -> 'no entity selection in its UI').
		  (#MiPlaygroundBrowser -> 'no entity selection in its UI').
		  (#MiQueriesDashboardBrowser -> 'no entity selection in its UI').
		  (#MiSourceTextBrowser -> 'no entity selection in its UI').
		  (#MiTagBrowser -> 'no entity selection in its UI').
		  (#MiDSMBrowser -> 'selects through matrix cells, not checked yet').
		  (#MiClassBlueprintBrowser -> 'its selection is the displayed type, not a canvas selection').
		  (#MiLayerVisualizationBrowser -> 'needs a language-specific model, none is loaded').
		  (#MiMetaBrowser -> 'cannot open: its properties slot clashes with Spec''s, to fix in #1704').
		  (#MiDuplicationBrowser -> 'does not pass its selection to its model, to fix in #1701').
		  (#MiFilesBrowser -> 'does not pass its selection to its model, to fix in #1702').
		  (#MiExportBrowser -> 'does not pass its selection to its model, to fix in #1703') }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiAggregatorBrowser: aBrowser [

	| list |
	list := (aBrowser instVarNamed: 'lstEntities') listPresenter.
	list selectIndex: 1.
	^ { list selectedItem }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiBusLogBrowser: aBrowser [
	"The model answers the entities of the selected log, not the log"

	| list |
	list := aBrowser instVarNamed: 'list'.
	list selectIndex: 1.
	^ list selectedItem entity
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiCoUsageMapBrowser: aBrowser [
	"The selection of this map is the click on an inner box, not the selection of the canvas"

	| map box |
	map := aBrowser instVarNamed: 'mainPresenter'.
	box := (map canvas shapes first shapes select: #isComposite) first shapes first.
	box announce: (RSMouseLeftClick new
			 shape: box;
			 canvas: map canvas;
			 yourself).
	^ { (map modelForShape: box) }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiCriticBrowser: aBrowser [

	| tree |
	tree := aBrowser instVarNamed: 'entitiesList'.
	tree selectPath: #( 1 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiDeadCodeBrowser: aBrowser [
	"The dead entities are set in the model as the computation would do, the selection happens in the result list"

	| list |
	aBrowser specModel deadEntities addAll: (self receivedEntitiesFor: aBrowser).
	aBrowser updateDeadEntities.
	list := (aBrowser instVarNamed: 'resultColumn') instVarNamed: 'lstDeadMethods'.
	list selectIndex: 1.
	^ { list selectedItem }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiMetaBrowser: aBrowser [
	"The model answers the selected class of the metamodel"

	| tree |
	tree := aBrowser instVarNamed: 'entities'.
	tree selectPath: #( 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiModelsBrowser: aBrowser [
	"The model answers the selected Moose model, itself a collection of entities; the browser selects one on opening, so another one is selected"

	| table |
	table := aBrowser instVarNamed: 'modelsTable'.
	table selectItem: (table items detect: [ :each | each ~~ table selectedItem ]).
	^ table selectedItem
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInMiQueriesBrowser: aBrowser [

	| tree |
	tree := aBrowser instVarNamed: 'queryResultTreePresenter'.
	tree selectPath: #( 1 1 ).
	^ { tree selectedItem }
]

{ #category : 'selecting' }
MiBrowserPassesSelectionToModelTest >> selectInVisualizationBrowser: aBrowser [
	"Select on the Roassal canvas the shape of one entity; answer what the map says is selected"

	| map shape |
	map := aBrowser instVarNamed: 'mainPresenter'.
	shape := map canvas shapes
		         detect: [ :each | each isLine not and: [ (map modelForShape: each) isMooseObject ] ]
		         ifNone: [ self error: 'no shape of the canvas carries an entity' ].
	map canvas setSelectedShapes: (RSGroup with: shape).
	^ map miSelectedItem
]
