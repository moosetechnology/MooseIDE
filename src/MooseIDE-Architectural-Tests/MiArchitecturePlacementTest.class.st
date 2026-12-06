"
I check the organisation of MooseIDE that DCL cannot express, on the image itself (packages, classes), with no Famix model: I run in an instant, unlike `MiArchitectureRulesTest`.

## Collaborators & Context
- `MiFrontEnd`, `MiAbstractBrowser class>>#specificFrontEndClass`: where the browsers of a front-end live.

## Assumptions & Invariants
- A browser of a front-end lives in the package of that front-end or in one of its MooseIDE-<front-end>-<tool> packages.
- Each MooseIDE-<front-end>-<tool> package has a model package MooseIDE-<tool>, but for the tools whose model is elsewhere (`#toolsWithModelElsewhere`).

## Main API
- Run the tests.
"
Class {
	#name : 'MiArchitecturePlacementTest',
	#superclass : 'TestCase',
	#category : 'MooseIDE-Architectural-Tests-Tests',
	#package : 'MooseIDE-Architectural-Tests',
	#tag : 'Tests'
}

{ #category : 'helpers' }
MiArchitecturePlacementTest >> frontEndPackages [
	"The packages of the front-ends in the image"

	^ PackageOrganizer default packages select: [ :each |
		  #( 'MooseIDE-Roassal' 'MooseIDE-Bloc' ) anySatisfy: [ :prefix | each name beginsWith: prefix ] ]
]

{ #category : 'tests - placement' }
MiArchitecturePlacementTest >> testBrowsersLiveInTheirFrontEnd [
	"A browser of a front-end is in the package of the front-end or in one of its MooseIDE-<front-end>-<tool> packages"

	MiAbstractBrowser allBrowsers do: [ :browser |
			browser specificFrontEndClass ifNotNil: [ :frontEnd |
					| home |
					home := frontEnd package name.
					self
						assert: (browser package name = home or: [ browser package name beginsWith: home , '-' ])
						description: ('{1} is in {2}, not in a {3} package' format: {
									 browser name.
									 browser package name.
									 home }) ] ]
]

{ #category : 'tests - placement' }
MiArchitecturePlacementTest >> testToolPackagesHaveAModel [
	"Each MooseIDE-<front-end>-<tool> package has a MooseIDE-<tool> package for its model, but the tools whose model is elsewhere"

	self frontEndPackages do: [ :package |
			| parts tool |
			parts := package name substrings: '-'.
			parts size > 2 ifTrue: [
					tool := '-' join: (parts allButFirst: 2).
					(self toolsWithModelElsewhere includesKey: tool) ifFalse: [
							self
								assert: (PackageOrganizer default hasPackage: 'MooseIDE-' , tool)
								description: ('{1} has no model package MooseIDE-{2}' format: {
											 package name.
											 tool }) ] ] ]
]

{ #category : 'helpers' }
MiArchitecturePlacementTest >> toolsWithModelElsewhere [
	"Tools whose model is not in a MooseIDE-<tool> package"

	^ Dictionary new
		  at: 'UML' put: 'MooseIDE-Famix';
		  at: 'MetaBrowser' put: 'MooseIDE-Meta';
		  at: 'SystemComplexity' put: 'none: the model draws on Roassal hierarchical nodes';
		  yourself
]
