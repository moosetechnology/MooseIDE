"
I am the model of the distribution map (MiDistributionMapBrowser).

Purpose: keep the entities to display and the entities selected in the map, compute their children (with a children query), find the tag of each child (which gives its color), and sort the entities.

Collaborators:
- browser: MiDistributionMapBrowser, which tells me the entities selected in the canvas (#selectedEntities:), and which I ask (#askConfirmation:) to get the user's confirmation, as I have no GUI action;
- the tags: the tags of the Moose model of the entities, and dynamic tags (by default ""is stub"" and ""is dead"", see the class side); #tagFor: answers a MiNullDynamicTag when no tag applies;
- the settings: children query, tags, base color.

Invariants:
- #selectedEntities (inherited) is always a collection (empty by default);
- #entities: keeps the previous entities when the user declines a large or mixed-kind collection (empty is always accepted);
- #miSelectedEntities answers #selectedEntities, or #entities when it is empty.

Main API:
- #entities, #entities:, #selectedEntities:, #miSelectedEntities;
- #childrenFor:, #tagFor:, #colorFor:, #orderOuterNodes:;
- #tooManyEntities;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiDistributionMapModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'baseColor',
		'childrenQuery',
		'tags'
	],
	#category : 'MooseIDE-DistributionMap',
	#package : 'MooseIDE-DistributionMap'
}

