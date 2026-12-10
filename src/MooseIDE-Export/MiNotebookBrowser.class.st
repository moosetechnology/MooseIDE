"
I am a Moose notebook browser.

Accepted entities: any Moose entity that knows its Moose model.
Highlight: none.
Propagate: the Moose model.

There are two kinds of cells:
- Microdown cells;
- Code cells.
You can switch a Microdown cell to a code cell by clicking on its label (left), and the other way around.
In Microdown cells, you can write raw Microdown.
In code cells, you can script and write on a stream.
Code cells share an execution context: you can define variables in a code cell and use them in the following code cells.
Some globals are available in all code cells:
- mooseModel: the Moose model you can query and access;
- stream: the stream you can write on;
- printer: a printer with utility methods to print on the stream, see the notebook printers, e.g. MiMooseNotebookPrinter.
When the notebook is executed, all cells print their content on the stream, so the order of the cells is important.

Collaborators:
- MiNotebookModel, my model, keeps the Moose model;
- notebook, an INNotebookPresenter, the notebook itself, in which I bind mooseModel.

Invariants:
- until an entity is received, the mooseModel binding holds a placeholder value (42);
- each reception rebinds mooseModel to the Moose model of the received entity.
- #miSelectedEntities is not overridden: it is delegated to my model, which holds the selection.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntities:.
"
Class {
	#name : 'MiNotebookBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'notebook'
	],
	#category : 'MooseIDE-Export-Notebook',
	#package : 'MooseIDE-Export',
	#tag : 'Notebook'
}

{ #category : 'world menu' }
MiNotebookBrowser class >> buildMenuItemIn: aBuilder [

	(aBuilder item: #Reporter)
		parent: #Moose;
		label: self title;
		icon: (self iconNamed: #smallExport);
		order: 6;
		help: self helpMessage;
		action: [ self open ]
]

{ #category : 'accessing' }
MiNotebookBrowser class >> defaultPreferredExtent [

	^ 1083 @ 697
]

{ #category : 'world menu' }
MiNotebookBrowser class >> isInMooseMenu [

	^ true
]

{ #category : 'world menu' }
MiNotebookBrowser class >> menuItem [

	^ #reporteBuilder
]

{ #category : 'instance creation' }
MiNotebookBrowser class >> newModel [

	^ MiNotebookModel new
]

{ #category : 'instance creation' }
MiNotebookBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiNotebookBrowser class >> title [

	^ 'Notebook'
]

{ #category : 'testing' }
MiNotebookBrowser >> canFollowEntities: entities [

	^ true
]

{ #category : 'layout' }
MiNotebookBrowser >> defaultLayout [

	^ self newBoxLayoutLeftToRight
		  add: notebook;
		  yourself
]

{ #category : 'actions' }
MiNotebookBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	notebook addBinding: (WorkspaceVariable key: #mooseModel value: specModel mooseModel)
]

{ #category : 'initialization' }
MiNotebookBrowser >> initializePresenters [

	notebook := self instantiate: INNotebookPresenter.
	notebook addBinding: (WorkspaceVariable key: #mooseModel value: 42)
]
