Class {
	#name : 'MiButterflyNode',
	#superclass : 'Object',
	#instVars : [
		'children',
		'parent',
		'entity',
		'childrenBlock'
	],
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'adding' }
MiButterflyNode >> add: aBNode [

	children add: aBNode.
	aBNode parent: self.
	aBNode childrenBlock: childrenBlock
]

{ #category : 'adding' }
MiButterflyNode >> addLevel [

	children do: #addLevel.
	self generateChildren
]

{ #category : 'accessing' }
MiButterflyNode >> children [

	^ children
]

{ #category : 'accessing' }
MiButterflyNode >> children: anObject [

	children := anObject
]

{ #category : 'accessing' }
MiButterflyNode >> childrenBlock [

	^ childrenBlock
]

{ #category : 'accessing' }
MiButterflyNode >> childrenBlock: anObject [

	childrenBlock := anObject
]

{ #category : 'accessing' }
MiButterflyNode >> depth [

	| q source depth i j |
	depth := 0.
	q := LinkedList new.
	children do: [ :child | q addFirst: child ].
	i := children size.
	j := 0.

	[ q isNotEmpty ] whileTrue: [ 
		source := q removeLast.
		i := i - 1.
		source children do: [ :child | q addFirst: child ].
		j := j + source children size.
		i <= 0 ifTrue: [ "Here we reached an new level"
			i := j.
			j := 0.
			depth := depth + 1 ] ].
	^ depth
]

{ #category : 'accessing' }
MiButterflyNode >> entity [

	^ entity
]

{ #category : 'accessing' }
MiButterflyNode >> entity: anObject [

	entity := anObject
]

{ #category : 'adding' }
MiButterflyNode >> generateChildren [

	children ifNotEmpty: [ ^ children ].
	(childrenBlock value: entity) do: [ :e | 
		self add: (self class new
				 entity: e;
				 yourself) ].
	^ children
]

{ #category : 'adding' }
MiButterflyNode >> generateChildrenFor: anEntity [

	anEntity = entity
		ifTrue: [ self generateChildren ]
		ifFalse: [ children copy do: [ :c | c generateChildrenFor: anEntity ] ]
]

{ #category : 'initialization' }
MiButterflyNode >> initialize [ 

	super initialize.
	children := OrderedCollection new.
	childrenBlock := [ :e | {  } ]
]

{ #category : 'accessing' }
MiButterflyNode >> layers [

	"Return all levels of this tree, exept current node. Return a collection of collections."

	| q source layers i j layer |
	layers := OrderedCollection new.
	layer := RSGroup new.
	q := LinkedList new.
	children do: [ :child | q addFirst: child ].
	i := children size.
	j := 0.

	[ q isNotEmpty ] whileTrue: [ 
		source := q removeLast.
		layer add: source entity.
		i := i - 1.

		source children do: [ :child | q addFirst: child ].
		j := j + source children size.
		i <= 0 ifTrue: [ "Here we reached an new level"
			i := j.
			j := 0.
			layers add: layer.
			layer := RSGroup new ] ].

	^ layers
]

{ #category : 'accessing' }
MiButterflyNode >> level [

	parent ifNil: [ ^ 0 ].
	^ parent level + 1
]

{ #category : 'accessing' }
MiButterflyNode >> parent [

	^ parent
]

{ #category : 'accessing' }
MiButterflyNode >> parent: anObject [

	parent := anObject
]

{ #category : 'removing' }
MiButterflyNode >> remove [

	parent ifNil: [ ^ self ].
	parent remove: self.
	entity model remove.
	entity connectedLines copy do: #remove.
	entity remove.
	children copy do: #remove
]

{ #category : 'removing' }
MiButterflyNode >> remove: aBNode [

	children remove: aBNode
]

{ #category : 'removing' }
MiButterflyNode >> removeChildren [

	children copy do: #remove
]

{ #category : 'removing' }
MiButterflyNode >> removeChildrenFor: anEntity [

	anEntity = entity
		ifTrue: [ self removeChildren ]
		ifFalse: [ children copy do: [ :c | c removeChildrenFor: anEntity ] ]
]

{ #category : 'removing' }
MiButterflyNode >> removeLevel [

	self removeLevel: self root depth
]

{ #category : 'removing' }
MiButterflyNode >> removeLevel: anInteger [

	self level = anInteger
		ifTrue: [ self remove ]
		ifFalse: [ children copy do: [ :c | c removeLevel: anInteger ] ]
]

{ #category : 'removing' }
MiButterflyNode >> removeSubNode: anEntity [

	anEntity = entity
		ifTrue: [ self remove ]
		ifFalse: [ children copy do: [ :c | c removeSubNode: anEntity ] ]
]

{ #category : 'accessing' }
MiButterflyNode >> root [

	parent ifNil: [ ^ self ].
	^ parent root
]
