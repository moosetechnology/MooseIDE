Class {
	#name : 'MiCoMenuManagerTest',
	#superclass : 'MiCoUsageAbstractTest',
	#category : 'MooseIDE-Roassal-Tests-CoUsageMap',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'CoUsageMap'
}

{ #category : 'tests' }
MiCoMenuManagerTest >> testOpenMenu [

	| attribute method |
	attribute := self specModel getInnerBoxNamed: #att3.
	method := self specModel containerBoxNamed: #method3.
	builder menuManager createMenu: MenuMorph new onBox: attribute.
	builder menuManager createMenu: MenuMorph new onBox: method.
	builder menuManager
		createGlobalMenuOn: MenuMorph new;
		createMenu: MenuMorph new onShape: builder canvas
]
