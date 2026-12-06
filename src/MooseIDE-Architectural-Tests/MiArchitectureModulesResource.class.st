"
I am the DCL modules of the architecture rules of MooseIDE, built once per test run on the Famix model of the MooseIDE production packages.

## Collaborators & Context
- `MiArchitectureModelResource`: the model I build on (`#resources`); it holds no test package.
- `DCLModuleExplicit`: my modules, made from a package regex (`#module:packages:`: the classes, their own methods and the extension methods of these packages) or from a module minus others (`DCLModuleExplicit class>>#fromBase:minus:`). DCL has no module on package names.
- `MiArchitectureRulesTest`: my user, whose tests state DCL constraints between my modules.

## Assumptions & Invariants
- All my modules are built in `#setUp` and never change: no module is built when a test asks for it.
- An extension method is in the module of the package defining it, not in the module of its class.
- No manifest class is in a module (`#isManifest:`): its references are no dependencies.
- The modules: the graphics libraries (stubs in the model), the two front-ends, each with its tests package (MooseIDE-Roassal and MooseIDE-Roassal-Tests; MooseIDE-Bloc, MooseIDE-Visualization-Bloc and MooseIDE-Bloc-Tests), the test packages, and the tools: every other MooseIDE package.

## Main API
- `MiArchitectureModulesResource current`
- One getter per module a test states constraints on: `#roassalLibrary`, `#blocLibrary`, `#roassalFrontEnd`, `#blocFrontEnd`, `#mooseTools`.
- `#moduleNames` and `#module: aSymbol`, to go through all of them.

"
Class {
	#name : 'MiArchitectureModulesResource',
	#superclass : 'TestResource',
	#instVars : [
		'model',
		'modules'
	],
	#category : 'MooseIDE-Architectural-Tests-Tests',
	#package : 'MooseIDE-Architectural-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
MiArchitectureModulesResource class >> resources [

	^ { MiArchitectureModelResource }
]

{ #category : 'modules' }
MiArchitectureModulesResource >> allMoose [

	^ modules at: #allMoose
]

{ #category : 'modules' }
MiArchitectureModulesResource >> blocFrontEnd [

	^ modules at: #blocFrontEnd
]

{ #category : 'modules' }
MiArchitectureModulesResource >> blocLibrary [

	^ modules at: #blocLibrary
]

{ #category : 'building' }
MiArchitectureModulesResource >> buildLibraryModules [
	"The graphics libraries, stubs in the model: Roassal with the hierarchical visualizations built on it, and Bloc with Toplo and Album"

	modules
		at: #roassalLibrary put: (self module: 'Roassal library' packages: '(Roassal|Hierarchical).*');
		at: #blocLibrary put: (self module: 'Bloc library' packages: '(Bloc|Toplo|Album).*')
]

{ #category : 'building' }
MiArchitectureModulesResource >> buildMooseIDEModules [
	"The Bloc front-end includes MooseIDE-Visualization-Bloc, the drawing toolkit of the Bloc maps: only MooseIDE-Bloc uses it, and the baseline loads it only with the Bloc front-end.
	Each front-end includes its tests package (MooseIDE-Roassal-Tests, MooseIDE-Bloc-Tests)"

	modules
		at: #roassalFrontEnd put: (self module: 'Roassal front-end' packages: 'MooseIDE-Roassal(-Tests)?') ;
		at: #blocFrontEnd put: (self module: 'Bloc front-end' packages: 'MooseIDE-(Visualization-)?Bloc(-Tests)?') ;
		at: #tests put: (self module: 'All tests' packages: 'MooseIDE-(.+-)?Tests') ;
		at: #allMoose put: (self module: 'All of MooseIDE' packages: 'MooseIDE-.+') ;
		at: #mooseTools put: (DCLModuleExplicit
			fromBase: self allMoose
			minus: { self roassalFrontEnd. self blocFrontEnd. self tests })
]

{ #category : 'private' }
MiArchitectureModulesResource >> entitiesOfPackages: packagePattern [
	"The classes and their own methods of the packages matching packagePattern, with the extension methods of these packages: an extension method belongs to the package defining it, not to the package of its class.
	Excluding the manifest"

	| packageRegex packages entities |
	packageRegex := packagePattern asRegex.

	packages := IdentitySet withAll: (
		model allPackages
			select: [ :pckg | packageRegex matches: pckg name ]).

	entities := IdentitySet new.
	model allClasses
		select: [ :clazz | (packages includes: clazz parentPackage) and: [ (self isManifest: clazz) not ] ]
		thenDo: [ :clazz |
			entities add: clazz.
			entities addAll: (clazz methods reject: [ :method | method isExtension ]) ].
	packages do: [ :pckg | entities addAll: pckg extensionMethods ].

	^ entities
]

{ #category : 'private' }
MiArchitectureModulesResource >> isManifest: aFamixClass [
	"The Renraku metadata of a package (rules to ignore, false positives): not code, its references are no dependencies"

	^ aFamixClass superclass name = 'PackageManifest'
]

{ #category : 'modules' }
MiArchitectureModulesResource >> module: aSymbol [
	"A module built by #setUp, named as in the build methods: #roassalLibrary, #models, #frontEnds..."

	^ modules at: aSymbol
]

{ #category : 'building' }
MiArchitectureModulesResource >> module: moduleName packages: packagePattern [

	^ DCLModuleExplicit new
		  name: moduleName;
		  model: model;
		  memberEntities: (self entitiesOfPackages: packagePattern);
		  yourself
]

{ #category : 'modules' }
MiArchitectureModulesResource >> moduleNames [

	^modules keys
]

{ #category : 'modules' }
MiArchitectureModulesResource >> mooseTools [

	^ modules at: #mooseTools
]

{ #category : 'modules' }
MiArchitectureModulesResource >> roassalFrontEnd [

	^ modules at: #roassalFrontEnd
]

{ #category : 'modules' }
MiArchitectureModulesResource >> roassalLibrary [

	^ modules at: #roassalLibrary
]

{ #category : 'running' }
MiArchitectureModulesResource >> setUp [

	super setUp.
	model := MiArchitectureModelResource current model.
	modules := Dictionary new.

	self buildLibraryModules.
	self buildMooseIDEModules

]

{ #category : 'modules' }
MiArchitectureModulesResource >> tests [

	^ modules at: #tests
]
