Class {
	#name : 'MiButterflyNodeRemove',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyNodeRemove >> execute [

	visualization removeNode: shape
	
]

{ #category : 'accessing' }
MiButterflyNodeRemove >> label [

	^ 'Remove node'
]
