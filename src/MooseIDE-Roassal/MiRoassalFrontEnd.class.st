"
I am the Roassal front-end of MooseIDE: the browsers drawn with Roassal, plus the common ones (`MiFrontEnd`). I am the default front-end of the application when loaded (`#isDefault`).

## Collaborators & Context
- `MiFrontEnd`: my superclass, which offers my browsers with the common ones, under their names.
- My browsers are those that answer me from `#specificFrontEndClass` (class side): `MiAbstractVisualizationBrowser` (in my package, MooseIDE-Roassal) and its subclasses, and the other browsers that draw with Roassal (DSM, meta browser, layer visualization, queries dashboard). They are in the MooseIDE-Roassal-<tool> packages (MooseIDE-Roassal-ArchitecturalMap, MooseIDE-Roassal-DSM, MooseIDE-Roassal-UML…), with the Roassal code of their tools; the models stay in the packages of the tools (MooseIDE-<tool>). Only the co-usage map browser is still in the package of its tool (MooseIDE-CoUsageMap). All these packages require mine.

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
