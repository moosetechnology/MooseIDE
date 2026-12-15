Class {
	#name : 'MiButterflyExpandCollapseNodeMenuItem',
	#superclass : 'MiButterflyNodeMenuItem',
	#category : 'MooseIDE-Roassal-ButterflyMap',
	#package : 'MooseIDE-Roassal',
	#tag : 'ButterflyMap'
}

{ #category : 'testing' }
MiButterflyExpandCollapseNodeMenuItem >> canBeExecuted [
	^ shape model children isNotEmpty
]

{ #category : 'accessing' }
MiButterflyExpandCollapseNodeMenuItem >> label [
	^ shape model isExpanded
		ifTrue: [ 'Collapse' ]
		ifFalse: [ 'Expand' ]
]

{ #category : 'accessing' }
MiButterflyExpandCollapseNodeMenuItem >> order [
	^ 0
]

{ #category : 'accessing' }
MiButterflyExpandCollapseNodeMenuItem >> selector [
	^ #expandCollapse
]

{ #category : 'accessing' }
MiButterflyExpandCollapseNodeMenuItem >> target [
	^ shape model
]
