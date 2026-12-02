"
I check at run time that the browser informs the model of any change in the selected entities, so that #miSelectedItem of the browser (answered by its model) follows what the user selects.

Purpose: on every tool, select one item in its selection widget and check that the model answers exactly the selected entity (for BusLog, the entities of the selected log; for Models, the selected Moose model; for Meta, the selected metamodel class).
Collaborators: MiArchitecturalRuntimeTest (tool list, fixture, failure message, the selection helpers); each tool browser, reached through #instVarNamed: since the application has no accessor for its widgets.
Invariants: one helper per tool, inherited, named #selectIn<ToolClassName>: and answering the entities expected from the model; the visualization browsers share #selectInVisualizationBrowser:. A tool without helper fails the test. Every tool is either checked or listed in #exemptions with its reason.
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

	| expected |
	expected := self selectIn: aBrowser.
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
		  (#MiArchitecturalMapBrowserBl -> 'no entity selection in its UI yet (display only)').
		  (#MiDSMBrowser -> 'selects through matrix cells, not checked yet').
		  (#MiClassBlueprintBrowser -> 'its selection is the displayed type, not a canvas selection, see #1707').
		  (#MiLayerVisualizationBrowser -> 'needs a language-specific model, none is loaded').
		  (#MiMetaBrowser -> 'cannot open: its properties slot clashes with Spec''s, to fix in #1704').
		  (#MiDuplicationBrowser -> 'does not pass its selection to its model, to fix in #1701').
		  (#MiFilesBrowser -> 'does not pass its selection to its model, to fix in #1702').
		  (#MiExportBrowser -> 'does not pass its selection to its model, to fix in #1703') }
]
