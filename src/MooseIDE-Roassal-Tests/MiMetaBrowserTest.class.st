"
I test MiMetaBrowser. Besides the opening tests inherited from MiAbstractBrowserTest, I check that the browser does not overwrite the properties slot Spec uses (issue #1704).
"
Class {
	#name : 'MiMetaBrowserTest',
	#superclass : 'MiAbstractBrowserTest',
	#category : 'MooseIDE-Roassal-Tests-MetaBrowser',
	#package : 'MooseIDE-Roassal-Tests',
	#tag : 'MetaBrowser'
}

{ #category : 'running' }
MiMetaBrowserTest >> browserClass [

	^ MiMetaBrowser
]

{ #category : 'tests' }
MiMetaBrowserTest >> testSpecPropertiesAreKept [
	"Spec keeps its own dictionary in the properties slot: the browser must not put a presenter there (#1704). Spec reads it when opening a window, in #hasInitialPosition"

	self deny: (browser properties isKindOf: SpAbstractPresenter).
	browser hasInitialPosition
]
