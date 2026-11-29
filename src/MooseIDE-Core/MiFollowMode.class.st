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
MiFollowMode class >> browser: aBrowser actOnEntity: anEntity [
	"Nothing is followed for nil (a bus without entity yet); otherwise the browser always receives a collection"

	| entities |
	anEntity ifNil: [ ^ self ].
	entities := aBrowser entitiesFrom: anEntity.
	(aBrowser canFollowEntity: entities) ifFalse: [ ^ self ].
	^ aBrowser followEntities: entities
]
