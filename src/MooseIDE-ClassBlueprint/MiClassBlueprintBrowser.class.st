"
I am a visualization that displays the structure of a class: its attributes and methods, and the dead artifacts within the class.

Accepted entities: a type (an entity using FamixTType).
Highlight: the received entities, in the blueprint.
Propagate: the entities selected in the blueprint or, if none, the displayed class.

Collaborators:
- MiClassBlueprintModel, my model, keeps the displayed type;
- MiClassBlueprintVisualization (class-side #mapClass) draws the blueprint.

Invariants:
- one class at a time: a new reception replaces the displayed type and redraws the blueprint.

Main API:
- class side: #open, #newModel, #mapClass;
- #followEntities:, #canFollowEntity:, #runVisualization.
"
Class {
	#name : 'MiClassBlueprintBrowser',
	#superclass : 'MiAbstractVisualizationBrowser',
	#category : 'MooseIDE-ClassBlueprint',
	#package : 'MooseIDE-ClassBlueprint'
}

{ #category : 'accessing' }
MiClassBlueprintBrowser class >> defaultPreferredExtent [

	^ 500 @ 500
]

{ #category : 'accessing' }
MiClassBlueprintBrowser class >> mapClass [

	^ MiClassBlueprintVisualization
]

{ #category : 'world menu' }
MiClassBlueprintBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiClassBlueprintBrowser class >> menuItem [

	^ #ClassBlueprintBrowser
]

{ #category : 'world menu' }
MiClassBlueprintBrowser class >> menuPriority [

	^ self menuVisualizationToolsPriority + 5
]

{ #category : 'instance creation' }
MiClassBlueprintBrowser class >> newModel [

	^ MiClassBlueprintModel new
]

{ #category : 'instance creation' }
MiClassBlueprintBrowser class >> open [

	<script>
	super open
]

{ #category : 'instance creation' }
MiClassBlueprintBrowser class >> title [ 
	^ 'Class Blueprint'
]

{ #category : 'testing' }
MiClassBlueprintBrowser >> canFollowEntity: someEntities [
	"I show one entity: anyOne of the received collection"

	^ someEntities isMooseObject and: [
		  someEntities isMooseModel not and: [
			  someEntities asMooseGroup
				  ifEmpty: [ false ]
				  ifNotEmpty: [ :group | [ :entity | entity usesFamixTrait: FamixTType ] value: group anyOne ] ] ]
]

{ #category : 'actions' }
MiClassBlueprintBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	self runVisualization
]

{ #category : 'actions' }
MiClassBlueprintBrowser >> updateWindowTitleWith: anEntity [

	self withWindowDo: [ :window |
		window title: 'Blueprint of' , anEntity name ]
]
