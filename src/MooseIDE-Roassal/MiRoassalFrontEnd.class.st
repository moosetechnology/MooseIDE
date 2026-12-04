"
I am the Roassal front-end of MooseIDE: the browsers drawn with Roassal, plus the common ones (`MiFrontEnd`). I am the default front-end of the application when loaded (`#isDefault`).

## Collaborators & Context
- `MiFrontEnd`: my superclass, which offers my browsers with the common ones, under their names.
- My browsers are those that answer me from `#specificFrontEndClass` (class side): `MiAbstractVisualizationBrowser` (in my package, MooseIDE-Roassal) and its subclasses, and the other browsers that draw with Roassal (DSM, meta browser, layer visualization, queries dashboard). They are in my package, one tag per tool (ArchitecturalMap, DSM, UML…), with the Roassal code and the browser tests of their tools; the models stay in the packages of the tools (MooseIDE-<tool>). Only the co-usage map browser is still in the package of its tool (MooseIDE-CoUsageMap), which requires mine.

## Assumptions & Invariants
- MooseIDE-Roassal refers to the model packages of the tools, never the reverse: a model does not know its Roassal browser (it asks the browser it is given, e.g. for layouts or double-click actions).
- Stateless.

## Main API
- `MiApplication useRoassalFrontEnd` (same as `MiApplication current frontEnd: MiRoassalFrontEnd new`)
- Everything from `MiFrontEnd`.
"
Class {
	#name : 'MiRoassalFrontEnd',
	#superclass : 'MiFrontEnd',
	#category : 'MooseIDE-Roassal-browsers',
	#package : 'MooseIDE-Roassal',
	#tag : 'browsers'
}

{ #category : 'testing' }
MiRoassalFrontEnd class >> isDefault [

	^ true
]
