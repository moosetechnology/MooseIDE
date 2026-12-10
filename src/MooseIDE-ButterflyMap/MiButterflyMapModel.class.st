"
I am the model of the butterfly map browsers: MiButterflyMapBrowser (Roassal, in MooseIDE-Roassal, tag ButterflyMap, with the ButterflyTree it draws) and MiButterflyMapBrowserBl (Bloc).

Purpose: keep the central entity of the butterfly map, and compute the entities around it with queries: clients on the left (#leftEntitiesFor:), providers on the right (#rightEntitiesFor:), and children (#childrenFor:).

Collaborators:
- browser: MiButterflyMapBrowser or MiButterflyMapBrowserBl, told to draw the map again (#runVisualization) when the central entity changes;
- MiButterflyMapBuilder (Roassal) and MiButterflyBlTree (Bloc) ask me what is around an entity;
- the settings, which define the clients, providers and children queries.

Invariants:
- #entities answers the received entities; the map is centered on one of them (#currentEntity), which navigation in the map can change;
- #miSelectedEntities answers the entities selected in the map (#selectedEntities, kept by MiAbstractModel), else the central entity in a collection (empty when there is none).

Main API:
- #currentEntity, #currentEntity:;
- #leftEntitiesFor:, #rightEntitiesFor:, #childrenFor:;
- #entities, #miSelectedEntities;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiButterflyMapModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'currentEntity',
		'childrenQuery',
		'clientsQuery',
		'providersQuery'
	],
	#category : 'MooseIDE-ButterflyMap-Model',
	#package : 'MooseIDE-ButterflyMap',
	#tag : 'Model'
}

{ #category : 'computing' }
MiButterflyMapModel >> childrenFor: anEntity [

	^ childrenQuery runOn: anEntity asMooseGroup
]

{ #category : 'settings management' }
MiButterflyMapModel >> currentConfiguration [

	^ MiButterflyMapSettingsConfiguration new
		  childrenQuery: childrenQuery;
		  clientsQuery: clientsQuery;
		  providersQuery: providersQuery;
		  yourself
]

{ #category : 'accessing' }
MiButterflyMapModel >> currentEntity [

	^ currentEntity
]

{ #category : 'accessing' }
MiButterflyMapModel >> currentEntity: anObject [

	currentEntity := anObject.
	browser runVisualization
]

{ #category : 'settings management' }
MiButterflyMapModel >> defaultConfiguration [

	^ MiButterflyMapSettingsConfiguration new
		  childrenQuery: self defaultChildrenQuery;
		  clientsQuery: self currentApplication defaultClientsQuery;
		  providersQuery: self currentApplication defaultProvidersQuery;
		  yourself
]

{ #category : 'accessing' }
MiButterflyMapModel >> entities: aCollection [
	"The map is centered on one of the received entities"

	super entities: aCollection.
	self currentEntity: aCollection anyOne
]

{ #category : 'testing' }
MiButterflyMapModel >> hasSettings [

	^ true
]

{ #category : 'initialization' }
MiButterflyMapModel >> initializeSettings [

	childrenQuery := self defaultChildrenQuery.
	clientsQuery := self currentApplication defaultClientsQuery.
	providersQuery := self currentApplication defaultProvidersQuery
]

{ #category : 'computing' }
MiButterflyMapModel >> leftEntitiesFor: anEntity [

	^ clientsQuery runOn: anEntity asMooseGroup
]

{ #category : 'accessing' }
MiButterflyMapModel >> miSelectedEntities [
	"The entities selected in the map, else the central entity (in a collection, empty when there is none)"

	selectedEntities ifNotEmpty: [ ^ selectedEntities ].
	^ self currentEntity ifNil: [ #(  ) ] ifNotNil: [ :entity | { entity } ]
]

{ #category : 'computing' }
MiButterflyMapModel >> rightEntitiesFor: anEntity [

	^ providersQuery runOn: anEntity asMooseGroup
]

{ #category : 'settings management' }
MiButterflyMapModel >> settingsPresenterExtent [

	^ 300 @ 250
]

{ #category : 'settings management' }
MiButterflyMapModel >> updateFromConfiguration: aConfiguration [

	childrenQuery := aConfiguration childrenQuery.
	clientsQuery := aConfiguration clientsQuery.
	providersQuery := aConfiguration providersQuery.

	browser runVisualization
]
