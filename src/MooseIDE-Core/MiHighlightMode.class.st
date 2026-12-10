"
""Highlight"" receiving strategy.
Triggers a highlight action if the browser can receive the current entity.
"
Class {
	#name : 'MiHighlightMode',
	#superclass : 'MiBrowserReceivingMode',
	#category : 'MooseIDE-Core-ReceivingMode',
	#package : 'MooseIDE-Core',
	#tag : 'ReceivingMode'
}

{ #category : 'action' }
MiHighlightMode class >> browser: aBrowser actOnEntities: entities [

	(aBrowser canFollowEntities: entities) ifFalse: [ ^ self ].
	^ aBrowser highlightEntities: entities
]
