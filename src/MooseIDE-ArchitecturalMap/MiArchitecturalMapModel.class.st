"
I am the model of the architectural map browsers: MiArchitecturalMapBrowser (Roassal, in MooseIDE-Roassal, tag ArchitecturalMap) and MiBlArchitecturalMapBrowser (Bloc). I do not depend on their graphics libraries.

Purpose: hold the entities to display in the architectural map and compute what the map shows: the root nodes (the entities that are not children of another displayed entity), the children of each node (#childrenFor:, using a children query), the virtual entities, the tags and the associations to draw.

Collaborators:
- browser: MiArchitecturalMapBrowser or MiBlArchitecturalMapBrowser. It gives the layouts and the double-click actions I offer (#availableDoubleClickActions: the Roassal shape commands, none for the Bloc map, so the default double-click action may be nil);
- the settings (MiAbstractSettingsConfiguration): children query, association types, tags, layout, double-click action, hiding of the received entities and of megamorphic invocations, weighted links, directories as root nodes. Their default values are on my class side.

Invariants:
- setting #entities: recomputes the root nodes and the default settings;
- #selectedEntities (inherited) is always a collection (empty by default), set by the browser through #selectedEntities: when the selection of the map changes;
- #miSelectedEntities answers #selectedEntities, or all the displayed entities when it is empty.

Main API:
- #entities, #entities:, #selectedEntities:, #miSelectedEntities;
- #rootNodes, #childrenFor:, #tags, #associationTypes;
- #doubleClickActOn:, #selectRelatedTo:;
- settings: #hasSettings, #currentConfiguration, #updateFromConfiguration:.
"
Class {
	#name : 'MiArchitecturalMapModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'virtualEntities',
		'roots',
		'associationTypes',
		'tags',
		'childrenQuery',
		'hideReceivedEntities',
		'doubleClickAction',
		'layout',
		'hideMegamorphicInvocations',
		'megamorphicTreshold',
		'showDirectoriesAsRootNodes',
		'weightedLinks',
		'associationTypesMode',
		'tagsMode'
	],
	#category : 'MooseIDE-ArchitecturalMap-Model',
	#package : 'MooseIDE-ArchitecturalMap',
	#tag : 'Model'
}

{ #category : 'as yet unclassified' }
MiArchitecturalMapModel class >> defaultDynamicTagIsDead [

	^ MiDynamicTag new
		  color: Color black ;
		  name: 'Is dead' ;
		  query: [ :e | e isDead ] ;
		  yourself
]

{ #category : 'as yet unclassified' }
MiArchitecturalMapModel class >> defaultDynamicTagIsStub [

	^ MiDynamicTag new
		  color: Color yellow ;
		  name: 'Is stub' ;
		  query: [ :e | e isStub ] ;
		  yourself
]

{ #category : 'as yet unclassified' }
MiArchitecturalMapModel class >> defaultDynamicTags [

	^ { 
		  self defaultDynamicTagIsStub .
		  self defaultDynamicTagIsDead }
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> defaultHideMegamorphicInvocations [

	^ false
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> defaultHideReceivedEntities [

	^ false
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> defaultMegamorphicTreshold [

	^ 10
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> defaultShowDirectoriesAsRootNodes [

	^ false
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> defaultTags [

	^ OrderedCollection new
]

{ #category : 'defaults' }
MiArchitecturalMapModel class >> weightedLinks [

	^ false
]

{ #category : 'private' }
MiArchitecturalMapModel >> addVirtualParent: aFileReference child: entity upTo: virtualRoot [
	"#virtualEntities is a Dictionnary where the keys are the virtual entities
	 and the values their children
	Here the virtual entities are fileReferences"

	| virtualEntity virtualChildren |
	virtualEntity := self virtualEntity: aFileReference belowRoot: virtualRoot.

	virtualChildren := virtualEntities
		at: virtualEntity
		ifAbsentPut: [ OrderedCollection new ].
	(virtualChildren includes: entity)
		ifFalse: [virtualChildren add: entity].

	virtualEntity = virtualRoot ifFalse: [
		self
			addVirtualParent: aFileReference parent
			child: virtualEntity
			upTo: virtualRoot ]
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> associationTypes [

	^ associationTypes
]

{ #category : 'available' }
MiArchitecturalMapModel >> availableAssociationTypes [

	| queryable |
	entities ifNil: [ ^ OrderedCollection new ].

	queryable := (entities select: #isQueryable) asMooseGroup.
	^ (queryable allEntityTypes flatCollectAsSet: [ :class | class allIncomingAssociationTypesIn: queryable metamodel ])
		  asOrderedCollection
]

{ #category : 'available' }
MiArchitecturalMapModel >> availableDoubleClickActions [
	"What a double click on the map can do, according to the front-end (my browser)"

	^ browser availableDoubleClickActions
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> availableMapLayouts [
	"The layouts my browser (the front-end) can lay out the map with"

	^ browser availableMapLayouts
]

{ #category : 'available' }
MiArchitecturalMapModel >> availableQueries [

	^ self currentApplication availableQueries
		  addFirst: self currentApplication childrenQuery;
		  yourself
]

{ #category : 'available' }
MiArchitecturalMapModel >> availableTags [

	entities isEmptyOrNil ifTrue: [ ^ OrderedCollection new ].

	^ entities anyOne mooseModel allTags sorted: #name ascending
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> childrenFor: anEntity [

	^ virtualEntities
		  at: anEntity
		  ifPresent: [ :children | children ]
		  ifAbsent: [
				  (childrenQuery rawRunOnEntity: anEntity) asArray reject: [ :each |
					  each == anEntity ] ]
]

{ #category : 'private' }
MiArchitecturalMapModel >> computeRootEntities [

	| nodesParent |
	nodesParent := Dictionary new.

	entities do: [ :parent |
		(self childrenFor: parent) do: [ :child |
			nodesParent at: child put: parent ] ].

	^entities select: [ :each |
		(nodesParent at: each ifAbsent: [ nil ]) isNil ]
]

{ #category : 'private' }
MiArchitecturalMapModel >> computeVirtualRoots: rootEntities [
	"#virtualEntities is a Dictionnary where the keys are the virtual entities and the values their children
	Here we compute virtual entities from the directories containing the real entities"

	| virtualRoot entityFile |
	virtualRoot := MiArchitecturalMapVirtualEntity new rawEntity:
		               self currentMooseModel rootFolder asFileReference.

	rootEntities do: [ :entity |
			(entity hasSourceAnchor and: [ entity sourceAnchor isFileAnchor ])
				ifTrue: [
						entityFile := entity sourceAnchor fileName asFileReference.
						self
							addVirtualParent: entityFile parent
							child: entity
							upTo: virtualRoot ] ].

	^ { virtualRoot }
]

{ #category : 'settings management' }
MiArchitecturalMapModel >> currentConfiguration [

	^ MiArchitecturalMapSettingsConfiguration new
		  availableAssociationTypes: self availableAssociationTypes;
		  associationTypes: associationTypes copy;
		  associationTypesMode: associationTypesMode;
		  availableDoubleClickActions: self availableDoubleClickActions;
		  doubleClickAction: doubleClickAction;
		  availableLayouts: self availableMapLayouts;
		  layout: layout;
		  availableTags: self availableTags;
		  tags: tags copy;
		  tagsMode: tagsMode;
		  hideReceivedEntities: hideReceivedEntities;
		  childrenQuery: childrenQuery;
		  hideMegamorphicInvocations: hideMegamorphicInvocations;
		  megamorphicTreshold: megamorphicTreshold;
		  showDirectoriesAsRootNodes: showDirectoriesAsRootNodes;
		  weightedLinks: weightedLinks;
		  yourself
]

{ #category : 'settings management' }
MiArchitecturalMapModel >> defaultConfiguration [

	^ MiArchitecturalMapSettingsConfiguration new
		  availableAssociationTypes: self availableAssociationTypes;
		  associationTypes: self availableAssociationTypes;
		  associationTypesMode: #all;
		  availableDoubleClickActions: self availableDoubleClickActions;
		  doubleClickAction: self defaultDoubleClickAction;
		  availableLayouts: self availableMapLayouts;
		  layout: self defaultMapLayout;
		  availableTags: self availableTags;
		  tags: self class defaultTags;
		  tagsMode: #none;
		  hideReceivedEntities: self class defaultHideReceivedEntities;
		  childrenQuery: self defaultChildrenQuery;
		  hideMegamorphicInvocations: self class defaultHideMegamorphicInvocations;
		  megamorphicTreshold: self class defaultMegamorphicTreshold;
		  showDirectoriesAsRootNodes: self class defaultShowDirectoriesAsRootNodes;
		  weightedLinks: self class weightedLinks;
		  yourself
]

{ #category : 'settings management' }
MiArchitecturalMapModel >> defaultDoubleClickAction [
	"The first action the browser offers; nil when it offers none (the Bloc map)"

	^ self availableDoubleClickActions ifEmpty: [ nil ] ifNotEmpty: [ :actions | actions first ]
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> defaultMapLayout [

	^ browser defaultMapLayout
]

{ #category : 'settings' }
MiArchitecturalMapModel >> doubleClickActOn: aShape [
	"Execute a copy of the selected command, so that the configuration only keeps
	a plain command (without the browser or the shape) and can be saved"

	doubleClickAction copy
		browser: browser;
		context: aShape;
		execute
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> entities: aCollection [

	super entities: aCollection.
	self recomputeRootNodes.
	self recomputeDefaultSettings
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> getDependenciesFor: anEntity [
	"The incoming dependencies of anEntity shown in the map: those of the selected association types, without the hidden ones (megamorphic invocations). Entities that cannot be queried have none"

	anEntity isQueryable ifFalse: [ ^ #(  ) ].
	^ associationTypes flatCollect: [ :associationType |
		  (anEntity queryLocal: #in with: associationType) reject: [ :dependency | self shouldHideDependency: dependency ] ]
]

{ #category : 'testing' }
MiArchitecturalMapModel >> hasSettings [

	^ true
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> hideReceivedEntities [

	^ hideReceivedEntities
]

{ #category : 'initialization' }
MiArchitecturalMapModel >> initializeSettings [

	associationTypes := self availableAssociationTypes.
	associationTypesMode := #all.
	tags := self class defaultTags.
	tagsMode := #none.
	childrenQuery := self defaultChildrenQuery.
	hideReceivedEntities := self class defaultHideReceivedEntities.
	doubleClickAction := self defaultDoubleClickAction.
	layout := self defaultMapLayout.
	hideMegamorphicInvocations := self class defaultHideMegamorphicInvocations.
	megamorphicTreshold := self class defaultMegamorphicTreshold.
	showDirectoriesAsRootNodes := self class defaultShowDirectoriesAsRootNodes.
	weightedLinks := self class weightedLinks
]

{ #category : 'settings' }
MiArchitecturalMapModel >> itemsFor: aMode selected: selectedItems available: availableItemsBlock [
	"All and None are computed on the current map, so that saved settings
	can be loaded on another model. Custom keeps the selected items"

	aMode = #all ifTrue: [ ^ availableItemsBlock value asOrderedCollection ].
	aMode = #none ifTrue: [ ^ OrderedCollection new ].
	^ selectedItems
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> layout [

	^ layout
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> miSelectedEntities [
	"The entities selected in the map (empty when none is selected)"

	^ selectedEntities
]

{ #category : 'settings management' }
MiArchitecturalMapModel >> recomputeDefaultSettings [

	associationTypes := self availableAssociationTypes
]

{ #category : 'private' }
MiArchitecturalMapModel >> recomputeRootNodes [
	"Assumes each entity has only one parent"

	| rootEntities |
	virtualEntities := Dictionary new.

	entities ifNil: [ ^ roots := #(  ) ].

	rootEntities := self computeRootEntities.

	roots := showDirectoriesAsRootNodes
		         ifTrue: [ self computeVirtualRoots: rootEntities ]
		         ifFalse: [ rootEntities ]
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> rootNodes [

	^roots
]

{ #category : 'interactions' }
MiArchitecturalMapModel >> selectRelatedTo: anEntity [ 

	browser selectRelatedTo: anEntity 

]

{ #category : 'settings management' }
MiArchitecturalMapModel >> settingsPresenterExtent [

	^ 600 @ 600
]

{ #category : 'settings' }
MiArchitecturalMapModel >> shouldHideDependency: aFamixAssociation [

	^ hideMegamorphicInvocations and: [
			  aFamixAssociation isInvocation and: [
				  aFamixAssociation candidates size > megamorphicTreshold ] ]
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> showAllLinks [

	^ true
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> tags [

	^ tags
]

{ #category : 'settings management' }
MiArchitecturalMapModel >> updateFromConfiguration: aConfiguration [

	associationTypesMode := aConfiguration associationTypesMode.
	associationTypes := self
		                    itemsFor: associationTypesMode
		                    selected: aConfiguration associationTypes
		                    available: [ self availableAssociationTypes ].
	tagsMode := aConfiguration tagsMode.
	tags := self
		        itemsFor: tagsMode
		        selected: aConfiguration tags
		        available: [ self availableTags ].
	hideReceivedEntities := aConfiguration hideReceivedEntities.
	childrenQuery := aConfiguration childrenQuery.
	doubleClickAction := aConfiguration doubleClickAction.
	layout := aConfiguration layout.
	hideMegamorphicInvocations := aConfiguration hideMegamorphicInvocations.
	megamorphicTreshold := aConfiguration megamorphicTreshold.
	showDirectoriesAsRootNodes := aConfiguration showDirectoriesAsRootNodes.
	weightedLinks := aConfiguration weightedLinks.

	self recomputeRootNodes.
	browser runVisualization
]

{ #category : 'private' }
MiArchitecturalMapModel >> virtualEntity: aFileReference belowRoot: virtualRoot [

	aFileReference = virtualRoot rawEntity ifTrue: [ ^virtualRoot ].
	aFileReference = '.' asFileReference ifTrue: [ ^virtualRoot ].
	^virtualEntities keys
		detect: [ :virtualEntity | virtualEntity rawEntity = aFileReference ]
		ifNone: [ MiArchitecturalMapVirtualEntity new rawEntity: aFileReference ]
]

{ #category : 'accessing' }
MiArchitecturalMapModel >> weightedLinks [
	^ weightedLinks
]
