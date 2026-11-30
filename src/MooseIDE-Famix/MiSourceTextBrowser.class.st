"
Shows the source text of an entity, if it has one, with some highlighting of the code (keywords, entities, comments, tags).

Accepted entities: a Moose entity that uses FamixTSourceEntity.
Highlight: none.
Propagate: the entity selected in the source text (by clicking on it), or the displayed entity.
Control+click on an entity in the source text inspects it. The toolbar allows to open the source in an external editor.

Collaborators:
- MiSourceTextModel, my model, keeps the displayed and selected entities, and its renderer (MiSourceTextRenderer) computes the text and its highlights;
- textRenderer, an MiSourceTextSpecRenderer, which displays the text;
- toolBarExternalEditor, an MiSourceTextToolBar, to choose and open an external editor.

Invariants:
- one entity at a time: a new reception replaces the displayed entity.

Main API:
- class side: #open, #newModel;
- #followEntities:, #canFollowEntity:, #miSelectedItem;
- #editExternally:, #externalEditor.
"
Class {
	#name : 'MiSourceTextBrowser',
	#superclass : 'MiAbstractBrowser',
	#instVars : [
		'toolBarExternalEditor',
		'textRenderer'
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
MiSourceTextBrowser class >> menuCommandOn: aBuilder [

	<worldMenu>
	<miBrowsersMenu>
	^ self buildMenuItemIn: aBuilder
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
MiSourceTextBrowser >> canFollowEntity: someEntities [
	"I show one entity: anyOne of the received collection"

	^ someEntities isMooseObject and: [
		  someEntities isMooseModel not and: [
			  someEntities asMooseGroup
				  ifEmpty: [ false ]
				  ifNotEmpty: [ :group | [ :entity | entity usesFamixTrait: FamixTSourceEntity ] value: group anyOne ] ] ]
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
		  add: toolBarExternalEditor height: self class toolbarHeight;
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
	^toolBarExternalEditor externalEditor 
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> externalEditor: anObject [
	"only for testing"
	toolBarExternalEditor externalEditor: anObject
]

{ #category : 'actions' }
MiSourceTextBrowser >> followEntities: aCollection [

	super followEntities: aCollection.
	toolBarExternalEditor newEntity
]

{ #category : 'initialization' }
MiSourceTextBrowser >> initializePresenters [

	toolBarExternalEditor := self instantiate: MiSourceTextToolBar on: self.

	textRenderer := self instantiate: MiSourceTextSpecRenderer on: specModel renderer
]

{ #category : 'accessing' }
MiSourceTextBrowser >> miSelectedItem [

	^ specModel selectedEntity
]

{ #category : 'showing' }
MiSourceTextBrowser >> open [

	super open.
	textRenderer withAdapterDo: [ :a |
		a widgetDo: [ :w | w theme: MiSourceTextRendererTheme new ] ]
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> toolBarExternalEditor [
	"only for testing"
	^toolBarExternalEditor
]

{ #category : 'private - testing' }
MiSourceTextBrowser >> toolBarExternalEditor: anObject [
	"only for testing"
	toolBarExternalEditor := anObject
]
