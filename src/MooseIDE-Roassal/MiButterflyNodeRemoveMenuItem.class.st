Class {
	#name : 'MiButterflyNodeRemoveMenuItem',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyNodeRemoveMenuItem >> execute [

	visualization removeNode: shape
	
]

{ #category : 'accessing' }
MiButterflyNodeRemoveMenuItem >> label [

	^ 'Remove node'
]
