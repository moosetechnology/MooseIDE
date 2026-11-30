Class {
	#name : 'MiTagBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#instVars : [
		'detailsPage',
		'helper'
	],
	#category : 'MooseIDE-Tagging-Tests',
	#package : 'MooseIDE-Tagging-Tests'
}

{ #category : 'running' }
MiTagBrowserTest >> browserClass [
	^ MiTagBrowser
]

{ #category : 'running' }
MiTagBrowserTest >> defaultEntityToSelect [

	^ FQTestsHelper new classesAndMethods
]

{ #category : 'running' }
MiTagBrowserTest >> mooseModelSize [

	^ self defaultEntityToSelect anyOne mooseModel size
]

{ #category : 'running' }
MiTagBrowserTest >> numberOfTaggedEntities [

	^ (entityToSelect anyOne mooseModel select: #isTagged)
		  size
]

{ #category : 'running' }
MiTagBrowserTest >> receiveEntityToSelect [

	| tag |
	super receiveEntityToSelect.

	tag := detailsPage specModel addTag: 'aTag'.
	detailsPage specModel currentTag: tag.

	browser refreshTagList.
	browser tagManagementPage setTagTo: tag.
	browser descriptionPage addAll
]

{ #category : 'running' }
MiTagBrowserTest >> setUp [

	super setUp.

	browser followEntities: entityToSelect.
	detailsPage := browser descriptionPage
]

{ #category : 'tests - opening' }
MiTagBrowserTest >> testCanTagEntities [
	self deny: browser canTagEntities 
]

{ #category : 'tests' }
MiTagBrowserTest >> testIsConsumerOfTagAssociation [

	self assert:
		((browser application consumersOf: FamixTagAssociation) anySatisfy: [ :elt | 
			 elt = browser ])
]

{ #category : 'tests' }
MiTagBrowserTest >> testIsProducerOfDynamicTag [

	self assert:
		((browser application producersOf: MiDynamicTag) anySatisfy: [ :elt | 
			 elt = browser ])
]

{ #category : 'tests' }
MiTagBrowserTest >> testIsProducerOfFamixTags [

	self assert:
		((browser application producersOf: FamixTag) anySatisfy: [ :elt | 
			 elt = browser ])
]

{ #category : 'tests' }
MiTagBrowserTest >> testNoTagDetailPageAddDoNothing [

	| entities |
	entities := browser specModel mooseModel entities.
	self assert: entities size equals: self mooseModelSize.

	detailsPage addAll.

	self
		assert: (entities select: #isTagged) size
		equals: self numberOfTaggedEntities
]

{ #category : 'tests' }
MiTagBrowserTest >> testTagDetailPageAddEntityToTag [

	| entities tag |
	entities := browser specModel mooseModel entities.

	self assert: entities size equals: self mooseModelSize.
	self
		assert: (entities select: #isTagged) size
		equals: 0.

	tag := browser specModel addTag: 'aTag'.
	browser specModel currentTag: tag.
	detailsPage addAll.

	self
		assert: (entities select: #isTagged) size
		equals: self numberOfTaggedEntities
]

{ #category : 'tests' }
MiTagBrowserTest >> testTagDuplicationReturnNilAtCreation [

	| name firstTag duplicatedTag |
	name := 'aTag'.

	firstTag := browser specModel
		            createTag: name
		            description: ''
		            color: Color red
		            category: nil.

	duplicatedTag := browser specModel
		                 createTag: name
		                 description: ''
		                 color: Color blue
		                 category: nil.

	self assert: browser specModel allTags size equals: 1.
	self assert: firstTag isNotNil.
	self assert: duplicatedTag isNil
]

{ #category : 'tests' }
MiTagBrowserTest >> testTagModelInitialization [

	| specModel |
	specModel := browser specModel.
	self assert: specModel isNotNil.
	self assert: specModel mooseModel isNotNil.
	self assert: specModel mooseModel size equals: self mooseModelSize
]

{ #category : 'tests' }
MiTagBrowserTest >> testTagRemainSelectedOnRefresh [

	| tagList |
	browser specModel
		createTag: 'aTag'
		description: ''
		color: Color red
		category: nil.

	tagList := browser tagManagementPage tagList.
	tagList selectIndex: 1.

	self assert: tagList selectedItems size equals: 1.

	browser refreshTagList.

	self assert: tagList selectedItems size equals: 1
]

{ #category : 'tests' }
MiTagBrowserTest >> testTaggingFromAnotherToolRefreshesTaggedEntities [
	"Tagging an entity with the current tag from another tool must immediately
	move it from the queried entities to the tagged entities of the tag browser"

	| tag entity association |
	tag := browser specModel addTag: 'aTag'.
	browser specModel currentTag: tag.
	browser refreshDescriptionPage.
	entity := entityToSelect anyOne.
	self assertEmpty: detailsPage taggedEntities.
	self assert:
		((detailsPage instVarNamed: #incomingEntitiesFilteringList) items includes: entity).

	entity tagWith: tag.
	association := entity allTagAssociations detect: [ :assoc | assoc tag = tag ].
	browser application consumeItem: association.

	self assert:
		((detailsPage instVarNamed: #taggedEntitiesFilteringList) items includes: entity).
	self deny:
		((detailsPage instVarNamed: #incomingEntitiesFilteringList) items includes: entity)
]

{ #category : 'tests' }
MiTagBrowserTest >> testTaggingTwiceDoesNotDuplicateTag [
	"Tagging an entity that already has the tag must not create a second tag association"

	| tag entity |
	tag := browser specModel addTag: 'aTag'.
	entity := entityToSelect anyOne.

	browser specModel tagEntity: entity with: tag.
	browser specModel tagEntity: entity with: tag.

	self
		assert: (entity allTagAssociations select: [ :assoc | assoc tag = tag ]) size
		equals: 1
]
