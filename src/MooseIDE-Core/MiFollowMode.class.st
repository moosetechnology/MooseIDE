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
MiFollowMode class >> browser: aBrowser actOnEntity: aCollection [
	"Nothing is followed for nil (a bus without entities yet); otherwise the buses carry collections of entities"

	aCollection ifNil: [ ^ self ].
	(aBrowser canFollowEntity: aCollection) ifFalse: [ ^ self ].
	^ aBrowser followEntities: aCollection
]
