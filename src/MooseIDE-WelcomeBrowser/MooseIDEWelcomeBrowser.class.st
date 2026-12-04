"
A welcome browser for the Moose environment.
See superclass for more implementation details
"
Class {
	#name : 'MooseIDEWelcomeBrowser',
	#superclass : 'StWelcomeBrowser',
	#category : 'MooseIDE-WelcomeBrowser',
	#package : 'MooseIDE-WelcomeBrowser'
}

{ #category : 'instance creation' }
MooseIDEWelcomeBrowser class >> closePharoWelcomeThenOpen [

	self superclass allInstancesDo: [ :browser |
		browser withWindowDo: #close ].
	self openForRelease
]

{ #category : 'accessing' }
MooseIDEWelcomeBrowser class >> logo [

	^ Form fromBinaryStream:
		  MooseConfiguration mooseLogoContents base64Decoded readStream
]

{ #category : 'world menu' }
MooseIDEWelcomeBrowser class >> menuCommandOn: aBuilder [
	<worldMenu>

	(aBuilder item: #'Welcome to Moose')
		parent: #Help;
		order: 1;
		action: [ self open ];
		icon: ((self iconNamed: #mooseIcon) scaledToSize: (16@16) scaledByDisplayScaleFactor);
		help: 'Welcome window for Moose';
		withSeparatorAfter 
]

{ #category : 'instance creation' }
MooseIDEWelcomeBrowser class >> open [

	<script>
	self new open
]

{ #category : 'instance creation' }
MooseIDEWelcomeBrowser class >> openForRelease [
	<script>
	| window |
	
	window := self new open.
	"HACK: reset extent and position because it seems to not being taken 
	 into account before opening. Using directly the morphic widget, as we 
	 know we are still in morphic world."
	window withAdapterDo: [ :anAdapter | 
		anAdapter widget
			position: (((self environment classNamed: #OSWorldRenderer) defaultExtent - self windowExtent) / 2) asIntegerPoint;
			extent: self windowExtent ]
]

{ #category : 'finalization' }
MooseIDEWelcomeBrowser class >> register [
	"Add ourselves to registry. See [Smalltalk tools]" 
	<script>

	self registerToolsOn: Smalltalk tools
]

{ #category : 'finalization' }
MooseIDEWelcomeBrowser class >> registerToolsOn: registry [
	"Add ourselves to registry. See [Smalltalk tools]" 

	registry register: self as: #mooseWelcome

]

{ #category : 'accessing - labels' }
MooseIDEWelcomeBrowser >> expressionOfBrowserNamed: aString [
	"Code answering the browser of the front-end of the application named aString: the maps depend on the front-end (Roassal or Bloc)"

	^ '(MiApplication current frontEnd browserNamed: {1})' format: { aString printString }
]

{ #category : 'accessing - labels' }
MooseIDEWelcomeBrowser >> mainToolsContent [

	^ '# Main Moose tools

Some suggestions on what you can do with Moose.
				
### Starting

First, use the  model browser to create or load an internal model of a system: 
```pharoeval
{1} open
```
You will need to ''Propagate'' this model to other tools.
Then, you can inspect the content of your model: 
```pharoeval
{2} open
```
Keep an eye on opened tools with the Overview browser: 
```pharoeval
{3} open
```

### Manipulating

You can select specific entities in a model with the Query browser: 
```pharoeval
{4} open
```
You can also annotate entities with the Tag browser: 
```pharoeval
{5} open
```

### Visualization

There are various visualizations available on different kind of entities:
Architectural browser: 
```pharoeval
{6} open
```
CoUsage map browser: 
```pharoeval
{7} open
```' format: (({
			   MiModelsBrowser.
			   MiInspectorBrowser.
			   MiOverviewPresenter.
			   MiQueriesBrowser.
			   MiTagBrowser } collect: #name) , {
			   self expressionOfBrowserNamed: 'Architectural map'.
			   self expressionOfBrowserNamed: 'Co Usage Map' })
]

{ #category : 'accessing - labels' }
MooseIDEWelcomeBrowser >> mainToolsLabel [

	^ 'Main tools'
]

{ #category : 'private' }
MooseIDEWelcomeBrowser >> topics [

	^ {
		  (self
			   newTopicTitle: self welcomeLabel
			   contents: self welcomeContent).
		  (self
			   newTopicTitle: self mainToolsLabel
			   contents: self mainToolsContent) }
]

{ #category : 'accessing - contents' }
MooseIDEWelcomeBrowser >> welcomeContent [

	| version |
	version := MooseVersion current.

	^ '
# Welcome to Moose  {1}
 
![Moose logo](pharo:///{2}/logo)

Moose is a platform for software analysis.

It allows to represent software system in a model, to query, manipulate, transform, visualize this model.

Moose is based on Pharo and it''s open source under BSD/MIT.

For more information, please visit online documentation: [modularmoose.org](https://modularmoose.org/).

Version {3}. Commit: [{4}](https://github.com/moosetechnology/Moose/commit/{5})'
		  format: {
				  version major.
				  self class name.
				  version versionNumber.
				  (version commitHash first: 7).
				  version commitHash }
]

{ #category : 'accessing - labels' }
MooseIDEWelcomeBrowser >> welcomeLabel [

	^ 'Welcome to Moose ' , MooseVersion current major
]
