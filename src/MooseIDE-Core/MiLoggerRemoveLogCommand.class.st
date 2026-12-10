Class {
	#name : 'MiLoggerRemoveLogCommand',
	#superclass : 'MiCommand',
	#category : 'MooseIDE-Core-Command',
	#package : 'MooseIDE-Core',
	#tag : 'Command'
}

{ #category : 'default' }
MiLoggerRemoveLogCommand class >> defaultIconName [

	^ #smallDelete
]

{ #category : 'default' }
MiLoggerRemoveLogCommand class >> defaultName [

	^ 'Remove selected log'
]

{ #category : 'testing' }
MiLoggerRemoveLogCommand >> canBeExecuted [

	^ self context miSelectedEntities isNotNil
]

{ #category : 'executing' }
MiLoggerRemoveLogCommand >> execute [

	^ self context removeSelectedLogs
]
