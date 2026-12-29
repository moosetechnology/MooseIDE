Class {
	#name : 'MiCoInnerEntitiesAttributeAccessExtractor',
	#superclass : 'MiCoInnerEntitiesAbstractExtractor',
	#category : 'MooseIDE-CoUsageMap-Model',
	#package : 'MooseIDE-CoUsageMap',
	#tag : 'Model'
}

{ #category : 'accessing' }
MiCoInnerEntitiesAttributeAccessExtractor class >> description [

	^'Inner boxes are all the attributes accessed by the entities
(typically methods) represented by the container boxes'
]

{ #category : 'accessing' }
MiCoInnerEntitiesAttributeAccessExtractor class >> menuItemName [

	^'Attribute access'
]

{ #category : 'execute' }
MiCoInnerEntitiesAttributeAccessExtractor >> attributeAccessorInvocations: anEntity [
	"building the list manually instead of using 2 #flatCollect:"

	| attributes |
	attributes := OrderedCollection new.

	anEntity outgoingInvocations
		do: [ :invoc |
			invoc candidates
				do: [ :mth |
					"a candidate can be a function, which is no accessor"
					((mth usesFamixTrait: FamixTMethod) and: [ mth isAccessor ]) ifTrue: [ attributes  addAll: (self directAttributeAccesses: mth) ]
			]
		].

	^attributes 

]

{ #category : 'execute' }
MiCoInnerEntitiesAttributeAccessExtractor >> directAttributeAccesses: entityWithAccesses [
	"an access can have several candidate variables, or none"

	^entityWithAccesses accesses
		flatCollect: [ :access | access candidates select: [ :var | var isAttribute ] ]
]

{ #category : 'execute' }
MiCoInnerEntitiesAttributeAccessExtractor >> innerEntitiesFor: anEntity [
	"A method accesses attributes itself. The attributes of a class or a package are the ones its methods access"

	^ (anEntity containedEntitiesOfType: FamixTWithStatements)
		  flatCollect: [ :behavioural | (self directAttributeAccesses: behavioural) , (self attributeAccessorInvocations: behavioural) ]
		  as: OrderedCollection
]
