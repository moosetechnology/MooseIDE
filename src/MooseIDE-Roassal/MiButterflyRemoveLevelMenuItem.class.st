Class {
	#name : 'MiButterflyRemoveLevelMenuItem',
	#superclass : 'MiButterflyCanvasMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyRemoveLevelMenuItem >> execute [

	visualization removeLevel
]

{ #category : 'accessing' }
MiButterflyRemoveLevelMenuItem >> label [

	^ 'Remove external layer'
]

{ #category : 'accessing' }
MiButterflyRemoveLevelMenuItem >> order [

	^ 0
]