{ #category : 'accessing' }
MiDistributionMapModel class >> defaultBaseColor [

	^ Color gray
]

{ #category : 'as yet unclassified' }
MiDistributionMapModel class >> defaultDynamicTagIsDead [

	^ MiDynamicTag new
		  color: Color black ;
		  name: 'Is dead' ;
		  query: [ :e | e isDead ] ;
		  yourself
]

{ #category : 'as yet unclassified' }
MiDistributionMapModel class >> defaultDynamicTagIsStub [

	^ MiDynamicTag new
		  color: Color yellow ;
		  name: 'Is stub' ;
		  query: [ :e | e isStub ] ;
		  yourself
]

{ #category : 'as yet unclassified' }
MiDistributionMapModel class >> defaultDynamicTags [

	^ { 
		  self defaultDynamicTagIsStub .
		  self defaultDynamicTagIsDead }
]

{ #category : 'settings' }
MiDistributionMapModel >> availableQueries [

	^ self currentApplication availableQueries
		  addFirst: self currentApplication childrenQuery;
		  yourself
]

{ #category : 'accessing' }
MiDistributionMapModel >> childrenFor: anEntity [

	| groups dts children |
	children := childrenQuery runOn: anEntity asMooseGroup.
	dts := tags.
	groups := OrderedCollection new.
	dts size + 1 timesRepeat: [ groups add: OrderedCollection new ].
	children do: [ :child |
		(groups at: 1 + (self indexOfTagFor: child)) add: child ].
	^ groups flatCollect: [ :child | child ] as: OrderedCollection
]

{ #category : 'utilities' }
MiDistributionMapModel >> collection: collection1 hasSameElementHas: collection2 [
	^((collection1 size = collection2 size)
	and: [ collection1 allSatisfy: [ :each | collection2 includes: each ] ])
]

{ #category : 'querying' }
MiDistributionMapModel >> colorFor: anEntity [

	^ self colorForTag: (self tagFor: anEntity)
]

{ #category : 'querying' }
MiDistributionMapModel >> colorForTag: aTag [

	^ aTag color ifNil: [ baseColor ]
]

{ #category : 'settings management' }
MiDistributionMapModel >> currentConfiguration [

	^ MiDistributionMapSettingsConfiguration new
		  baseColor: baseColor;
		  availableTags: self fetchTags;
		  tags: tags;
		  childrenQuery: childrenQuery;
		  yourself
]

{ #category : 'settings management' }
MiDistributionMapModel >> defaultConfiguration [

	^ MiDistributionMapSettingsConfiguration new
		  baseColor: self class defaultBaseColor;
		  availableTags: self fetchTags;
		  tags: self fetchTags;
		  childrenQuery: self defaultChildrenQuery;
		  yourself
]

{ #category : 'accessing' }
MiDistributionMapModel >> entities: aCollection [
	"Keeps aCollection as my entities, unless it is a large or heterogeneous collection and my browser says the user does not want it: then my previous entities (and selection) are kept. An empty collection is always accepted"

	(self legitimateEntitySet: aCollection) ifFalse: [ ^ self ].
	super entities: aCollection
]

{ #category : 'accessing' }
MiDistributionMapModel >> fetchChildrenQueries [

	^(browser application itemsFor: FQAbstractQuery)
		  asOrderedCollection select: [ :query | query isValid ]
]

{ #category : 'accessing' }
MiDistributionMapModel >> fetchTags [
	"If we ask the application, then we need the tag browser opened. So we asume a browser is opened on the entities of only one model and we ask the tags in the models of a random moose entity of the browser."

	entities isEmptyOrNil ifFalse: [
		entities anyOne mooseModel ifNotNil: [ :mooseModel |
			^ mooseModel allTags asOrderedCollection sorted: #name ascending ] ].

	^ #(  )
]

{ #category : 'testing' }
MiDistributionMapModel >> hasSettings [

	^ true
]

{ #category : 'accessing' }
MiDistributionMapModel >> indexOfTagFor: anEntity [

	tags doWithIndex: [ :dt :i |
		(dt isApplicableTo: anEntity) ifTrue: [ ^ i ] ].

	^ 0
]

{ #category : 'initialization' }
MiDistributionMapModel >> initializeSettings [

	baseColor := self class defaultBaseColor.
	childrenQuery := self defaultChildrenQuery.
	tags := self fetchTags
]

{ #category : 'private' }
MiDistributionMapModel >> legitimateEntitySet: aCollection [
	"Whether aCollection can be received: when it is too large or mixes several kinds of entities, my browser asks the user for a confirmation"

	| uniqType |
	aCollection ifEmpty: [ ^ true ].

	(aCollection size > self tooManyEntities and: [
			 (browser askConfirmation: 'DistributionMap uses an algorithm in O^2.
Propagating many entities to it will result in lengthy computation.
Are you sure you want to continue ?') not ]) ifTrue: [ ^ false ].

	uniqType := aCollection anyOne class.
	^ (aCollection allSatisfy: [ :e | e class = uniqType ]) or: [
			  browser askConfirmation: 'DistributionMap is intend to work on _one_ kind of entity (and their direct ''children'').
You are propagating several different kinds of entities.
Are you sure you want to continue ?
(That might result in unecessary lengthy computation)' ]
]

{ #category : 'accessing' }
MiDistributionMapModel >> miSelectedEntities [
	"The entities selected in the map (empty when none is selected)"

	^ selectedEntities
]

{ #category : 'querying' }
MiDistributionMapModel >> numberOfchildrenWithProperty: aProp forNode: node [

	^ (childrenQuery runOn: node asMooseGroup) count: [ :child |
		  aProp isApplicableTo: child ]
]

{ #category : 'querying' }
MiDistributionMapModel >> orderOuterNodes: aCollectionOfNodes [

	| engine partVectors |
	aCollectionOfNodes ifEmpty: [ ^ #(  ) ].

	partVectors := aCollectionOfNodes
		               collect: [ :node |
				               AISimilarityItem
					               with: node
					               andAll: (tags collect: [ :aProp |
							                self
								                numberOfchildrenWithProperty: aProp
								                forNode: node ]) ]
		               as: Array.

	engine := AISeriationEngine with: partVectors.

	^ engine orderDendrogramLeaves collect: #item
]

{ #category : 'settings management' }
MiDistributionMapModel >> settingsPresenterExtent [
	"Override to set a custom size"

	^ 425 @ 300
]

{ #category : 'querying' }
MiDistributionMapModel >> tagFor: anEntity [

	^ tags
		  detect: [ :dynamicTag | dynamicTag isApplicableTo: anEntity ]
		  ifNone: [ MiNullDynamicTag new ]
]

{ #category : 'enumerating' }
MiDistributionMapModel >> tagsDo: aBlock [
	"This method avoids breaking encapsulation"

	tags do: aBlock
]

{ #category : 'accessing' }
MiDistributionMapModel >> tooManyEntities [
	"some random value above which computing the DistributionMap takes too long.
	Not very brilliant, but solves https://github.com/moosetechnology/MooseIDE/issues/955"

	^100
]

{ #category : 'settings management' }
MiDistributionMapModel >> updateFromConfiguration: aConfiguration [

	baseColor := aConfiguration baseColor.
	tags := aConfiguration tags.
	childrenQuery := aConfiguration childrenQuery.

	browser runVisualization
]
