"
Shows the source text of an entity, if it has one, with some highlighting of the code (keywords, entities, comments, tags).

Accepted entities: a Moose entity that uses FamixTSourceEntity.
Highlight: none.
Propagate: the entity selected in the source text (by clicking on it), or the displayed entity.
Control+click on an entity in the source text inspects it. The toolbar allows to open the source in an external editor.

Collaborators:
- MiSourceTextModel, my model, keeps the displayed and selected entities, and its renderer (MiSourceTextRenderer) computes the text and its highlights;
- textRenderer, an MiSourceTextSpecRenderer, which displays the text;
- toolbarExternalEditor, an MiSourceTextToolbar, to choose and open an external editor.

Invariants:
- one entity at a time: a new reception replaces the displayed entity.
- #miSelectedEntities is not overridden: it is delegated to my model, which holds the selection.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntities:;
- #editExternally:, #externalEditor.
"
Class {
	#name : 'MiSourceTextBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'textRenderer',
		'toolbarExternalEditor'
	],
	#category : 'MooseIDE-Famix-SourceText',
	#package : 'MooseIDE-Famix',
	#tag : 'SourceText'
}

{ #category : 'accessing' }
MiSourceTextBrowser class >> defaultPreferredExtent [

	^ 600 @ 700
]

{ #category : 'world menu' }
MiSourceTextBrowser class >> isInMooseMenu [

	^ true
]

{ #category : 'world menu' }
MiSourceTextBrowser class >> menuIconName [

	^ #mooseSourceText
]

{ #category : 'world menu' }
MiSourceTextBrowser class >> menuItem [

	^ #SourceTextBrowser
]

{ #category : 'world menu' }
MiSourceTextBrowser class >> menuPriority [

	^ self menuCodeToolsPriority + 1
]

{ #category : 'instance creation' }
MiSourceTextBrowser class >> newModel [

	^ MiSourceTextModel new
]

{ #category : 'instance creation' }
MiSourceTextBrowser class >> open [

	<script>
	^ super open
]

{ #category : 'specs' }
MiSourceTextBrowser class >> title [

	^ 'Source code'
]

{ #category : 'testing' }
MiSourceTextBrowser >> canFollowEntities: entities [
	"I show one entity: anyOne of the received collection"

	^ (self isCollectionOfMooseObjects: entities) and: [
		  (entities isMooseObject and: [ entities isMooseModel ]) not and: [
			  entities isNotEmpty and: [
				  entities anyOne usesFamixTrait: FamixTSourceEntity ] ] ]
]

{ #category : 'ports' }
MiSourceTextBrowser >> defaultInputPort [ 

	^SpActionPort newAction: [ :anEntity |
		self inform: 'selected ' , anEntity name.
		specModel selectedEntity: anEntity ]
]

{ #category : 'layout' }
MiSourceTextBrowser >> defaultLayout [

	^ SpBoxLayout newVertical
		  add: toolbarExternalEditor height: self class toolbarHeight;
		  add: textRenderer expand: true;
		  yourself
]

{ #category : 'actions' }
MiSourceTextBrowser >> editExternally: anExternalTool [
	anExternalTool new open: specModel selectedEntity
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> externalEditor [
	"only for testing"
	^toolbarExternalEditor externalEditor 
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> externalEditor: anObject [
	"only for testing"
	toolbarExternalEditor externalEditor: anObject
]

{ #category : 'actions' }
MiSourceTextBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	toolbarExternalEditor newEntity
]

{ #category : 'initialization' }
MiSourceTextBrowser >> initializePresenters [

	toolbarExternalEditor := self instantiate: MiSourceTextToolbar on: self.

	textRenderer := self instantiate: MiSourceTextSpecRenderer on: specModel renderer
]

{ #category : 'showing' }
MiSourceTextBrowser >> open [

	super open.
	textRenderer withAdapterDo: [ :a |
		a widgetDo: [ :w | w theme: MiSourceTextRendererTheme new ] ]
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> toolbarExternalEditor [
	"only for testing"
	^toolbarExternalEditor
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> toolbarExternalEditor: anObject [
	"only for testing"
	toolbarExternalEditor := anObject
]
