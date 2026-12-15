"
I test the tree of the Bloc architectural map (`MiBlArchiTreeBuilder`): its roots, the children of the nodes, the dependencies between entities, and the dependencies lifted to the visible nodes.

## Collaborators & Context
- `MiBlAbstractArchitecturalMapTest`: the fixture (package1 holding Class1, package2 holding Class2 and Class3, Class1 inheriting from both) and `#tree`.
- `MiBlNode` (`#visibleNode`, `#isExpanded:`), `MiBlDependency`.

## Assumptions & Invariants
- `#tree` builds a new tree on each send, all nodes collapsed: expand the nodes of the tree kept in a variable.

## Main API
- `#pairsOf:` dependencies: their (source entity -> target entity) pairs, as a set.
"
Class {
	#name : 'MiBlArchitecturalMapTreeTest',
	#superclass : 'MiBlAbstractArchitecturalMapTest',
	#category : 'MooseIDE-Bloc-Tests-ArchitecturalMap',
	#package : 'MooseIDE-Bloc-Tests',
	#tag : 'ArchitecturalMap'
}

{ #category : 'running' }
MiBlArchitecturalMapTreeTest >> pairsOf: aCollectionOfDependencies [

	^ aCollectionOfDependencies collect: [ :each | each source entity -> each target entity ] as: Set
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testChildren [

	| roots |
	roots := self tree roots.
	self assert: (roots first children collect: #entity as: Array) equals: { class1 }.
	self assert: (roots second children collect: #entity as: Array) equals: {
			class2.
			class3 }.
	roots second children do: [ :each | self assert: each parent equals: roots second ]
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testDependencies [
	"Between entities: the inheritances, from the subclass to the superclass"

	self assert: (self pairsOf: self tree dependencies) equals: {
			(class1 -> class2).
			(class1 -> class3) } asSet
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testNoTagNodeWithoutTags [

	self tree roots do: [ :each | self deny: each isTag ]
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testNodeKinds [
	"The packages and classes of the fixture are entity nodes"

	| roots |
	roots := self tree roots.
	roots do: [ :each | self assert: each class equals: MiBlArchiEntityNode ].
	roots second children do: [ :each |
		self assert: each class equals: MiBlArchiEntityNode.
		self deny: each isTag ]
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testRoots [

	self assert: (self tree roots collect: #entity as: Array) equals: {
			package1.
			package2 }
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testTagNode [
	"A shown tag is a root, before the entities, with its name and color"

	| tag tagNode |
	tag := self tagNamed: 'core' color: Color red on: class2.
	tagNode := (self treeWithTags: { tag }) roots first.
	self assert: tagNode class identicalTo: MiBlArchiTagNode.
	self assert: tagNode isTag.
	self assert: tagNode entity identicalTo: tag.
	self assert: tagNode name equals: 'core'.
	self assert: tagNode color equals: Color red.
	self assert: tagNode parent isNil
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testTaggedEntityIsUnderItsTag [
	"A tagged entity is shown once: under its tag, labelled with its owner, and no longer under its package"

	| tree tagNode package2Node |
	tree := self treeWithTags: { (self tagNamed: 'core' color: Color red on: class2) }.
	tagNode := tree roots first.
	package2Node := tree roots detect: [ :each | each entity == package2 ].
	self assert: (tagNode children collect: #entity as: Array) equals: { class2 }.
	self assert: tagNode children first class identicalTo: MiBlArchiEntityNode.
	self assert: tagNode children first name equals: 'package2.Class2'.
	self assert: tagNode children first parent identicalTo: tagNode.
	self assert: (package2Node children collect: #entity as: Array) equals: { class3 }
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testVisibleDependenciesCollapsed [
	"Collapsed packages stand for their classes: one dependency with both inheritances"

	| visible |
	visible := self tree visibleDependencies.
	self assert: (self pairsOf: visible) equals: { (package1 -> package2) } asSet.
	self assert: visible first associations size equals: 2
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testVisibleDependenciesExpanded [

	| tree |
	tree := self tree.
	tree roots do: [ :each | each isExpanded: true ].
	self assert: (self pairsOf: tree visibleDependencies) equals: {
			(class1 -> class2).
			(class1 -> class3) } asSet
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testVisibleDependenciesToTag [
	"Collapsed, the tag stands for its tagged entity: class1 -> class2 becomes package1 -> tag"

	| tag tree |
	tag := self tagNamed: 'core' color: Color red on: class2.
	tree := self treeWithTags: { tag }.
	self assert: (self pairsOf: tree visibleDependencies) equals: {
			(package1 -> tag).
			(package1 -> package2) } asSet
]

{ #category : 'tests' }
MiBlArchitecturalMapTreeTest >> testVisibleNode [

	| tree classNode |
	tree := self tree.
	classNode := tree roots first children first.
	self assert: classNode visibleNode identicalTo: tree roots first.
	tree roots first isExpanded: true.
	self assert: classNode visibleNode identicalTo: classNode
]
