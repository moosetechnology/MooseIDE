"
A MiLoggerTest is a test class for testing the behavior of MiLogger
"
Class {
	#name : 'MiLoggerTest',
	#superclass : 'MiAbstractApplicationTest',
	#instVars : [
		'logger'
	],
	#category : 'MooseIDE-Tests-Application',
	#package : 'MooseIDE-Tests',
	#tag : 'Application'
}

{ #category : 'running' }
MiLoggerTest >> setUp [

	super setUp.
	logger := MiLogger new
]

{ #category : 'tests' }
MiLoggerTest >> testClean [
	| logs |
	logs := logger logs.
	self assertEmpty: logs.
	
	logger newLogFor: MooseEntity new.
	self denyEmpty: logger logs.
	
	logger clean.
	self assertEmpty: logger logs.
	self assert: logger logs identicalTo: logs
]

{ #category : 'tests' }
MiLoggerTest >> testMostRecentEntities [
	| entity |
	self assert: logger mostRecentEntities equals: nil.
	entity := MooseEntity new.
	logger newLogFor: entity.
	self assert: logger mostRecentEntities equals: entity
]

{ #category : 'tests' }
MiLoggerTest >> testMostRecentLog [
	| log |
	self assert: logger mostRecentLog equals: nil.
	log := logger newLogFor: MooseEntity new.
	self assert: logger mostRecentLog equals: log
]

{ #category : 'tests' }
MiLoggerTest >> testNewLogFor [
	| entity group firstLog secondLog thirdLog |
	entity := MooseEntity new.

	"Logging an entity --> log creation"
	firstLog := logger newLogFor: entity.
	self assert: firstLog class equals: MiSelectedEntitiesLog.
	self assert: firstLog entities equals: entity.
	self assertCollection: logger logs hasSameElements: {firstLog}.

	"Logging the same entity --> returning the previous log"
	secondLog := logger newLogFor: entity.
	self assert: secondLog equals: firstLog.
	self assertCollection: logger logs hasSameElements: {firstLog}.

	"Logging another entity --> new log"
	group := MooseGroup new.
	thirdLog := logger newLogFor: group.
	self assert: thirdLog class equals: MiSelectedEntitiesLog.
	self assert: thirdLog entities equals: group.
	self
		assertCollection: logger logs
		hasSameElements:
			{firstLog.
			thirdLog}
]

{ #category : 'tests' }
MiLoggerTest >> testRemoveLog [
	| firstLog secondLog |
	firstLog := logger newLogFor: MooseEntity new.
	secondLog := logger newLogFor: MooseGroup new.

	"Remove logs"
	logger removeLog: {secondLog}.
	self assertCollection: logger logs hasSameElements: {firstLog}
]
