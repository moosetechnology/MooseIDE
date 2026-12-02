"
I am a layout of the root nodes of an architectural map shown with Bloc (MiArchitecturalMapBrowserBl).

Collaborators: MiArchitecturalMapBrowserBl offers my subclasses to its MiArchitecturalMapModel (#availableMapLayouts), as MiArchitecturalMapBrowser offers Roassal layout classes; MiArchitecturalMapViewBl instantiates the chosen one.

Invariant: the map settings hold layout classes, so the class side answers what the settings show (#layoutName, #layoutDescription).

API:
- class side: #availableLayouts, #layoutName, #layoutDescription
- instance side: #applyOn:count: lays out the element holding the root nodes
"
Class {
	#name : 'MiArchitecturalMapLayoutBl',
	#superclass : 'Object',
	#category : 'MooseIDE-ArchitecturalMap-Bloc',
	#package : 'MooseIDE-ArchitecturalMap-Bloc'
}

{ #category : 'accessing' }
MiArchitecturalMapLayoutBl class >> availableLayouts [
	"What MiArchitecturalMapBrowserBl>>availableMapLayouts answers"

	^ {
		  MiArchitecturalMapFlowLayoutBl.
		  MiArchitecturalMapGridLayoutBl.
		  MiArchitecturalMapLinearLayoutBl.
		  MiArchitecturalMapCircularLayoutBl }
]

{ #category : 'testing' }
MiArchitecturalMapLayoutBl class >> isAbstract [

	^ self == MiArchitecturalMapLayoutBl
]

{ #category : 'accessing' }
MiArchitecturalMapLayoutBl class >> layoutDescription [
	"Shown in the map settings, as help"

	^ self layoutName
]

{ #category : 'accessing' }
MiArchitecturalMapLayoutBl class >> layoutName [
	"Shown in the map settings"

	^ self subclassResponsibility
]

{ #category : 'layout' }
MiArchitecturalMapLayoutBl >> applyOn: anElement count: anInteger [
	"Lay out the anInteger children of anElement (the root nodes of the map), setting its layout and its size constraints"

	self subclassResponsibility
]
