"
I am the Famix model of the MooseIDE packages, built once per test run: importing them takes some 20 seconds.

## Collaborators & Context
- `FamixStPharoImporterTask`: imports the MooseIDE-* packages of the image, tests included, but the Renraku architecture rules (`#analysedPackageNames`). The library classes they use (Roassal, Bloc...) come in as stubs, with their package: that is enough to put them in modules.
- `MiArchitectureModulesResource`: my user (`#resources`), building the DCL modules on me.

## Assumptions & Invariants
- Rebuilt on each test run (TestResource): the model is never older than the run.

## Main API
- `MiArchitectureModelResource current model`

"
Class {
	#name : 'MiArchitectureModelResource',
	#superclass : 'TestResource',
	#instVars : [
		'model'
	],
	#category : 'MooseIDE-Architectural-Tests-Tests',
	#package : 'MooseIDE-Architectural-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
MiArchitectureModelResource >> analysedPackageNames [
	"The packages of MooseIDE, tests included, but the Renraku architecture rules"

	^ (PackageOrganizer default packageNames select: [ :each |
		   (each beginsWith: 'MooseIDE-')
			   and: [ (each beginsWith: 'MooseIDE-RenrakuArchitectureRules') not ] ]) asArray
]

{ #category : 'accessing' }
MiArchitectureModelResource >> model [

	^ model
]

{ #category : 'running' }
MiArchitectureModelResource >> setUp [
	"Import the MooseIDE packages; the library classes they use come as stubs, with their package"

	| importer |
	super setUp.
	model := FamixStModel named: 'MooseIDE'.
	importer := FamixStPharoImporterTask new.
	importer importingContext mergeClassAndMetaclass.
	importer
		model: model;
		addFromPackagesNamed: self analysedPackageNames;
		withoutProgress;
		run
]

{ #category : 'running' }
MiArchitectureModelResource >> tearDown [

	model := nil.
	super tearDown
]
