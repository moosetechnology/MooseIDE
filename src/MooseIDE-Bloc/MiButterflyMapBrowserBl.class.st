"
I am a browser that displays a butterfly map with Bloc and Toplo, as `MiButterflyMapBrowser` does with Roassal, on the same model (`MiButterflyMapModel`): an entity in the middle, its clients on the left and its providers on the right, level by level. I accept and follow collections of Moose entities; one of them becomes the central one.
Accepted entities: a Moose entity, which becomes the central entity.

## Collaborators & Context
- `MiBlAbstractMapBrowser`: my superclass, for the Bloc space, its theme, drawing the map in the UI process of the space, and the actions of the menu of the boxes.
- `MiButterflyMapModel` (`specModel`): holds the central entity and the queries of the settings (children, clients, providers). Receiving entities (`#followEntities:`) sets the central entity; changing it, or the settings, makes the model call me back (`#runVisualization`).
- `MiButterflyBlTree` turns the model into the butterfly (`#buildTree`), and `MiButterflyBlVisualization` (`view`) draws it (`#newVisualizationOn:`).
- I am a browser of the Bloc front-end (`MiBlocFrontEnd`), under the name of the Roassal map (`#menuLabel`, hence `#browserName`): with that front-end, the Moose menu offers me:
	`MiApplication current frontEnd: MiBlocFrontEnd new`

## Assumptions & Invariants
- The selection is made in the map, which tells me (`#selectedEntities:`); the model keeps it. `#miSelectedEntities` answers the selected entities, the central entity if none. Each new drawing starts with nothing selected.
- Be central node, in the menu of a box, makes its entity the central one (`#centralEntity:`): the whole map is built and drawn again.

## Main API
- `MiButterflyMapBrowserBl open`, or through the butterfly map entry with the Bloc front-end.
- `#followEntities:`: show the butterfly map of one of the entities. `#centralEntity:`: the map of another entity, from the map.
- The rest comes from `MiBlAbstractMapBrowser`.
"
Class {
	#name : 'MiButterflyMapBrowserBl',
	#superclass : 'MiBlAbstractMapBrowser',
	#category : 'MooseIDE-Bloc-ButterflyMap',
	#package : 'MooseIDE-Bloc',
	#tag : 'ButterflyMap'
}

{ #category : 'accessing' }
MiButterflyMapBrowserBl class >> defaultPreferredExtent [

	^ 850 @ 520
]

{ #category : 'world menu' }
MiButterflyMapBrowserBl class >> menuIconName [

	^ #mooseButterfly
]

{ #category : 'world menu' }
MiButterflyMapBrowserBl class >> menuItem [

	^ #MiButterflyMapBrowserBl
]

{ #category : 'world menu' }
MiButterflyMapBrowserBl class >> menuLabel [
	"The name of the Roassal version (#browserName): the Bloc front-end offers me in its place"

	^ 'Butterfly map'
]

{ #category : 'world menu' }
MiButterflyMapBrowserBl class >> menuPriority [

	^ self menuVisualizationToolsPriority + 2
]

{ #category : 'instance creation' }
MiButterflyMapBrowserBl class >> newModel [

	^ MiButterflyMapModel new
]

{ #category : 'instance creation' }
MiButterflyMapBrowserBl class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiButterflyMapBrowserBl class >> title [

	^ 'Butterfly map (Bloc)'
]

{ #category : 'building' }
MiButterflyMapBrowserBl >> buildTree [

	^ MiButterflyBlTree new
		  mapModel: specModel;
		  build;
		  yourself
]

{ #category : 'testing' }
MiButterflyMapBrowserBl >> canFollowEntities: entities [
	"As the Roassal butterfly map: I show one entity, anyOne of the received collection"

	^ (self isCollectionOfMooseObjects: entities) and: [
			  (entities isMooseObject and: [ entities isMooseModel ]) not and: [
				  entities isNotEmpty and: [ entities anyOne isMooseEntity ] ] ]
]

{ #category : 'actions' }
MiButterflyMapBrowserBl >> centralEntity: anEntity [
	"Asked by the menu of a box of the map (Be central node): draw the map of anEntity instead (MiButterflyMapModel>>#currentEntity: sends #runVisualization)"

	specModel currentEntity: anEntity
]

{ #category : 'brokerage' }
MiButterflyMapBrowserBl >> itemsFor: aClass [

	^ self application itemsFor: aClass
]

{ #category : 'building' }
MiButterflyMapBrowserBl >> newVisualizationOn: aTree [

	^ MiButterflyBlVisualization new
		  tree: aTree;
		  yourself
]
