Extension { #name : 'FamixTSourceEntity' }

{ #category : '*MooseIDE-Famix' }
FamixTSourceEntity >> inspectionSource: aBuilder [

	<inspectorPresentationOrder: 3 title: 'SourceText'>

	| renderer rendererView |
	renderer := MiSourceTextRenderer new.

	rendererView := aBuilder instantiate: MiSourceTextSpecRenderer on: renderer.

	renderer renderTextFor: self.
	^ rendererView
]

{ #category : '*MooseIDE-Famix' }
FamixTSourceEntity >> sourceCodeBoundingEntity [

	^self
]
