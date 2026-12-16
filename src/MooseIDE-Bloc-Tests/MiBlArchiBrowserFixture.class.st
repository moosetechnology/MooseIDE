"
I stand for the browser of a `MiBlArchiVisualization` in its tests: I record what the visualization asks its browser, instead of doing it (no inspector opened, nothing propagated on a bus).

## Collaborators & Context
- `MiBlArchiVisualization`: tells its browser the selected entities, asks it to inspect or propagate the entity of a node, from the menu of its box, and to act on it on a double click.
- `MiBlArchitecturalMapBrowser`: the real browser, which I replace. I answer the same messages.
- `MiBlArchiVisualizationTest`: gives me to the visualization (`#browser:`) and checks my `#requests`.

## Assumptions & Invariants
- `requests` keeps the requests in the order received, as associations: action symbol -> entity (`#inspect -> anEntity`, `#propagate -> anEntity`, `#doubleClick -> anEntity`, `#select -> anArrayOfEntities`).

## Main API
- `#inspectEntity:`, `#propagateEntity:`, `#doubleClickOnEntity:`, `#selectedEntities:`: the messages of the browser.
- `#requests`.
"
Class {
	#name : 'MiBlArchiBrowserFixture',
	#superclass : 'Object',
	#instVars : [
		'requests'
	],
	#category : 'MooseIDE-Bloc-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'actions' }
MiBlArchiBrowserFixture >> doubleClickOnEntity: anEntity [

	requests add: #doubleClick -> anEntity
]

{ #category : 'initialization' }
MiBlArchiBrowserFixture >> initialize [

	super initialize.
	requests := OrderedCollection new
]

{ #category : 'actions' }
MiBlArchiBrowserFixture >> inspectEntity: anEntity [

	requests add: #inspect -> anEntity
]

{ #category : 'actions' }
MiBlArchiBrowserFixture >> propagateEntity: anEntity [

	requests add: #propagate -> anEntity
]

{ #category : 'accessing' }
MiBlArchiBrowserFixture >> requests [

	^ requests
]

{ #category : 'actions' }
MiBlArchiBrowserFixture >> selectedEntities: someEntities [

	requests add: #select -> someEntities asArray
]
