"
I am the MooseIDE inspector. I am just like the Pharo inspector, but connected to the buses of the MooseIDE application.

Accepted entities: anything (all objects can be inspected); the received entity is inspected.
Highlight: none.
Propagate: the object inspected in the last page of the inspector.

Collaborators:
- MiInspectorModel, my model, keeps the inspected entity;
- mainPresenter, an MiInspector (subclass of StInspectorPresenter), the inspector itself.

Invariants:
- receiving nil changes nothing.

Main API:
- class side: #open, #inspect:, #inspect:forBuses:, #newModel;
- #followEntity:, #canFollowEntity:, #miSelectedItem, #miInspector.
"
Class {
	#name : 'MiInspectorBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'mainPresenter'
	],
	#category : 'MooseIDE-NewTools-Inspector',
	#package : 'MooseIDE-NewTools',
	#tag : 'Inspector'
}

{ #category : 'accessing' }
MiInspectorBrowser class >> defaultPreferredExtent [

	^ 700 @ 500
]

{ #category : 'api' }
MiInspectorBrowser class >> inspect: anObject [

	^ self
		  inspect: anObject
		  forBuses: (OrderedCollection with: self currentApplication defaultBus)
]

{ #category : 'api' }
MiInspectorBrowser class >> inspect: anObject forBuses: buses [

	| newInstance |
	newInstance := self on: (self newModel entity: anObject).
	newInstance open.
	newInstance beFrozen.
	buses do: [ :aBus | newInstance followBus: aBus ].
	^ newInstance
]

{ #category : 'world menu' }
MiInspectorBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
]

{ #category : 'world menu' }
MiInspectorBrowser class >> menuIconName [

	^ #smallInspectIt
]

{ #category : 'world menu' }
MiInspectorBrowser class >> menuItem [

	^ #Inspector
]

{ #category : 'world menu' }
MiInspectorBrowser class >> menuPriority [

	^ self menuPharoToolsPriority + 1
]

{ #category : 'instance creation' }
MiInspectorBrowser class >> newModel [

	^ MiInspectorModel new
]

{ #category : 'instance creation' }
MiInspectorBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiInspectorBrowser class >> title [

	^ 'Moose Inspector'
]

{ #category : 'testing' }
MiInspectorBrowser >> canFollowEntity: anEntity [

	"Returns true because all object can be inspected with this Midas inspector. It can be changed in future acording to new needs."

	^ true
]

{ #category : 'actions' }
MiInspectorBrowser >> followEntity: anEntity [

	super followEntity: anEntity.
	anEntity ifNil: [ ^ self ].
	self specModel entity: anEntity.
	mainPresenter model: self specModel entity.
	self withWindowDo: [ :window | window title: self windowTitle ].
	self updateToolbar
]

{ #category : 'initialization' }
MiInspectorBrowser >> initializePresenters [

	mainPresenter := self
		                 instantiate: MiInspector
		                 on: self specModel entity
]

{ #category : 'accessing' }
MiInspectorBrowser >> miSelectedItem [

	| lastInspectorPage |
	lastInspectorPage := mainPresenter millerList pages last.
	^ lastInspectorPage model inspectedObject
]

{ #category : 'accessing' }
MiInspectorBrowser >> windowTitle [

	^ self windowTitleFor: self specModel entity
]
