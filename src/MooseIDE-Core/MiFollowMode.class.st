"
""Follow"" receiving strategy.
Triggers a follow action if the browser can receive the current entity.
"
Class {
	#name : 'MiFollowMode',
	#superclass : 'MiBrowserReceivingMode',
	#category : 'MooseIDE-Core-ReceivingMode',
	#package : 'MooseIDE-Core',
	#tag : 'ReceivingMode'
}

{ #category : 'action' }
MiFollowMode class >> browser: aBrowser actOnEntities: entities [
	"Nothing is followed for nil (a bus without entities yet); otherwise the buses carry collections of entities"

	entities ifNil: [ ^ self ].
	(aBrowser canFollowEntities: entities) ifFalse: [ ^ self ].
	^ aBrowser followEntities: entities
]
