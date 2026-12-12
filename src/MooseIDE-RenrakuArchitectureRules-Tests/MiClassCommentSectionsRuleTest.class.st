"
I test MiClassCommentSectionsRule: the problems it finds in comment strings, and its check of real classes.

Collaborators: MiClassCommentSectionsRule (#problemsIn:, #basicCheck:, #critiqueFor:); the rule's own class, whose comment is complete, as a class to check.

Invariants: the comments are built from strings, so no class is created; each test checks one kind of problem.

Main API: the test methods; #commentWith: builds a comment from a purpose and section labels.
"
Class {
	#name : 'MiClassCommentSectionsRuleTest',
	#superclass : 'TestCase',
	#instVars : [
		'rule'
	],
	#category : 'MooseIDE-RenrakuArchitectureRules-Tests',
	#package : 'MooseIDE-RenrakuArchitectureRules-Tests'
}

{ #category : 'helpers' }
MiClassCommentSectionsRuleTest >> commentWith: aPurpose labels: labels [
	"A comment with aPurpose, then one section per label"

	^ String streamContents: [ :stream |
			  stream << aPurpose.
			  labels do: [ :label |
					  stream
						  cr;
						  cr.
					  stream << label << ': some text.' ] ]
]

{ #category : 'running' }
MiClassCommentSectionsRuleTest >> setUp [

	super setUp.
	rule := MiClassCommentSectionsRule new
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testClassWithCompleteComment [

	self deny: (rule basicCheck: MiClassCommentSectionsRule)
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testCompleteComment [

	self assertEmpty: (rule problemsIn: (self commentWith: 'I do something.' labels: #( 'Collaborators' 'Invariants' 'Main API' )))
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testCritiqueNamesTheProblems [

	self assert: (rule critiqueFor: Object) tinyHint equals: (', ' join: (rule problemsIn: Object comment))
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testLabelInProseIsNotASection [

	self
		assert:
		(rule problemsIn: (self commentWith: 'I keep my invariants and my main API small.' labels: #( 'Collaborators' 'Main API' )))
		equals: #( 'no Invariants' )
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testMetaclassIsNotChecked [

	self deny: (rule basicCheck: Object class)
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testMissingSection [

	self
		assert: (rule problemsIn: (self commentWith: 'I do something.' labels: #( 'Collaborators' 'Main API' )))
		equals: #( 'no Invariants' )
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testNoComment [

	self
		assert: (rule problemsIn: nil)
		equals: #( 'no Collaborators' 'no Invariants' 'no Main API' 'no purpose before the sections' )
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testNoPurpose [

	self
		assert: (rule problemsIn: (self commentWith: '' labels: #( 'Collaborators' 'Invariants' 'Main API' )))
		equals: #( 'no purpose before the sections' )
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testRepeatedSection [

	self
		assert:
		(rule problemsIn: (self commentWith: 'I do something.' labels: #( 'Collaborators' 'Invariants' 'Main API' 'Invariants' )))
		equals: #( 'Invariants more than once' )
]

{ #category : 'tests' }
MiClassCommentSectionsRuleTest >> testSectionsOutOfOrder [

	self
		assert: (rule problemsIn: (self commentWith: 'I do something.' labels: #( 'Invariants' 'Collaborators' 'Main API' )))
		equals: #( 'sections out of order' )
]
