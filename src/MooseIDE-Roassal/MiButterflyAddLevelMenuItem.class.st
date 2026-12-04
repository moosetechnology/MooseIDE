Class {
	#name : 'MiButterflyAddLevelMenuItem',
	#superclass : 'MiButterflyCanvasMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyAddLevelMenuItem >> execute [

	visualization addLevel
]

{ #category : 'accessing' }
MiButterflyAddLevelMenuItem >> label [

	^ 'Add layer'
]

{ #category : 'accessing' }
MiButterflyAddLevelMenuItem >> order [

	^ 0
]
