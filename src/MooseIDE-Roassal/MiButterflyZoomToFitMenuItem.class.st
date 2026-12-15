Class {
	#name : 'MiButterflyZoomToFitMenuItem',
	#superclass : 'MiButterflyCanvasMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'execution' }
MiButterflyZoomToFitMenuItem >> execute [

	visualization container zoomToFit
]

{ #category : 'accessing' }
MiButterflyZoomToFitMenuItem >> group [

	^ 1
]

{ #category : 'accessing' }
MiButterflyZoomToFitMenuItem >> label [

	^ 'ZoomToFit'
]
