"
I am a command run on an element of a map: a double click on it runs the command chosen in the settings of the map (`MiArchitecturalMapModel>>#doubleClickActOn:`).

## Collaborators & Context
- `MiCommand`: my superclass; the element is my `context`.
- `browser`: the browser of the map, set before I run.
- The element depends on the front-end: a Roassal shape (`MiArchitecturalMapBrowser`), or the entity of a box (`MiArchitecturalMapBrowserBl`).
- Subclasses: `MiInspectShapeCommand`, `MiPropagateShapeCommand` (any element understanding `#miInspect`, `#miPropagateOn:`), `MiExpandCollapseShapeCommand` (Roassal shapes only, in MooseIDE-Visualization).

## Assumptions & Invariants
- The settings keep plain commands (no browser, no context) so that they can be saved: the model runs a copy, given the browser and the element.

## Main API
- `#browser:`, `#context:`, `#execute`.
"
Class {
	#name : 'MiShapeCommand',
	#superclass : 'MiCommand',
	#instVars : [
		'shape',
		'browser'
	],
	#category : 'MooseIDE-Core-Command',
	#package : 'MooseIDE-Core',
	#tag : 'Command'
}

{ #category : 'accessing' }
MiShapeCommand >> browser [

	^ browser
]

{ #category : 'accessing' }
MiShapeCommand >> browser: aMiBrowser [

	browser := aMiBrowser
]

{ #category : 'accessing' }
MiShapeCommand >> shape [

	^ shape
]

{ #category : 'accessing' }
MiShapeCommand >> shape: aShape [

	shape := aShape
]
