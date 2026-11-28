"
I compute what the source text browser displays for an entity: its source text, and the highlights to apply to it (keywords, identifiers of entities, comments, tags, errors). I am not a browser model.

Purpose: get the source code of an entity (through its source anchor) and find where to apply formats (the highlights), then ask a renderer to display the text.

Collaborators:
- renderer: the UI renderer that displays the text, e.g. MiSourceTextSpecRenderer (in the browser) or MiSourceTextRoassalRenderer;
- MiSourceTextModel, which creates me, and the inspector, which uses me to show source code;
- the entity and its children, which give the intervals to highlight.

Invariants:
- #renderTextFor: sets the entity; highlights are computed only when the entity has a source text, otherwise a ""no source code"" text is displayed;
- the children of the entity are highlighted only if #shouldHighlightChildren is true.

Main API:
- #renderer:, #renderTextFor:, #displayedText, #highlights;
- #shouldHighlightChildren, #shouldHighlightChildren:;
- #addHighlight:interval: and its variants (#addKeywordHighlight:, #addIdentifierHighlight:, ...).
"
Class {
	#name : 'MiSourceTextHighlighter',
	#superclass : 'Object',
	#instVars : [
		'displayedText',
		'highlights',
		'shouldHighlightChildren',
		'entity',
		'renderer',
		'sourceAnchorAdapter'
	],
	#category : 'MooseIDE-Famix-SourceText',
	#package : 'MooseIDE-Famix',
	#tag : 'SourceText'
}

