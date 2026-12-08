"
I am a condition of the critic browser made of a DCL architectural constraint (DependencyConstraint): I let a DCL constraint live in a tree of rules and report its violations as the other conditions do.

## Collaborators & Context
- `constraint`: a DCL constraint (`DCLAbstractConstraint` subclass), which knows its modules and checks itself (`#check`).
- `FamixCBCondition`: my superclass; the critic tree runs me (`#runOn:`) and reads my `#violations`.
- `FamixCBViolation`: one per `DCLViolation` of the constraint, on the same Famix association.

## Assumptions & Invariants
- The constraint checks its own modules: the entities of the context I run on do not change what it finds.
- My severity is an error unless set (`FamixCBErrorSeverity`), and my name is the name of the constraint unless set.

## Main API
- `MiCBConstraintCondition on: (moduleA cannot invoke: moduleB)`, then add me to a context of the critic browser.
"
Class {
	#name : 'MiCBConstraintCondition',
	#superclass : 'FamixCBCondition',
	#instVars : [
		'constraint'
	],
	#category : 'MooseIDE-CriticBrowser-Model',
	#package : 'MooseIDE-CriticBrowser',
	#tag : 'Model'
}

{ #category : 'instance creation' }
MiCBConstraintCondition class >> on: aDCLConstraint [

	^ self new
		  constraint: aDCLConstraint;
		  yourself
]

{ #category : 'accessing' }
MiCBConstraintCondition >> constraint [

	^ constraint
]

{ #category : 'accessing' }
MiCBConstraintCondition >> constraint: aDCLConstraint [

	constraint := aDCLConstraint.
	name := aDCLConstraint name
]

{ #category : 'accessing' }
MiCBConstraintCondition >> name [

	^ name
]

{ #category : 'running' }
MiCBConstraintCondition >> runOn: aCollection [
	"The violations of the constraint, which checks its own modules: aCollection does not change them"

	self removeAllViolations.
	constraint check do: [ :each | self addViolation: (FamixCBViolation new violatingEntity: each violatingEntity) ]
]

{ #category : 'accessing' }
MiCBConstraintCondition >> severity [

	^ severity ifNil: [ FamixCBErrorSeverity ]
]
