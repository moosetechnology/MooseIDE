Class {
	#name : 'MiModelReportRegressionTest',
	#superclass : 'TestCase',
	#category : 'MooseIDE-Tests',
	#package : 'MooseIDE-Tests'
}
{ #category : 'helpers' }
MiModelReportRegressionTest >> reportFor: model [
	| reporter stream |
	reporter := MiModelReportModel new.
	reporter initializeSettings.
	stream := String new writeStream.
	reporter instVarNamed: 'mooseModel' put: model.
	reporter instVarNamed: 'report' put: stream.
	reporter document.
	^ stream contents
]
{ #category : 'tests' }
MiModelReportRegressionTest >> testNonOOModel [
	| model text |
	model := MooseModel new name: 'Catalog'; yourself.
	model add: MooseEntity new.
	text := self reportFor: model.
	self assert: (text includesSubstring: 'Number of entities: 1').
	self deny: (text includesSubstring: 'Mean number of classes').
	self deny: (text includesSubstring: '## Classes')
]
{ #category : 'tests' }
MiModelReportRegressionTest >> testEmptyModel [
	self assert: ((self reportFor: (MooseModel new name: 'Empty'; yourself)) includesSubstring: 'Number of entities: 0')
]
{ #category : 'tests' }
MiModelReportRegressionTest >> testClassesWithoutPackages [
	| model text |
	model := FamixStModel new name: 'Classes'; yourself.
	model newClassNamed: 'Example'.
	text := self reportFor: model.
	self assert: (text includesSubstring: '## Classes').
	self deny: (text includesSubstring: 'Mean number of classes')
]
{ #category : 'tests' }
MiModelReportRegressionTest >> testPackageStatistics [
	| model package text |
	model := FamixStModel new name: 'OO'; yourself.
	package := model newPackageNamed: 'ExamplePackage'.
	(model newClassNamed: 'Example') parentPackage: package.
	text := self reportFor: model.
	self assert: (text includesSubstring: 'Number of Packages: 1').
	self assert: (text includesSubstring: 'Mean number of classes: 1.0')
]
