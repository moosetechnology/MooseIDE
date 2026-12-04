Class {
	#name : 'MooseAbstractMenuCommandTest',
	#superclass : 'MiAbstractApplicationTest',
	#category : 'MooseIDE-Tests-Menubar',
	#package : 'MooseIDE-Tests',
	#tag : 'Menubar'
}

{ #category : 'tests' }
MooseAbstractMenuCommandTest >> testMenuCommandOn [

	| builder |
	builder := PragmaMenuBuilder new.
	self assert: builder itemList equals: nil.

	MooseAbstractMenuCommand menuCommandOn: builder.

	self assert: builder itemList isCollection.
	self denyEmpty: builder itemList
]
