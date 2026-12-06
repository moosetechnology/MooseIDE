"
a BulkRewriter that comment out the intervals by adding (C type) block comment around it
"
Class {
	#name : 'MiBulkCommentBlockRewriter',
	#superclass : 'MiBulkAbstractRewriter',
	#category : 'MooseIDE-BulkEditor',
	#package : 'MooseIDE-BulkEditor'
}

{ #category : 'actions' }
MiBulkCommentBlockRewriter >> beforeEol: c at: i [
	"Nothing to do before EOL
	Typically, only one of #beforeEol:at: , #afterEol:at: should be defined"

]

{ #category : 'actions' }
MiBulkCommentBlockRewriter >> endOfFile [
	"if last interval finishes at end of file (without end-of-line), must add one new line"

	self isWaitingForEol ifFalse: [ ^ self ].

	stream << OSPlatform current lineEnding.
	self executeNextLineAction
]

{ #category : 'actions' }
MiBulkCommentBlockRewriter >> insideInterval: c [
	"deal with end of block comment inside an interval
	 we don't want the block comment to end here"

	((c = $/) and: [ previousC = $* ])
		ifTrue: [ stream << $_ ].

	super insideInterval: c.

]

{ #category : 'actions' }
MiBulkCommentBlockRewriter >> intervalEnd: c [
	"no super, override to redefine #nextLineDo: . See comment in super-class"

	self insideInterval: c.
	self nextLineDo: [
			stream
				<< ' --- dead code removal --- */';
				<< OSPlatform current lineEnding.
			self getNextInterval ]
]

{ #category : 'actions' }
MiBulkCommentBlockRewriter >> intervalStart: c [

	stream
		<< '/* --- dead code removal ---';
		<< OSPlatform current lineEnding.

	super intervalStart: c
]
