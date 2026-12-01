"
I am the model of MiCoUsageMapBrowser.

Purpose: keep the container entities received by the browser and the entity selected in the map, build the boxes of the map (container boxes, with inner boxes for the used entities), compute their sizes and colors, and handle the tags put on the entities.

Collaborators:
- browser: MiCoUsageMapBrowser, which I ask to run the visualization (#runVisualization) when entities are received;
- settings (#settings, #openSettings), which define the children queries, sorting and coloring of the boxes;
- FamixTag: #setTag:onInnerBox:, #removeTagOn: and #quickTaggingOn: tag the entities of the map.

Invariants:
- #entities: replaces the container entities (#containerEntities answers #entities) and recomputes all the boxes;
- #entities answers the container entities; #miSelectedItem answers a collection: the selected entity, or #entities when none is selected.

Main API:
- #entities:, #entities, #miSelectedItem, #selectedEntity:;
- #containerBoxes, #innerBoxes, #getBoxFor:;
- #setTag:onInnerBox:, #removeTagOn:, #quickTaggingOn:, #changeTagsDuring:;
- #refreshVisualization, #openSettings.
"
Class {
	#name : 'MiCoUsageMapModel',
	#superclass : 'MiAbstractModel',
	#instVars : [
		'settingsWindow',
		'selectedEntity',
		'innerBoxes',
		'containerBoxes',
		'widthScale',
		'settings'
	],
	#category : 'MooseIDE-CoUsageMap-Model',
	#package : 'MooseIDE-CoUsageMap',
	#tag : 'Model'
}

{ #category : 'public' }
MiCoUsageMapModel >> allAttributesFor: aMiCoMethod [
	"should return a list of associations(a Bag), for each association:
	key is the object
	value is the number of uses of that object is used by aMiCoMethod"

	^[ self settings innerBoxExtractor new innerEntitiesFor: aMiCoMethod mooseEntity ]
		onErrorDo: [ :ex | ex traceCr. #() ].
]

{ #category : 'tagging' }
MiCoUsageMapModel >> automaticColor [

	self changeTagsDuring: [ 
		self containerBoxes
			do: [:met | self automaticColorForContainerBox: met ].
	]
	
]

{ #category : 'tagging' }
MiCoUsageMapModel >> automaticColorForContainerBox: aMiContainer [
	"inner boxes are grouped by their tag (#groupsByTag)
	 If there are several groups, searches for the largest (ignoring the group of untagged)
	 then checks whether it size is >= threshold percent of all inner boxes.
	 If so, set the tag on aMiContainer"

	| groupsByTag tag |

	groupsByTag := aMiContainer innerBoxes groupedBy: [ :att | att tag ].
	groupsByTag ifEmpty: [ ^ self ].
	
	tag := self largestTag: groupsByTag in: aMiContainer.

	"note: tag could be nil here if we did not find a large enough group"
	self setTag: tag onInnerBox: aMiContainer.

]

{ #category : 'tagging' }
MiCoUsageMapModel >> changeTagsDuring: aBlockClosure [
	| lastTag |
	lastTag := self selectedTag.
	aBlockClosure value.
	self selectedTag: lastTag
]

{ #category : 'accessing' }
MiCoUsageMapModel >> containerBoxNamed: aByteString [
	^ self containerBoxes detect: [ :contr | contr name = aByteString ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> containerBoxes [
	^containerBoxes
]

{ #category : 'accessing' }
MiCoUsageMapModel >> containerEntities [

	^ self entities
]

{ #category : 'accessing' }
MiCoUsageMapModel >> entities: aCollection [
	"The received entities are the containers of the map"

	super entities: aCollection.
	self initializeValues.
	browser runVisualization
]

{ #category : 'accessing' }
MiCoUsageMapModel >> getBoxFor: object [
	^(self getContainerBoxFor: object) ifNil: [ self getInnerBoxFor: object ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> getContainerBoxFor: object [
	^self containerBoxes
		detect: [ :box | box mooseEntity = object ]
		ifNone: [ nil ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> getInnerBoxFor: object [
	^self innerBoxes
		detect: [ :inner | inner mooseEntity = object ]
		ifNone: [ nil ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> getInnerBoxNamed: aByteString [
	^ self innerBoxes detect: [ :box | box name = aByteString ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> getOrCreateInnerBoxFor: object [

	^ (self getInnerBoxFor: object)
		ifNil: [ innerBoxes add: (self newInnerBoxFor: object) ]
]

{ #category : 'initialization' }
MiCoUsageMapModel >> initialize [
	super initialize.

	settings := MiCoUsageMapSettings new
]

{ #category : 'initialization' }
MiCoUsageMapModel >> initializeContainerBoxes [

	containerBoxes := self containerEntities 
		collect: [ :cont | self newContainerBoxFor: cont ]
		as: OrderedCollection.
]

{ #category : 'initialization' }
MiCoUsageMapModel >> initializeReferences [
	innerBoxes := OrderedCollection new.
	
	self containerBoxes do: [ :cont | 
		| bag |
		bag := Bag withAll: (self allAttributesFor: cont).
		bag doWithOccurrences: [ :innerEntity :count | | in |
			count > 0 ifTrue: [ 
				in := self getOrCreateInnerBoxFor: innerEntity.
				cont addInnerBox: in.
				in containerBox: cont numberOfUses: count.
			].
		].
	]
]

{ #category : 'initialization' }
MiCoUsageMapModel >> initializeScale [
	| allInnerUses range scaleType |

	allInnerUses := self containerBoxes flatCollect: [ :cont | 
		cont innerBoxes collect: [ :inner | inner numberOfUses ] ].
	range := self settings innerBoxRange.
	scaleType := self settings innerBoxScaleType.
	
	widthScale := (scaleType value: NSScale)
		range: {range first. range last}.
	allInnerUses ifEmpty: [ ^ self ].
	widthScale domain: {allInnerUses min. allInnerUses max}.
]

{ #category : 'initialization' }
MiCoUsageMapModel >> initializeValues [
	self
		initializeContainerBoxes;
		initializeReferences;
		initializeScale.
]

{ #category : 'settings' }
MiCoUsageMapModel >> innerBoxHeight [
	^self settings innerBoxHeight
]

{ #category : 'accessing' }
MiCoUsageMapModel >> innerBoxes [
	^ innerBoxes
]

{ #category : 'tagging' }
MiCoUsageMapModel >> largestTag: groupsByTag in: containerBox [
	"inner boxes are grouped by their tag (#groupsByTag)
	 search the largest of these groups (ignoring the group of untagged)
	 then checks whether it size is >= threshold percent of all inner boxes.
	 If so, returns the tag of this group"

	| largestGroup tag |
	tag := nil.
	largestGroup := 0.

	groupsByTag keysAndValuesDo: [ :groupTag :group | 
		((groupTag isNotNil) and: [group size > largestGroup ])
		ifTrue: [
			tag := groupTag.
			largestGroup := group size ] ].

	^(largestGroup / containerBox innerBoxes size) >= self threshold 
		ifTrue: [ tag ]
		ifFalse: [ nil ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> miSelectedItem [
	"The selected entity as a collection (empty when none is selected, nil being a designed value of selectedEntity)"

	^ selectedEntity ifNil: [ #(  ) ] ifNotNil: [ :entity | { entity } ]
]

{ #category : 'instance creation' }
MiCoUsageMapModel >> newContainerBoxFor: anObject [
	"| tags |
	tags := anObject allTagAssociations collect: [ :asso | asso tag ].
	tags := tags
		ifEmpty: [ nil ]
		ifNotEmpty: [ tags anyOne ]."
	^ MiCoContainerBox new
		mooseEntity: anObject;
		yourself
]

{ #category : 'instance creation' }
MiCoUsageMapModel >> newInnerBoxFor: anObject [
	| tags |
	tags := anObject allTagAssociations collect: [ :asso | asso tag ].
	tags := tags
		ifEmpty: [ nil ]
		ifNotEmpty: [ tags anyOne ].
	^ MiCoInnerBox new
		mooseEntity: anObject;
		yourself
]

{ #category : 'settings' }
MiCoUsageMapModel >> openSettings [
	"note: should use default settings infrastructure"

	^MiCoUsageMapSettingsPresenter new
		settings: settings ;
		specModel: self ;
		openDialog
]

{ #category : 'events' }
MiCoUsageMapModel >> quickTaggingOn: entity [ 

	self selectedTag
	ifNil: [ ^ self ]
	ifNotNil: [ :tag | self setTag: tag onInnerBox: entity ]

]

{ #category : 'actions' }
MiCoUsageMapModel >> refreshVisualization [

	self initializeValues.
	browser refresh
]

{ #category : 'tagging' }
MiCoUsageMapModel >> removeTagOn: aMooseEntity [
	aMooseEntity allTags
		detect: [ :aTag | aTag isHidden not ]
		ifOne: [ :aTag | aTag removeReference: aMooseEntity ]
		ifNone: [ "nothing" ]
]

{ #category : 'accessing' }
MiCoUsageMapModel >> selectedEntity [
	^selectedEntity
]

{ #category : 'accessing' }
MiCoUsageMapModel >> selectedEntity: aMooseEntity [

	selectedEntity := aMooseEntity
]

{ #category : 'tagging' }
MiCoUsageMapModel >> setTag: aTag onInnerBox: aBox [

	self flag: #FIXME.
	"- #tagEntity:with: already calls #selectedTag:
	 - #tagEntity:with: calls #getBoxFor: to find back aBox"

	self selectedTag: aTag.
	self tagEntity: aBox mooseEntity with: aTag
]

{ #category : 'settings' }
MiCoUsageMapModel >> settings [
	self flag: #FIXME.
	"settings should not be handled by a an other class (with only class side methods"

	^settings
]

{ #category : 'sorting' }
MiCoUsageMapModel >> sortContainerBoxes: containerShapes [

	containerShapes sort: [:containerA :containerB || sizeA sizeB |
		sizeA := containerA model numberOfInnerBoxes.
		sizeB := containerB model numberOfInnerBoxes.
		sizeA = sizeB
			ifTrue: [ containerA model name < containerB model name ]
			ifFalse: [ sizeA > sizeB ] ].
]

{ #category : 'sorting' }
MiCoUsageMapModel >> sortInnerShapes: containerShape [

	containerShape innerBoxShapes sort: [:entityA :entityB || sizeA sizeB |
			sizeA := entityA model numberOfUsesOn: containerShape model.
			sizeB := entityB model numberOfUsesOn: containerShape model.
			sizeA = sizeB
				ifTrue: [ entityA model name < entityB model name ]
				ifFalse: [ sizeA > sizeB ]
		]
]

{ #category : 'tagging' }
MiCoUsageMapModel >> tagEntity: aMooseEntity with: aTag [
	"entites can have only one tag in this tool"

	self removeTagOn: aMooseEntity.

	super tagEntity: aMooseEntity with: aTag.

	browser updateBoxColor: (self getBoxFor: aMooseEntity) fromTags: aMooseEntity allTags.
	self selectedTag: aTag
]

{ #category : 'settings' }
MiCoUsageMapModel >> threshold [

	^self settings threshold75PercentGroup/100.0
]

{ #category : 'accessing' }
MiCoUsageMapModel >> widthScale [
	^ widthScale
]
