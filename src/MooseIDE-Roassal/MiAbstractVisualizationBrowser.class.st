"
I am the abstract superclass of the MooseIDE browsers that show a visualization: architectural map, butterfly map, class blueprint, co-usage map, distribution map, heat map, system complexity and UML.

I belong to the Roassal front-end (`#specificFrontEndClass`: `MiRoassalFrontEnd`), and my subclasses are in its Moose menu (`#isInMooseMenu`). They stay in the packages of their tools, which require my package, MooseIDE-Roassal.

Highlight: the received entities are highlighted in the visualization.
Selection: when the selection of the canvas changes, the visualization (MiAbstractVisualization) sends the selected entities to my #selectedEntities: (MiAbstractBrowser), which passes them to my model (#selectedEntities:, which the models that keep them specialize). What is propagated is answered by #miSelectedItem of the model.

Collaborators:
- mainPresenter: the visualization, an instance of the class answered by the class-side #mapClass (a MiAbstractVisualization subclass), created with me as owner;
- specModel: the model of the concrete browser, which keeps the displayed and the selected entities.

Invariants:
- I am abstract (class-side #isAbstract), so I have no model of my own; concrete subclasses define the class-side #mapClass and #newModel;
- the visualization answers #miSelectedItem (the entities of the selected shapes, possibly empty), #highlightEntities: and #run.

Main API:
- #runVisualization: (re)draw the visualization;
- #highlightEntity:;
- #exportVisualization, #exportToPNG, #exportToSVG, #exportToPDF;
- #selectRelatedTo: hook, empty by default, specialized by visualizations.
"
Class {
	#name : 'MiAbstractVisualizationBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'mainPresenter'
	],
	#category : 'MooseIDE-Roassal-browsers',
	#package : 'MooseIDE-Roassal',
	#tag : 'browsers'
}

{ #category : 'testing' }
MiAbstractVisualizationBrowser class >> isAbstract [

	^ self == MiAbstractVisualizationBrowser
]

{ #category : 'world menu' }
MiAbstractVisualizationBrowser class >> isInMooseMenu [

	^ true
]

{ #category : 'front-end' }
MiAbstractVisualizationBrowser class >> specificFrontEndClass [

	^ MiRoassalFrontEnd
]

{ #category : 'testing' }
MiAbstractVisualizationBrowser >> canHighlight [

	^ true
]

{ #category : 'export' }
MiAbstractVisualizationBrowser >> exportToPDF [

	self exportWith: RSPDFCairoExporter
]

{ #category : 'export' }
MiAbstractVisualizationBrowser >> exportToPNG [

	self exportWith: RSPNGExporter
]

{ #category : 'export' }
MiAbstractVisualizationBrowser >> exportToSVG [

	self exportWith: RSSVGCairoExporter
]

{ #category : 'export' }
MiAbstractVisualizationBrowser >> exportVisualization [

	SpMenuPresenter new
		addItem: [ :item | item name: 'Export to SVG'; action: [ self exportToSVG ] ];
		addItem: [ :item | item name: 'Export to PNG'; action: [ self exportToPNG ] ];
		addItem: [ :item | item name: 'Export to PDF'; action: [ self exportToPDF ] ];
		openWithSpecAtPointer
]

{ #category : 'export' }
MiAbstractVisualizationBrowser >> exportWith: roassalExporter [

	| file fileName |
	fileName := (self class title copyReplaceAll: ' ' with: '_') uncapitalized, '.', roassalExporter extension.
	file := UIManager default
		        chooseForSaveFileReference: 'Chose export destination'
		        extensions: {roassalExporter extension}
		        path: fileName asFileReference.

	file ifNotNil: [
		roassalExporter new
			canvas: mainPresenter canvas;
			zoomToShapes;
			exportToFile: file ]
]

{ #category : 'testing' }
MiAbstractVisualizationBrowser >> hasVisualization [

	^ true
]

{ #category : 'highlighting' }
MiAbstractVisualizationBrowser >> highlightEntity: entities [

	mainPresenter highlightEntities: entities
]

{ #category : 'initialization' }
MiAbstractVisualizationBrowser >> initializeLayout [

	self layout: (SpScrollableLayout with: mainPresenter)
]

{ #category : 'initialization' }
MiAbstractVisualizationBrowser >> initializePresenters [

	mainPresenter := self class mapClass owner: self.
	self initializeLayout
]

{ #category : 'actions' }
MiAbstractVisualizationBrowser >> runVisualization [

	mainPresenter run
]

{ #category : 'interactions' }
MiAbstractVisualizationBrowser >> selectRelatedTo: anEntity [

	"empty to avoid crashes
	 should be specialized for each visualization"
]
