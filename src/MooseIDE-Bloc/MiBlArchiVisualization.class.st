"
I draw with Bloc and Toplo the architectural map built by a `MiBlArchiTreeBuilder`: the root boxes are laid out by the layout chosen in the settings of the map (a `MiBlAbstractLayout` subclass). All the rest (boxes, arrows, pan and zoom, drag, selection, highlight, menus) comes from `MiBlVisualization`.

## Collaborators & Context
- `MiBlArchitecturalMapBrowser>>#showTree:` creates me, with the tree builder and the layout of its model (`MiArchitecturalMapModel>>#layout`, by default `MiBlArchitecturalMapBrowser>>#defaultMapLayout`).
- `MiBlAbstractLayout` subclasses (`layoutClass`): place the root boxes in the boxes layer (`#fillBoxesLayer`).

## Assumptions & Invariants
- `layoutClass` must be set before `#viewport` is first sent, like the tree and the token source (see `MiBlVisualization`). There is no default layout.
- The roots of the tree are drawn in its order (tags first, then entities sorted by name). A tag's box has the tag's color (`MiBlArchiTagNode>>#color`).

## Main API
- `MiBlArchiVisualization new tree: aTreeBuilder; layoutClass: aLayoutClass; tokenSource: aSpaceRoot; yourself`, then `#viewport` (see `MiBlVisualization`).
"
Class {
	#name : 'MiBlArchiVisualization',
	#superclass : 'MiBlVisualization',
	#instVars : [
		'layoutClass'
	],
	#category : 'MooseIDE-Bloc-ArchitecturalMap',
	#package : 'MooseIDE-Bloc',
	#tag : 'ArchitecturalMap'
}

{ #category : 'building' }
MiBlArchiVisualization >> fillBoxesLayer [
	"The boxes of the root nodes, placed by the layout of the map (layoutClass), each with its children in their grid"

	layoutClass new applyOn: boxesLayer topElementsCount: tree roots size.
	boxesLayer addChildren: (tree roots collect: [ :each | self boxForNode: each ])
]

{ #category : 'accessing' }
MiBlArchiVisualization >> layoutClass: aLayoutClass [
	"A subclass of MiBlAbstractLayout (required before #viewport)"

	layoutClass := aLayoutClass
]
