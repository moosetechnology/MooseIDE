"
I am the Bloc front-end of MooseIDE: the browsers drawn with Bloc and Toplo, plus the common ones (`MiFrontEnd`). A map I offer has the name of its Roassal version, so it opens instead of it.

## Collaborators & Context
- `MiFrontEnd`: my superclass, which offers my browsers with the common ones, under their names.
- My browsers are those that answer me from `#specificFrontEndClass` (class side): `MiBlAbstractMapBrowser` (in my package, MooseIDE-Bloc) and its subclasses, also in my package, one tag per tool with the visualizations and tests of the tool: `MiArchitecturalMapBrowserBl` (tag ArchitecturalMap), `MiButterflyMapBrowserBl` (tag ButterflyMap). The generic visualization is in MooseIDE-Visualization-Bloc.
- `MiApplication>>#frontEnd:` installs me.

## Assumptions & Invariants
- MooseIDE-Bloc refers to the model packages of the tools, never the reverse. Its tests subclass the Roassal map tests, so it requires MooseIDE-Roassal for now.
- The Roassal tools without a Bloc version are not offered: they need Roassal.
- Stateless.

## Main API
- `MiApplication useBlocFrontEnd` (same as `MiApplication current frontEnd: MiBlocFrontEnd new`)
- Everything from `MiFrontEnd`.
"
Class {
	#name : 'MiBlocFrontEnd',
	#superclass : 'MiFrontEnd',
	#category : 'MooseIDE-Bloc-browsers',
	#package : 'MooseIDE-Bloc',
	#tag : 'browsers'
}
