"
I test `MiCoUsageMapModel`, the model of the Co-Usage Map: the containers and inner boxes it builds from methods and the attributes they use, their sizes, the automatic coloring of containers from the tags of their inner boxes, and the last tag used.

## Collaborators & Context
- `MiCoUsageMapBrowser`: built in setUp on my model.
- `MiCoUsageTestFamixFixture`: the methods and attributes given to the model.
- `MiAbstractApplicationTest`: each test runs with a `MiTestApplication` as `MiApplication current`.

## Assumptions & Invariants
- `specModel` holds all the methods of the fixture when a test starts.

## Main API
- The tests only.
"
Class {
	#name : 'MiCoUsageModelTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'specModel'
	],
	#category : 'MooseIDE-Roassal-Tests-CoUsageMap',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'CoUsageMap'
}

{ #category : 'running' }
MiCoUsageModelTest >> setUp [

	super setUp.
	specModel := MiCoUsageMapModel new.
	MiCoUsageMapBrowser newApplication: application model: specModel.
	specModel entities: MiCoUsageTestFamixFixture new allMethods
]

{ #category : 'tests' }
MiCoUsageModelTest >> test01Basic [

	self assert: specModel containerBoxes size equals: 5.
	self assert: specModel innerBoxes size equals: 5. "var2 is not used"
]

{ #category : 'tests' }
MiCoUsageModelTest >> test02MethodsAttributes [

	| method |

	method := specModel containerBoxNamed: #method1.
	self assert: method class equals: MiCoContainerBox.
	self assert: method innerBoxes size equals: 1.
	self assert: method innerBoxes anyOne class equals: MiCoInnerBox.

	self assert: (specModel containerBoxNamed: #method2) innerBoxes size equals: 1.
	self assert: (specModel containerBoxNamed: #method3) innerBoxes size equals: 3.

	self assert: (specModel getInnerBoxNamed: #att1) numberOfUses equals: 1.
	self assert: (specModel getInnerBoxNamed: #att6) numberOfUses equals: 3.

	self should: [specModel getInnerBoxNamed: #var2] raise: Error.
]

{ #category : 'tests' }
MiCoUsageModelTest >> test03AttributeWidth [

	| method |
	method := specModel containerBoxNamed: #method1.
	self assert: ((specModel getInnerBoxNamed: #att1) numberOfUsesOn: method) equals: 3.

	method := specModel containerBoxNamed: #method3.
	self assert: ((specModel getInnerBoxNamed: #att4) numberOfUsesOn: method) equals: 1
]

{ #category : 'tests' }
MiCoUsageModelTest >> testAccessWithSeveralCandidates [

	| fixture |
	fixture := MiCoUsageTestFamixFixture new.
	fixture newAccess
		accessor: fixture method2;
		candidates: {
			fixture att3.
			fixture att4 }.

	specModel entities: {
		fixture method1.
		fixture method2 }.

	self assertCollection: (specModel innerBoxes collect: #mooseEntity) hasSameElements: {
		fixture att1.
		fixture att3.
		fixture att4.
		fixture att6 }
]

{ #category : 'tests' }
MiCoUsageModelTest >> testAutomaticColorOneTaggedInnerBox [

	| tag |

	tag := specModel currentMooseModel tagNamed: 'aTag'.
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att6).

	specModel automaticColor.

	self
		assertCollection: (specModel containerBoxNamed: #method4) mooseEntity allTags
		hasSameElements: {tag}.
	self
		assertCollection: (specModel containerBoxNamed: #method5) mooseEntity allTags
		hasSameElements: {tag}.

]

{ #category : 'tests' }
MiCoUsageModelTest >> testAutomaticColorSeveralInnerBoxAllTagged [

	| tag |

	tag := specModel currentMooseModel tagNamed: 'aTag'.
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att3).
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att4).
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att5).

	specModel automaticColor.

	self
		assertCollection: (specModel containerBoxNamed: #method3) mooseEntity allTags
		hasSameElements: {tag}.

]

{ #category : 'tests' }
MiCoUsageModelTest >> testAutomaticColorSeveralInnerBoxAndAboveThreshold [

	| tag |

	tag := specModel currentMooseModel tagNamed: 'aTag'.
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att3).
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att4).

	specModel settings thresholdPercent: 65. 
	specModel automaticColor.

	self
		assertCollection: (specModel containerBoxNamed: #method3) mooseEntity allTags
		hasSameElements: {tag}.

]

{ #category : 'tests' }
MiCoUsageModelTest >> testAutomaticColorSeveralInnerBoxAndBelowThreshold [

	| tag |
	tag := specModel currentMooseModel tagNamed: 'aTag'.
	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att3).

	specModel settings thresholdPercent: 65.
	specModel automaticColor.

	self assertEmpty: (specModel containerBoxNamed: #method3) mooseEntity allTags
]

{ #category : 'tests' }
MiCoUsageModelTest >> testClassAsContainer [

	| fixture class |
	fixture := MiCoUsageTestFamixFixture new.
	class := fixture newClassNamed: 'aClass'.
	class
		addMethod: fixture method1;
		addMethod: fixture method3.

	specModel entities: { class }.

	self assertCollection: (specModel innerBoxes collect: #mooseEntity) hasSameElements: {
		fixture att1.
		fixture att3.
		fixture att4.
		fixture att5 }.
	self assert: ((specModel getInnerBoxNamed: #att1) numberOfUsesOn: specModel containerBoxes anyOne) equals: 3
]

{ #category : 'tests' }
MiCoUsageModelTest >> testLastTagInitialization [

	self assert: specModel selectedTag equals: nil
]

{ #category : 'tests' }
MiCoUsageModelTest >> testLastTagWithTag [

	| tag |
	tag := specModel currentMooseModel tagNamed: 'aTag'.

	specModel setTag: tag onInnerBox: (specModel getInnerBoxNamed: #att3).

	self assert: specModel selectedTag equals: tag.

]

{ #category : 'tests' }
MiCoUsageModelTest >> testTagAsContainer [
	"A tag has no dependencies to query: its box is empty"

	specModel entities: { (MiCoUsageTestFamixFixture new tagNamed: 'aTag') }.

	self assert: specModel containerBoxes size equals: 1.
	self assertEmpty: specModel innerBoxes
]
