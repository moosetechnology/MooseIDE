Class {
	#name : 'MiSourceTextRendererTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'renderer'
	],
	#category : 'MooseIDE-Tests-Browsers',
	#package : 'MooseIDE-Tests',
	#tag : 'Browsers'
}

{ #category : 'running' }
MiSourceTextRendererTest >> browserClass [
	^ MiSourceTextBrowser
]

{ #category : 'running' }
MiSourceTextRendererTest >> setUp [
	super setUp.

	renderer := MiSourceTextRenderer new.
	renderer specRenderer: Mock new
]

{ #category : 'running' }
MiSourceTextRendererTest >> stubImmediateAnchorText: aString [
	^FamixTest1SourceTextAnchor new
		source: aString 
		yourself.

]

{ #category : 'running' }
MiSourceTextRendererTest >> stubIndexedAnchorText: aString [
	^self stubIndexedAnchorText: aString positions: 1@(aString size)
]

{ #category : 'running' }
MiSourceTextRendererTest >> stubIndexedAnchorText: aString positions: startEndPos [
	^FamixStubIndexedFileAnchor new
		source: aString ;
		startPos: startEndPos x ;
		endPos: startEndPos y ;
		yourself.

]

{ #category : 'tests - click' }
MiSourceTextRendererTest >> testClickTargetOfAccessIsAttribute [

	| attribute access |
	attribute := FamixJavaAttribute new name: 'declaredMethod'.
	access := FamixJavaAccess new variable: attribute.

	self assert: (MiSourceTextIdentifierHighlight new highlightedEntity: access) clickTarget identicalTo: attribute
]

{ #category : 'tests - click' }
MiSourceTextRendererTest >> testClickTargetOfEntityIsEntity [

	| method |
	method := FamixJavaMethod new name: 'aMethod'.

	self assert: (MiSourceTextIdentifierHighlight new highlightedEntity: method) clickTarget identicalTo: method
]

{ #category : 'tests - click' }
MiSourceTextRendererTest >> testClickTargetOfInvocationWithSeveralCandidatesIsGroupWithoutStubs [

	| method1 method2 stub invocation target |
	method1 := FamixJavaMethod new name: 'm'.
	method2 := FamixJavaMethod new name: 'm'.
	stub := FamixJavaMethod new
		        name: 'm';
		        isStub: true;
		        yourself.
	invocation := FamixJavaInvocation new.
	invocation candidates: {
			method1.
			method2.
			stub }.

	target := (MiSourceTextIdentifierHighlight new highlightedEntity: invocation) clickTarget.

	self assert: (target isKindOf: MooseGroup).
	self assertCollection: target hasSameElements: {
			method1.
			method2 }
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testDoNotHighlightChildren [
	| entity |

	entity := FamixStClass new
		name: 'aClass' ;
		sourceAnchor: (self stubImmediateAnchorText: 
'Class {
	#name : ''aClass'',
	#package : ''For-Testing''
}

aClass >> aMethod()
	"nothing"
').
	FamixStMethod new
		name: 'aMethod' ;
		parentType: entity ;
		sourceAnchor: (self stubImmediateAnchorText: '	code of aMethod()' ).

	renderer shouldHighlightChildren: false.
	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 0
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightChildWithImmediateTextAnchor [
	| entity |

	entity := FamixStClass new
		name: 'aClass' ;
		sourceAnchor: (self stubImmediateAnchorText: 
'Class {
	#name : ''aClass'',
	#package : ''For-Testing''
}

aClass >> aMethod()
	"nothing"
').
	FamixStMethod new
		name: 'aMethod' ;
		parentType: entity ;
		sourceAnchor: (self stubImmediateAnchorText: '	code of aMethod()' ).
		
	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.
	renderer highlights do: [ :highlight |
		self assert: highlight class equals: MiSourceTextIdentifierHighlight.
	].

	self assertCollection: (renderer highlights collect: #from) hasSameElements: #(19 67)

]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightChildWithIndexedFileAnchor [
	| entity |
	entity := FamixJavaClass new
		name: 'aClass' ;
		sourceAnchor: (self stubIndexedAnchorText: 
'code of aClass {
	code of aMethod()
}').
	FamixJavaMethod new
		name: 'aMethod' ;
		parentType: entity ;
		sourceAnchor: (self stubIndexedAnchorText: #whatever positions: 18@36 ).
		
	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.
	renderer highlights do: [ :highlight |
		self assert: highlight class equals: MiSourceTextIdentifierHighlight.
	].

	self assertCollection: (renderer highlights collect: #from) hasSameElements: #(9 27)

]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightChildWithNoAnchor [
	"Although it uses FamixStClass and FamixStMethod, the code given in sourceAnchor is not
	 formated as normal Pharo code.
	 This is not a problem as long the entities' names are found in it"

	| entity |

	entity := FamixStClass new
		name: 'aClass' ;
		sourceAnchor: (self stubIndexedAnchorText: 
'code of aClass {
	code of aClass >> aMethod()
}').
	FamixStMethod new
		name: 'aMethod' ;
		parentType: entity.

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.
	renderer highlights do: [ :highlight |
		self assert: highlight class equals: MiSourceTextIdentifierHighlight
	].

]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightJavaComment [

	| entity highlight |
	entity := FamixJavaClass new
		name: 'aClass';
		sourceAnchor: (self stubIndexedAnchorText: 'code of aClass {
	/* this is a Java comment */
}').
	FamixJavaComment new
		sourceAnchor: (self stubIndexedAnchorText: 'this is a Java comment');
		commentedEntity: entity;
		sourceAnchor:
			(self stubIndexedAnchorText: #whatever positions: 19 @ 46).

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.

	highlight := renderer highlights
		detect: [ :hghlght | hghlght class = MiSourceTextCommentHighlight ]
		ifNone: [ self fail: 'Should have one MiSourceTextCommentHighlight' ].

	self assert: highlight from equals: 19
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightJavaKeywords [

	| entity positions |
	entity := FamixJavaClass new
		name: 'aClass' ;
		mooseModel: FamixJavaModel new ;
		sourceAnchor: (self stubIndexedAnchorText: 'public class aClass { }').
	entity mooseModel sourceLanguage: FamixJavaSourceLanguage new.

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 3.

	self assert: (renderer highlights count: [ :hghlght | hghlght class = MiSourceTextKeywordHighlight ]) equals: 2.

	positions := renderer highlights
		select: [ :hghlght | hghlght class = MiSourceTextKeywordHighlight ]
		thenCollect: [ :hghlght | hghlght from ].
	
	self assertCollection: positions hasSameElements: #(1 8)
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightNoAnchor [
	| entity |
	entity := FamixStClass new
		name: 'aClass'.
	FamixStMethod new
		name: 'aMethod' ;
		parentType: entity.
		
	renderer renderTextFor: entity.

	self assert: renderer displayedText equals: 'There is no source code to show for aClass'.
	self assert: renderer highlights anyOne class equals: MiSourceTextErrorHighlight
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightNoChild [
	| entity |
	entity := FamixStClass new
		name: 'aClass' ;
		sourceAnchor: (self stubIndexedAnchorText: 
'code of aClass {
	code of aMethod()
}' ).
		
	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 1.
	self assert: renderer highlights anyOne class equals: MiSourceTextIdentifierHighlight.
	self assert: renderer highlights anyOne from equals: 9.
	self assert: renderer highlights anyOne to   equals: 14
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightNoKeywordInComment [

	| entity |
	entity := FamixJavaClass new
		name: 'aClass' ;
		mooseModel: FamixJavaModel new ;
		sourceAnchor: (self stubIndexedAnchorText: 'code of aClass {
	/* this word "class" is not a keyword */
}').
	entity mooseModel sourceLanguage: FamixJavaSourceLanguage new.
	FamixJavaComment new
		sourceAnchor: (self stubIndexedAnchorText: 'this word "class" is not a keyword');
		commentedEntity: entity;
		sourceAnchor: (self stubIndexedAnchorText: #whatever positions: 19 @ 58).

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.
	self assert: (renderer highlights noneSatisfy: [ :hghlght | hghlght class = MiSourceTextKeywordHighlight ])
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightStComment [

	| entity highlight |
	entity := FamixStClass new
		          name: 'aClass';
		          sourceAnchor: (self stubIndexedAnchorText: 'code of aClass {
	"this is a Pharo comment"
}').
	FamixStComment new
		sourceAnchor: (self stubIndexedAnchorText: 'this is a Pharo comment');
		commentedEntity: entity.

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.

	highlight := renderer highlights
		detect: [ :hghlght | hghlght class = MiSourceTextCommentHighlight ]
		ifNone: [ self fail: 'Should have one MiSourceTextCommentHighlight' ].

	self assert: highlight from equals: 20
]

{ #category : 'tests - highlighting' }
MiSourceTextRendererTest >> testHighlightStCommentForClass [
	"class comment appear before the class in Pharo"

	| entity highlight |
	entity := FamixStClass new
		          name: 'aClass';
		          sourceAnchor: (self stubIndexedAnchorText: '"this is a Pharo class comment"
code of aClass {
}').
	FamixStComment new
		sourceAnchor: (self stubIndexedAnchorText: 'this is a Pharo class comment');
		commentedEntity: entity.

	renderer renderTextFor: entity.

	self assert: renderer highlights size equals: 2.

	highlight := renderer highlights
		detect: [ :hghlght | hghlght class = MiSourceTextCommentHighlight ]
		ifNone: [ self fail: 'Should have one MiSourceTextCommentHighlight' ].

	self assert: highlight from equals: 2
]

{ #category : 'tests' }
MiSourceTextRendererTest >> testShowNoSourceCodeMessage [

	renderer renderTextFor: (FamixStClass named: 'TestClass').

	self
		assert: renderer displayedText
		equals: 'There is no source code to show for TestClass'.
]
