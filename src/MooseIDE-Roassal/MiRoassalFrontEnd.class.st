"
I am the Roassal front-end of MooseIDE: the browsers drawn with Roassal, plus the common ones (`MiFrontEnd`). I am the default front-end of the application when loaded (`#isDefault`).

## Collaborators & Context
- `MiFrontEnd`: my superclass, which offers my browsers with the common ones, under their names.
- My browsers are those that answer me from `#specificFrontEndClass` (class side): `MiAbstractVisualizationBrowser` (in my package, MooseIDE-Roassal) and its subclasses, and the other browsers that draw with Roassal (DSM, meta browser, layer visualization, queries dashboard). The architectural and butterfly maps are in the MooseIDE-Roassal-<tool> packages, with the Roassal code of their tools (MooseIDE-Roassal-ArchitecturalMap, MooseIDE-Roassal-ButterflyMap); their models stay in the packages of the tools. The other browsers are still in the packages of their tools. All these packages require mine.

## Assumptions & Invariants
- MooseIDE-Roassal does not refer to the packages of the tools: they require it.
- Stateless.

## Main API
- `MiApplication current frontEnd: MiRoassalFrontEnd new`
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
