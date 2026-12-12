"
I check that a class comment has the four sections of the MooseIDE class comments: a purpose, then the collaborators, the invariants and the main API, each once and in this order.

Purpose: keep class comments complete. The purpose is the text before the first section; each other section starts with its label, as in this comment. The labels are class-side #sectionLabels.

Collaborators: Renraku, which calls #basicCheck: on each class and shows my critique in the browsers and in critique runs.

Invariants:
- I check every class, MooseIDE or not, and never metaclasses (their comment is the class's).
- I am not an architectural rule: I do not inherit from MiAbstractArchitecturalRule, so MiArchitecturalRulesTest does not run me and existing comments can be completed over time.
- a label counts only with its exact spelling, capital letter included: prose such as ""its invariants"" is not a section, so a comment writes the labels only as section headings.
- a class without a comment has all its sections missing.

Main API: #basicCheck: answers true for a class whose comment has a problem; #problemsIn: answers the problems of a comment (a missing or repeated section, sections out of order, no purpose); #critiqueFor: puts them in the critique's hint.
"
Class {
	#name : 'MiClassCommentSectionsRule',
	#superclass : 'ReAbstractRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'testing - interest' }
MiClassCommentSectionsRule class >> checksClass [

	^ true
]

{ #category : 'accessing' }
MiClassCommentSectionsRule class >> groupSelector [

	^ #styleGroup
]

{ #category : 'accessing' }
MiClassCommentSectionsRule class >> rationale [

	^ 'A class comment gives the purpose of the class, then its Collaborators, its Invariants and its Main API, each once and in this order. The purpose is the text before the first section.'
]

{ #category : 'accessing' }
MiClassCommentSectionsRule class >> ruleName [

	^ 'Class comment lacks a section'
]

{ #category : 'accessing' }
MiClassCommentSectionsRule class >> sectionLabels [
	"The labels of the sections of a class comment, in their order"

	^ #( 'Collaborators' 'Invariants' 'Main API' )
]

{ #category : 'manifest' }
MiClassCommentSectionsRule class >> uniqueIdentifierName [

	^ 'MiClassCommentSectionsRule'
]

{ #category : 'running' }
MiClassCommentSectionsRule >> basicCheck: aClass [

	^ aClass isMeta not and: [ (self problemsIn: aClass comment) isNotEmpty ]
]

{ #category : 'running' }
MiClassCommentSectionsRule >> countProblemsIn: aComment [
	"The sections missing from aComment or written more than once"

	^ self class sectionLabels flatCollect: [ :label |
			  | count |
			  count := (aComment allRangesOfSubstring: label) size.
			  count = 0
				  ifTrue: [ { ('no {1}' format: { label }) } ]
				  ifFalse: [
						  count > 1
							  ifTrue: [ { ('{1} more than once' format: { label }) } ]
							  ifFalse: [ #(  ) ] ] ]
]

{ #category : 'helpers' }
MiClassCommentSectionsRule >> critiqueFor: aClass [

	^ (super critiqueFor: aClass)
		  tinyHint: (', ' join: (self problemsIn: aClass comment));
		  yourself
]

{ #category : 'running' }
MiClassCommentSectionsRule >> problemsIn: aComment [
	"What is wrong with the sections of aComment, empty when nothing is. nil is a class without a comment"

	| comment starts problems |
	comment := aComment ifNil: [ '' ].
	starts := self sectionStartsIn: comment.
	problems := OrderedCollection withAll: (self countProblemsIn: comment).
	starts isSorted ifFalse: [ problems add: 'sections out of order' ].
	(comment first: (starts ifEmpty: [ comment size ] ifNotEmpty: [ starts min - 1 ])) trimBoth ifEmpty: [
		problems add: 'no purpose before the sections' ].
	^ problems asArray
]

{ #category : 'running' }
MiClassCommentSectionsRule >> sectionStartsIn: aComment [
	"Where the sections of aComment start, in the order of the labels; a missing section has none"

	^ self class sectionLabels
		  select: [ :label | aComment includesSubstring: label ]
		  thenCollect: [ :label | aComment indexOfSubCollection: label ]
]
