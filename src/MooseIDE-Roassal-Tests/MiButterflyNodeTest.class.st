Class {
	#name : 'MiButterflyNodeTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'randomGenerator',
		'butterflyNode'
	],
	#category : 'MooseIDE-Roassal-Tests-ButterflyMap',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'ButterflyMap'
}

{ #category : 'running' }
MiButterflyNodeTest >> randomNumber [

	^ (randomGenerator next * 10) asInteger + 1
]

{ #category : 'running' }
MiButterflyNodeTest >> setUp [

	super setUp.
	randomGenerator := Random seed: 4815162342.
	butterflyNode := MiButterflyNode new
		                 entity: Mock new;
		                 yourself.
	butterflyNode childrenBlock: [ :e |
			| children |
			children := OrderedCollection new.
			self randomNumber timesRepeat: [ children add: Mock new ].
			children ]
]

{ #category : 'tests' }
MiButterflyNodeTest >> testAddChild [

	| aBNode |
	aBNode := MiButterflyNode new
		          entity: Mock new;
		          yourself.
	butterflyNode add: aBNode.
	self assertCollection: butterflyNode children includesAll: { aBNode }.
	self assert: aBNode parent equals: butterflyNode
]

{ #category : 'tests' }
MiButterflyNodeTest >> testAddLevel [

	self assert: butterflyNode depth equals: 0.
	butterflyNode addLevel.
	self assert: butterflyNode depth equals: 1.
	self assert: butterflyNode children isNotEmpty
]

{ #category : 'tests' }
MiButterflyNodeTest >> testLayers [

	| numberOfLevels layers |
	numberOfLevels := 5.
	numberOfLevels timesRepeat: [ butterflyNode addLevel ].
	layers := butterflyNode layers.
	self assert: butterflyNode depth equals: numberOfLevels.
	self assert: layers size equals: numberOfLevels.
	
]

{ #category : 'tests' }
MiButterflyNodeTest >> testRemoveChild [

	| aBNode |
	aBNode := MiButterflyNode new
		          entity: Mock new;
		          yourself.
	butterflyNode add: aBNode.
	butterflyNode remove: aBNode.
	self denyCollection: butterflyNode children includesAny: { aBNode }.
	
]

{ #category : 'tests' }
MiButterflyNodeTest >> testRemoveLevel [

	butterflyNode addLevel.
	self assert: butterflyNode depth equals: 1.
	butterflyNode removeLevel.
	self assert: butterflyNode depth equals: 0
]

{ #category : 'tests' }
MiButterflyNodeTest >> testRemoveNode [

	| aBNode |
	aBNode := MiButterflyNode new
		          entity: Mock new;
		          yourself.
	butterflyNode add: aBNode.
	aBNode remove.
	aBNode entity should receive remove.
	self assert: butterflyNode children size equals: 0
]
