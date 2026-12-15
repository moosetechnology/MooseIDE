Class {
	#name : 'MiButterflyTree',
	#superclass : 'Object',
	#instVars : [
		'root',
		'lBlock',
		'rBlock',
		'leftTree',
		'rightTree'
	],
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'adding' }
MiButterflyTree >> addLevel [

	(root isNil or: [ lBlock isNil or: [ rBlock isNil ] ]) ifTrue: [ 
		^ self ].
	leftTree addLevel.
	rightTree addLevel
]

{ #category : 'adding' }
MiButterflyTree >> generateChildrenFor: aShape [

	leftTree generateChildrenFor: aShape.
	rightTree generateChildrenFor: aShape
]

{ #category : 'accessing' }
MiButterflyTree >> lBlock [

	^ lBlock
]

{ #category : 'accessing' }
MiButterflyTree >> lBlock: anObject [

	lBlock := anObject.
	leftTree childrenBlock: lBlock
]

{ #category : 'accessing' }
MiButterflyTree >> leftTree [

	^ leftTree
]

{ #category : 'accessing' }
MiButterflyTree >> rBlock [

	^ rBlock
]

{ #category : 'accessing' }
MiButterflyTree >> rBlock: anObject [

	rBlock := anObject.
	rightTree childrenBlock: rBlock
]

{ #category : 'removing' }
MiButterflyTree >> remove: anEntity [

	leftTree removeSubNode: anEntity.
	rightTree removeSubNode: anEntity 
]

{ #category : 'removing' }
MiButterflyTree >> removeChildrenFor: aShape [

	leftTree removeChildrenFor: aShape.
	rightTree removeChildrenFor: aShape
]

{ #category : 'removing' }
MiButterflyTree >> removeLevel [

	| maxLevel |
	maxLevel := leftTree depth max: rightTree depth.
	maxLevel <= 1 ifTrue: [ ^ self ].
	leftTree depth < maxLevel ifFalse: [ leftTree removeLevel: maxLevel ].
	rightTree depth < maxLevel ifFalse: [ 
		rightTree removeLevel: maxLevel ]
]

{ #category : 'accessing' }
MiButterflyTree >> rightTree [

	^ rightTree
]

{ #category : 'accessing' }
MiButterflyTree >> root [

	^ root
]

{ #category : 'accessing' }
MiButterflyTree >> root: anObject [

	root := MiButterflyNode new
		        entity: anObject;
		        yourself.
	(rightTree := MiButterflyNode new)
		entity: root entity;
		childrenBlock: rBlock.
	(leftTree := MiButterflyNode new)
		entity: root entity;
		childrenBlock: lBlock.
]
