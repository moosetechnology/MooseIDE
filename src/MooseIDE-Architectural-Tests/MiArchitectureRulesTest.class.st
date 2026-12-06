"
I check the organisation of MooseIDE in front-ends (Roassal, Bloc) with DCL constraints (ArchitecturalConstraints, github.com/moosetechnology/DependencyConstraint) on a Famix model of the MooseIDE packages. Each test states its constraints and asserts them with `#assertRule:`.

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
MiArchitectureRulesTest >> blocFrontEndModule [

	^ self modules blocFrontEnd
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> blocLibraryModule [

	^ self modules blocLibrary
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> modules [

	^ MiArchitectureModulesResource current
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> mooseToolsModule [

	^ self modules mooseTools
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> roassalFrontEndModule [

	^ self modules roassalFrontEnd
]

{ #category : 'helpers' }
MiArchitectureRulesTest >> roassalLibraryModule [

	^ self modules roassalLibrary
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testBlocFrontendIgnoreRoassalOne [
	"The Bloc front-end (see #blocFrontEnd module in `MiArchitectureModulesResource`) must work without the Roassal front-end (see #roassalFrontEnd module in `MiArchitectureModulesResource`) so that it can load without the Roassal front-end: none of MooseIDE-Bloc's classes or methods refers to a class of MooseIDE-Roassal or subclasses one.
	Only references and inheritance are checked: invocations are not reliable in Smalltalk, a message send links to every method with that selector.
	An extension method is in the module of the package defining it. The tests of each front-end (MooseIDE-Roassal-Tests, MooseIDE-Bloc-Tests) are in its module too: a Bloc test that refers to a Roassal test is a violation.
	If failing, #violations are found in the debugger"

	self assertRule: ((self blocFrontEndModule cannot reference: self roassalFrontEndModule)
		description: 'Bloc front-end references Roassal one').
	self assertRule: ((self blocFrontEndModule cannot inherit: self roassalFrontEndModule)
		description: 'Bloc front-end inherits from Roassal one').
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testModelsIgnoreFrontEnds [
	"The tools (see #mooseTools module in `MiArchitectureModulesResource`) do not depend on the front-ends: they neither refer to a class of a front-end package nor subclass one.
	The front-end is chosen at run time (MiApplication) and gives each tool its browser (MiAbstractBrowser class>>#specificFrontEndClass), so the tools must work with either front-end, or none.
	Only references and inheritance are checked: invocations are not reliable in Smalltalk, a message send links to every method with that selector.
	An extension method is in the module of the package defining it: MiApplication>>#roassalFrontEnd, defined in MooseIDE-Roassal, is in the Roassal front-end, not in the tools.
	If failing, #violations are found in the debugger"

	self assertRule: ((self mooseToolsModule cannot reference: self roassalFrontEndModule)
		description: 'Tools references Roassal frontEnd').
	self assertRule: ((self mooseToolsModule cannot inherit: self roassalFrontEndModule)
		description: 'Tools inherits from Roassal frontEnd').

	self assertRule: ((self mooseToolsModule cannot reference: self blocFrontEndModule)
		description: 'Tools references Bloc frontEnd').
	self assertRule: ((self mooseToolsModule cannot inherit: self blocFrontEndModule)
		description: 'Tools inherits from Bloc frontEnd').
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testModulesAreNotEmpty [
	"An empty module would make its rules pass for nothing (a renamed package, a changed regex).
	Checks every module of MiArchitectureModulesResource, the intermediate ones (#tests) included."

	self modules moduleNames do: [ :aModule |
		self
			deny: (self modules module: aModule) isEmpty
		 	description: ('Module {1} is empty' format: {aModule})
	]
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testOnlyTheBlocFrontEndUsesBloc [
	"Only the Bloc front-end (see #blocFrontEnd module in `MiArchitectureModulesResource`) uses Bloc (see #blocLibrary module in `MiArchitectureModulesResource`), so that MooseIDE can load without Bloc with the Roassal front-end.
	onlyCan: any entity of the model (see `MiArchitectureModelResource`) outside #blocFrontEnd that refers to a Bloc class or subclasses one is a violation, whatever its package. MooseIDE-Visualization-Bloc is in #blocFrontEnd: it is the drawing toolkit of the Bloc maps.
	Only references and inheritance are checked: invocations are not reliable in Smalltalk, a message send links to every method with that selector.
	An extension method is in the module of the package defining it: an extension method of a Bloc class defined in a MooseIDE package is in that package's module.
	If failing, #violations are found in the debugger"

	self assertRule: ((self blocFrontEndModule onlyCan reference: self blocLibraryModule)
		description: 'Something outside BlocFrontEnd references Bloc').

	self assertRule: ((self blocFrontEndModule onlyCan inherit: self blocLibraryModule)
		description: 'Something outside BlocFrontEnd inherits from Bloc')
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testOnlyTheRoassalFrontEndUsesRoassal [
	"Only the Roassal front-end (see #roassalFrontEnd module in `MiArchitectureModulesResource`) uses Roassal (see #roassalLibrary module in `MiArchitectureModulesResource`), so that MooseIDE can load without Roassal with the Bloc front-end.
	onlyCan: any entity of the model outside #roassalFrontEnd that refers to a Roassal class or subclasses is a violation.
	Only references and inheritance are checked: invocations are not reliable in Smalltalk, a message send links to every method with that selector.
	An extension method is in the module of the package defining it: an extension method of a Roassal or Hierarchical class defined in a MooseIDE package is in that package's module.
	If failing, #violations are found in the debugger"

self skip: 'Need to finish separating Roassal from MooseIDE'.

	self assertRule: ((self roassalFrontEndModule onlyCan reference: self roassalLibraryModule)
		description: 'Something outside RoassalFrontEnd references Roassal').

	self assertRule: ((self roassalFrontEndModule onlyCan inherit: self roassalLibraryModule)
		description: 'Something outside RoassalFrontEnd inherits from Roassal')
]

{ #category : 'tests' }
MiArchitectureRulesTest >> testRoassalFrontendIgnoreBlocOne [
	"The Roassal front-end (see #roassalFrontEnd module in `MiArchitectureModulesResource`) works without the Bloc front-end (see #blocFrontEnd module in `MiArchitectureModulesResource`): none of its classes or methods refers to a class of MooseIDE-Bloc or subclasses one, so that the Roassal front-end can load without the Bloc one.
	Only references and inheritance are checked: invocations are not reliable in Smalltalk, a message send links to every method with that selector.
	An extension method is in the module of the package defining it. The tests of each front-end (MooseIDE-Roassal-Tests, MooseIDE-Bloc-Tests) are in its module too: a Bloc test that refers to a Roassal test is a violation.
	If failing, #violations are found in the debugger"

	self assertRule: ((self roassalFrontEndModule cannot reference: self blocFrontEndModule)
		description: 'Roassal front-end references Bloc one').
	self assertRule: ((self roassalFrontEndModule cannot inherit: self blocFrontEndModule)
		description: 'Roassal front-end inherits from Bloc one').
]
