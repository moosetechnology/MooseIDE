"
I am a presenter that I am used in the queries browser. I show as a string the code of the current selected query.
For example: 
```
FQTypeQuery types: { 
		FamixStLocalVariable.
		FamixStParameter.
		FamixStUnknownVariable }
```
"
Class {
	#name : 'MiQueryCodePresenter',
	#superclass : 'MiPresenter',
	#instVars : [
		'code'
	],
	#category : 'MooseIDE-QueriesBrowser-Widgets',
	#package : 'MooseIDE-QueriesBrowser',
	#tag : 'Widgets'
}

{ #category : 'action' }
MiQueryCodePresenter >> acceptQueryCode: aCode [

	| query |
	query := [ FQAbstractQuery readFrom: aCode ]
		on: Error
		do: [ 
			self informWrongCode.
			^ self ].
	(query isNil or: [ query isClass ]) ifFalse: [ self informWrongCode ]
]

{ #category : 'initialization' }
MiQueryCodePresenter >> defaultComment [

	^ '"Query code"'
]

{ #category : 'action' }
MiQueryCodePresenter >> informWrongCode [

	| message |
	message := 'This code does not build a query. 
Click to get current query code.'.

	UIManager default
		inform: message
		actionOnClick: [ code text:
			(String streamContents: [ :s | owner selectedQuery storeOn: s ]) ]
]

{ #category : 'initialization' }
MiQueryCodePresenter >> initializeCode [

	code := self newCode
		withoutSyntaxHighlight;
		withoutLineNumbers;
		beNotEditable;
		text: self defaultComment;
		whenSubmitDo: [ :text | self acceptQueryCode: text ];
		yourself
]

{ #category : 'initialization' }
MiQueryCodePresenter >> initializeLayout [

	self layout: (SpBoxLayout newVertical
		add: code;
		yourself)
]

{ #category : 'initialization' }
MiQueryCodePresenter >> initializePresenters [

	self initializeCode.
	self initializeLayout
]

{ #category : 'initialization' }
MiQueryCodePresenter >> queryCodeComment: aQueryScript [

	^ '"To execute this query on your input, copy this script:
({1}) executeOn: yourInput
 "' format: { aQueryScript }
]

{ #category : 'initialization' }
MiQueryCodePresenter >> updateForQuery: aQuery [

	| text |

	text := aQuery isRootQuery
		        ifTrue: [ self defaultComment ]
		        ifFalse: [
			        | parsedExpression queryCode |

			        parsedExpression := RBParser parseExpression:
				                            (String streamContents: [ :aStream |
					                             aQuery storeWithParentsOn: aStream ]).
			        queryCode := parsedExpression formattedCode.
			        String streamContents: [ :stream |
				        stream
					        << queryCode;
					        cr;
					        cr;
					        << (self queryCodeComment: queryCode) ] ].

	code text: text
]
