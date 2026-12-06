"
I check the organisation of MooseIDE in front-ends (Roassal, Bloc) with DCL constraints (ArchitecturalConstraints, github.com/moosetechnology/DependencyConstraint) on a Famix model of the MooseIDE packages. Each test states its constraints and asserts them with `#assertRule:`. The organisation that DCL cannot express is checked on the image itself by `MiArchitecturePlacementTest`, which needs no model.

## Collaborators & Context
- `MiArchitectureModulesResource`: the modules the constraints are stated on (`#module:`, `#modules`), built once per test run.
- DCL constraints (`cannot`, `onlyCan`, `must`, with `depend:`, `reference:` and `inherit:`; `invoke:` is not reliable in Smalltalk, without types).

## Assumptions & Invariants
- The organisation checked:
  - models (MooseIDE-<tool>) know no graphics library and no front-end;
  - the drawing code of a front-end requires the base of the front-end, never the other way round;
  - the front-ends do not know each other, the tool packages of a front-end do not know each other;
  - production code does not depend on tests.
- No tolerated exception: a test fails as long as a package violates one of its constraints.

## Main API
- Run the tests; `#assertRule:` a collection of DCL constraints, reporting the violations (source -> target) by package.

"
Class {
	#name : 'MiArchitectureRulesTest',
	#superclass : 'TestCase',
	#category : 'MooseIDE-Architectural-Tests-Tests',
	#package : 'MooseIDE-Architectural-Tests',
	#tag : 'Tests'
}

{ #category : 'accessing' }
MiArchitectureRulesTest class >> resources [

	^ { MiArchitectureModulesResource }
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> assertRule: aDCLConstraint [

	| violations |
	violations := aDCLConstraint check.

	self
		assert: violations isEmpty
		description: aDCLConstraint description
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> module: aSymbol [

	^ self modules module: aSymbol 
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> modules [

	^ MiArchitectureModulesResource current
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testBlocFrontendIgnoreRoassalOne [
	"Test all dependencies except invocations which may be misleading"

	self assertRule: (((self module: #blocFrontEnd) cannot reference: (self module: #roassalFrontEnd))
		description: 'Bloc front-end references Roassal one').
	self assertRule: (((self module: #blocFrontEnd) cannot inherit: (self module: #roassalFrontEnd))
		description: 'Bloc front-end inherits from Roassal one').

]

{ #category : 'tests' }
MiArchitectureRulesTest >> testModelsIgnoreFrontEnds [
	"Test all dependencies except invocations which may be misleading"

	self assertRule: (((self module: #mooseTools) cannot reference: (self module: #roassalFrontEnd))
		description: 'Tools references Roassal frontEnd').
	self assertRule: (((self module: #mooseTools) cannot inherit: (self module: #roassalFrontEnd))
		description: 'Tools inherits from Roassal frontEnd').

	self assertRule: (((self module: #mooseTools) cannot reference: (self module: #blocFrontEnd))
		description: 'Tools references Bloc frontEnd').
	self assertRule: (((self module: #mooseTools) cannot inherit: (self module: #blocFrontEnd))
		description: 'Tools inherits from Bloc frontEnd').
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testModulesAreNotEmpty [
	"An empty module would make its rules pass for nothing (a renamed package, a changed regex)"

	MiArchitectureModulesResource current moduleNames do: [ :aModule |
		self
			deny: (self module: aModule) isEmpty
		 	description: ('Module {1} is empty' format: {aModule})
	]
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testOnlyTheBlocFrontEndUsesBloc [

	self assertRule: (((self module: #blocFrontEnd) onlyCan reference: (self module: #blocLibrary))
		description: 'Something outside BlocFrontEnd references Bloc').

	self assertRule: (((self module: #blocFrontEnd) onlyCan inherit: (self module: #blocLibrary))
		description: 'Something outside BlocFrontEnd inherits from Bloc')
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testOnlyTheRoassalFrontEndUsesRoassal [

	self assertRule: (((self module: #roassalFrontEnd) onlyCan reference: (self module: #roassalLibrary))
		description: 'Something outside RoassalFrontEnd references Roassal').

	self assertRule: (((self module: #roassalFrontEnd) onlyCan inherit: (self module: #roassalLibrary))
		description: 'Something outside RoassalFrontEnd inherits from Roassal')
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testRoassalFrontendIgnoreBlocOne [
	"Test all dependencies except invocations which may be misleading"

	self assertRule: (((self module: #roassalFrontEnd) cannot reference: (self module: #blocFrontEnd))
		description: 'Roassal front-end references Bloc one').
	self assertRule: (((self module: #roassalFrontEnd) cannot inherit: (self module: #blocFrontEnd))
		description: 'Roassal front-end inherits from Bloc one').

]