{ #category : 'accessing' }
MiSourceTextHighlighter class >> defaultConfiguration [

	^ MiSourceTextSettingsConfiguration new
		  shouldHighlightChildren: self defaultShouldHighlightChildren;
		  yourself
]

{ #category : 'as yet unclassified' }
MiSourceTextHighlighter class >> defaultShouldHighlightChildren [

	^ true
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> addCommentHighlight: aComment [

	self
		addHighlight: MiSourceTextCommentHighlight
		interval: (sourceAnchorAdapter intervalForEntity: aComment)
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> addErrorHighlight: anInterval [

	self
		addHighlight: MiSourceTextErrorHighlight
		interval: anInterval

]

{ #category : 'highlights' }
MiSourceTextHighlighter >> addHighlight: highlightClass interval: anInterval [
	
	| highlight |

	highlight := highlightClass new
		highlightInterval: anInterval ;
		yourself.

	highlights add: highlight.

	^highlight

]

{ #category : 'highlights' }
MiSourceTextHighlighter >> addIdentifierHighlight: anEntity [

	(self
		addHighlight: MiSourceTextIdentifierHighlight 
		interval: (sourceAnchorAdapter intervalForEntity: anEntity))
		highlightedEntity: anEntity
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> addKeywordHighlight: anInterval [

	self
		addHighlight: MiSourceTextKeywordHighlight 
		interval: anInterval 
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> clearHighlightsInComments [
	"note: potential issue here as #clearNoncommentHighlightFrom:to: modifies the list of highlights
	 However, it should remove only non-comment highlights, so in the end there is no harm done"
	self highlights copy do: [ :highlight |
		(highlight class = MiSourceTextCommentHighlight)
			ifTrue: [
				self clearNoncommentHighlightFrom: highlight from to: highlight to
			]
	]
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> clearNoncommentHighlightFrom: startPos to: endPos [

	self highlights
		removeAll: ((self highlightIncludedIn: startPos to: endPos)
			reject: [:hglhgt | hglhgt class = MiSourceTextCommentHighlight])
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> createEntitiesHighlightsFor: anEntity [
	"note: checks if anEntity is a comment first
	 if so: apply comment formatting, and leave to avoid adding any other one"

	(anEntity class usesFamixTrait: FamixTComment) ifTrue: [
			self addCommentHighlight: anEntity.
			^ self ].

	(anEntity class usesFamixTrait: FamixTNamedEntity) ifTrue: [
		self addIdentifierHighlight: anEntity ].

	anEntity containedEntities do: [ :child |
		self createEntitiesHighlightsFor: child ].

	(anEntity tags size = 1) ifTrue: [
		self flag: #TODO.
		"self addTagHighlight: anEntity tags anyOne on: anEntity" ].

	anEntity queryAllOutgoing do: [:mseAssoc |
		mseAssoc sourceAnchor ifNotNil: [ :usedAnchor |
			mseAssoc allTargets
				detect: [ :target | target isStub not ]
				ifOne: [ :target | self addIdentifierHighlight: mseAssoc ]
		]
	]

]

{ #category : 'highlights' }
MiSourceTextHighlighter >> createHighlights [

	self resetHighlights.

	self shouldHighlightChildren
		ifFalse: [ ^self ].

	self prepareSourceAnchorAdapter.
	self createKeywordHighlights.
	self createEntitiesHighlightsFor: entity.
	"bypassing bug in #createEntitiesHighlightsFor:"
	self highlights removeAllSuchThat: [ :hglght | hglght hasInterval not  ].
	self clearHighlightsInComments
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> createKeywordHighlights [
	"search for all sourceLanguage keywords in the displayedText and highlight them
	There are several guard conditions because this feature is work in progress and
	not all language implement it"

	entity mooseModel
	ifNotNil: [ :mooseModel |
		mooseModel sourceLanguage
		ifNotNil: [ :sourceLanguage |
			sourceLanguage languageKeyWords do: [ :kw | self createKeywordHighlightsFor: kw ]
		]
	]
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> createKeywordHighlightsFor: aKeyWord [
	"Search for a keyword in the displayedText and creates a keyWordHighlight for it
	 keywords should be whole words (after and before a word separator) or start the text or end it"

	| matcher |

	(self displayedText beginsWith: aKeyWord) 
		ifTrue: [ self addKeywordHighlight: (1 to: aKeyWord size) ].

	matcher := RxMatcher forString: ('\W' , aKeyWord , '\W').
	(matcher matchingRangesIn: self displayedText) do: [ :range |
		self addKeywordHighlight: (range first + 1 to: range last - 1)
	].

	(self displayedText endsWith: aKeyWord) 
		ifTrue: [ | intervalEnd |
			intervalEnd := self displayedText size.
			self addKeywordHighlight: ((intervalEnd - aKeyWord size) to: intervalEnd) ].

]

{ #category : 'accessing' }
MiSourceTextHighlighter >> displayedText [
	^displayedText
]

{ #category : 'accessing' }
MiSourceTextHighlighter >> entity: anEntity [
]

{ #category : 'formatting' }
MiSourceTextHighlighter >> entitySourceText [
	^entity sourceText
		ifEmpty: [
			self noSourceCodeFor: entity.
			false ]
		ifNotEmpty: [ :code |
			displayedText := code.
			true ]

]

{ #category : 'highlights' }
MiSourceTextHighlighter >> highlightIncludedIn: startPos to: endPos [

	^self highlights select: [ :hglght |
		(hglght from >= startPos) and: [ hglght to <= endPos ]
	]
]

{ #category : 'accessing' }
MiSourceTextHighlighter >> highlights [
	^highlights
]

{ #category : 'initialization' }
MiSourceTextHighlighter >> initialize [
	super initialize.

	shouldHighlightChildren := true.
	sourceAnchorAdapter := MiSourceTextNullAdapter new.

	self resetHighlights.


]

{ #category : 'formatting' }
MiSourceTextHighlighter >> noSourceCodeFor: anEntity [
	displayedText := ('There is no source code to show for {1}'
		format: { anEntity name }).

	self addErrorHighlight: (Interval from: 37 to: displayedText size)
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> prepareSourceAnchorAdapter [

	sourceAnchorAdapter := MiAbstractSourceTextAnchorAdapter adapterFor: entity.
	sourceAnchorAdapter initializeDisplayedText: displayedText andEntity: entity.
]

{ #category : 'formatting' }
MiSourceTextHighlighter >> renderTextFor: anEntity [

	entity := anEntity.

	self entitySourceText
		ifTrue: [ self createHighlights ].

	renderer renderText
]

{ #category : 'accessing' }
MiSourceTextHighlighter >> renderer: aUIRenderer [

	renderer := aUIRenderer 
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> resetHighlights [

	highlights := OrderedCollection new
]

{ #category : 'accessing' }
MiSourceTextHighlighter >> shouldHighlightChildren [

	^shouldHighlightChildren
]

{ #category : 'accessing' }
MiSourceTextHighlighter >> shouldHighlightChildren: aBoolean [

	shouldHighlightChildren := aBoolean 
]

{ #category : 'highlights' }
MiSourceTextHighlighter >> tagHighlight: aTag for: anEntity [

	(self
		addHighlight: MiSourceTextTagHighlight
		interval: (sourceAnchorAdapter intervalForEntity: anEntity))
		color: aTag color
]
