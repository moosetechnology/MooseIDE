Class {
	#name : 'BaselineOfMooseIDE',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfMooseIDE',
	#package : 'BaselineOfMooseIDE'
}

{ #category : 'baselines' }
BaselineOfMooseIDE >> baseline: spec [

	<baseline>
	spec for: #common do: [
			self defineDependencies: spec.
			self definePackages: spec.
			self defineGroups: spec.

			spec for: #NoFamix do: [
					self defineMooseDependencies: spec.
					self definePackagesWhenNoFamix: spec ].

			spec postLoadDoIt: #registerCustomTools ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> blocAndToplo: spec [

	spec baseline: 'Bloc' with: [ spec repository: 'github://pharo-graphics/Bloc:v3.0.0/src' ].
	"Toplo v0.11.0 is the version built on Bloc v3.0.0"
	spec baseline: 'Toplo' with: [ spec repository: 'github://pharo-graphics/Toplo:v0.11.0/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> classBlueprint: spec [

	spec
		baseline: 'ClassBlueprint'
		with: [
		spec repository: 'github://moosetechnology/ClassBlueprint/src' ]
]

{ #category : 'accessing' }
BaselineOfMooseIDE >> customProjectAttributes [

	'BaselineOfFamix' asPackageIfAbsent: [ ^ #( #NoFamix ) ].
	^ #( #WithFamix )

]

{ #category : 'packages' }
BaselineOfMooseIDE >> defineArchitecturalRulesPackages: spec [

	spec
		package: 'MooseIDE-ArchitecturalRules' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-ArchitecturalRules-Tests' with: [ spec requires: #( 'MooseIDE-ArchitecturalRules' 'MooseIDE-Roassal' 'MooseIDE-Tests' ) ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> defineDependencies: spec [

	self labelContractor: spec.
	self roassalExporters: spec.
	self hierarchicalVisualizations: spec.
	self pharoAIHierachicalClustering: spec.
	self interactiveNotebook: spec.
	self classBlueprint: spec.
	self blocAndToplo: spec.

	spec for: #WithFamix do: [ self famixQueries: spec ]
]

{ #category : 'groups' }
BaselineOfMooseIDE >> defineGroups: spec [
	"RoassalFrontEnd and BlocFrontEnd (not Roassal and Bloc: Bloc is the name of a dependency) each load one front-end (MiRoassalFrontEnd, MiBlocFrontEnd) and the packages that do not need the other one.
	The drawing code of each front-end, browsers and their tests included, is in its own package (MooseIDE-Roassal, MooseIDE-Bloc), one tag per tool; the models are shared (MooseIDE-<tool>).
	For now BlocFrontEnd still loads MooseIDE-Roassal: the Bloc map tests are subclasses of the Roassal map tests. Roassal itself is loaded anyway (MooseIDE-Core requires RoassalExporters).
	Most test packages need MooseIDE-Tests: they are in RoassalFrontEnd only."

	spec
		group: 'CriticBrowser-Metamodel'
		with:
			#( 'Famix-CriticBrowser-Entities' 'Famix-CriticBrowser-ManualEntities'
			   'Famix-CriticBrowser-Generator' 'Famix-CriticBrowser-Tests' ) ;
		group: 'bulkedit'
		with: #( 'MooseIDE-BulkEditor' );
		group: 'RoassalFrontEnd'
		with: #(
			'MooseIDE-Core'
			'MooseIDE-Visualization'
			'MooseIDE-DeadCode'
			'MooseIDE-DSM'
			'MooseIDE-DistributionMap'
			'MooseIDE-HeatMap'
			'MooseIDE-AttributedText'
			'MooseIDE-Famix'
			'MooseIDE-Meta'
			'MooseIDE-Tagging'
			'MooseIDE-ArchitecturalMap'
			'MooseIDE-CoUsageMap'
			'MooseIDE-Export'
			'MooseIDE-Duplication'
			'MooseIDE-ButterflyMap'
			'MooseIDE-QueriesDashboard'
			'MooseIDE-LayerVisualization'
			'MooseIDE-ClassBlueprint'
			'MooseIDE-Spotter'
			'MooseIDE-Core-Reporter'
			'MooseIDE-Spotter-Tests'
			'MooseIDE-BulkEditor'
			'MooseIDE-Github-Importer'
			'MooseIDE-Github-Importer-Tests'
			'Famix-CriticBrowser-Generator'
			'Famix-CriticBrowser-ManualEntities'
			'Famix-CriticBrowser-Entities'
			'Famix-CriticBrowser-Tests'
			'MooseIDE-CriticBrowser'
			'MooseIDE-NewTools'
			'MooseIDE-QueriesBrowser'
			'MooseIDE-WelcomeBrowser'
			'MooseIDE-ArchitecturalRules'
			'MooseIDE-ButterflyMap-Tests'
			'MooseIDE-DistributionMap-Tests'
			'MooseIDE-Roassal'
			'MooseIDE-Tests'
			'MooseIDE-CriticBrowser-Tests'
			'MooseIDE-DeadCode-Tests'
			'MooseIDE-Tagging-Tests'
			'MooseIDE-CoUsageMap-Tests'
			'MooseIDE-NewTools-Tests'
			'MooseIDE-QueriesBrowser-Tests'
			'MooseIDE-ArchitecturalRules-Tests' );
		group: 'BlocFrontEnd'
		with: #(
			'MooseIDE-Core'
			'MooseIDE-Visualization'
			'MooseIDE-DeadCode'
			'MooseIDE-DSM'
			'MooseIDE-DistributionMap'
			'MooseIDE-HeatMap'
			'MooseIDE-AttributedText'
			'MooseIDE-Famix'
			'MooseIDE-Meta'
			'MooseIDE-Tagging'
			'MooseIDE-ArchitecturalMap'
			'MooseIDE-CoUsageMap'
			'MooseIDE-Export'
			'MooseIDE-Duplication'
			'MooseIDE-ButterflyMap'
			'MooseIDE-QueriesDashboard'
			'MooseIDE-LayerVisualization'
			'MooseIDE-ClassBlueprint'
			'MooseIDE-Spotter'
			'MooseIDE-Core-Reporter'
			'MooseIDE-Spotter-Tests'
			'MooseIDE-BulkEditor'
			'MooseIDE-Github-Importer'
			'MooseIDE-Github-Importer-Tests'
			'Famix-CriticBrowser-Generator'
			'Famix-CriticBrowser-ManualEntities'
			'Famix-CriticBrowser-Entities'
			'Famix-CriticBrowser-Tests'
			'MooseIDE-CriticBrowser'
			'MooseIDE-NewTools'
			'MooseIDE-QueriesBrowser'
			'MooseIDE-WelcomeBrowser'
			'MooseIDE-ArchitecturalRules'
			'MooseIDE-ButterflyMap-Tests'
			'MooseIDE-DistributionMap-Tests'
			'MooseIDE-Visualization-Bloc'
			'MooseIDE-Bloc'
			)
]

{ #category : 'packages' }
BaselineOfMooseIDE >> defineMooseCriticsPackages: spec [

	spec
		package: 'MooseIDE-CriticBrowser' with: [ spec requires: #( 'MooseIDE-Core' 'Famix-CriticBrowser-Entities' ) ];
		package: 'MooseIDE-CriticBrowser-Tests' with: [ spec requires: #( 'MooseIDE-Tests' 'MooseIDE-CriticBrowser' ) ];
		
		package: 'Famix-CriticBrowser-ManualEntities' with: [ spec requires: #( 'FamixQueries' ) ];
		package: 'Famix-CriticBrowser-Entities' with: [ spec requires: #('Famix-CriticBrowser-ManualEntities') ];
		package: 'Famix-CriticBrowser-Generator';
		
		package: 'Famix-CriticBrowser-Tests' with: [ spec requires: 'Famix-CriticBrowser-Entities' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> defineMooseDependencies: spec [

	self famix: spec.
	self famixTagging: spec.
	self famixReplication: spec.
	self famixQueries: spec
]

{ #category : 'packages' }
BaselineOfMooseIDE >> definePackages: spec [

	spec
		package: 'MooseIDE-Core' with: [ spec requires: #( 'LabelContractor' 'RoassalExporters' ) ];
		package: 'MooseIDE-WelcomeBrowser'
		with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-Meta' 'MooseIDE-CoUsageMap' 'MooseIDE-NewTools' 'MooseIDE-QueriesBrowser' ) ];
		package: 'MooseIDE-Roassal' with: [
				spec requires:
						#( 'MooseIDE-Core' 'RoassalExporters' 'MooseIDE-Visualization' 'MooseIDE-NewTools' 'MooseIDE-Tests' 'MooseIDE-ArchitecturalMap'
						   'MooseIDE-ButterflyMap' 'MooseIDE-ClassBlueprint' 'MooseIDE-CoUsageMap' 'MooseIDE-DistributionMap'
						   'MooseIDE-DSM' 'MooseIDE-HeatMap' 'MooseIDE-LayerVisualization' 'MooseIDE-QueriesDashboard' 'MooseIDE-Famix'
						   'MooseIDE-Meta' ) ];
		package: 'MooseIDE-Visualization' with: [ spec requires: #( 'MooseIDE-Core' 'HierarchicalVisualizations' ) ];
		package: 'MooseIDE-Meta' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-Famix' ) ];
		package: 'MooseIDE-ArchitecturalMap' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-Tagging' ) ];
		package: 'MooseIDE-Visualization-Bloc' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-NewTools' 'Bloc' 'Toplo' ) ];
		package: 'MooseIDE-Bloc'
		with: [
			spec requires: #( 'MooseIDE-Visualization-Bloc' 'MooseIDE-ArchitecturalMap' 'MooseIDE-ButterflyMap' 'MooseIDE-Roassal' ) ];
		package: 'MooseIDE-DeadCode' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-DeadCode-Tests' with: [ spec requires: #( 'MooseIDE-DeadCode' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-DSM' with: [ spec requires: #( 'MooseIDE-Core' 'AIHierarchicalClustering' ) ];
		package: 'MooseIDE-DistributionMap' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-Tagging' 'AIHierarchicalClustering' ) ];
		package: 'MooseIDE-DistributionMap-Tests' with: [ spec requires: #( 'MooseIDE-DistributionMap' ) ];
		package: 'MooseIDE-HeatMap' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-Tests' with: [ spec requires: #( 'MooseIDE-Visualization' ) ];
		package: 'MooseIDE-AttributedText';
		package: 'MooseIDE-Famix' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-AttributedText' ) ];
		package: 'MooseIDE-QueriesBrowser' with: [ spec requires: #( 'MooseIDE-Core' 'FamixQueries' ) ];
		package: 'MooseIDE-QueriesBrowser-Tests' with: [ spec requires: #( 'MooseIDE-QueriesBrowser' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-Tagging' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-Tagging-Tests' with: [ spec requires: #( 'MooseIDE-Tagging' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-CoUsageMap' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-NewTools' ) ];
		package: 'MooseIDE-CoUsageMap-Tests' with: [ spec requires: #( 'MooseIDE-CoUsageMap' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-NewTools' with: [ spec requires: #( 'MooseIDE-Meta' 'MooseIDE-Core' 'FamixQueries' ) ];
		package: 'MooseIDE-NewTools-Tests' with: [ spec requires: #( 'MooseIDE-NewTools' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-Export' with: [ spec requires: #( 'MooseIDE-Core' 'InteractiveNotebook' ) ];
		package: 'MooseIDE-Duplication' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-ButterflyMap' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-ButterflyMap-Tests' with: [ spec requires: #( 'MooseIDE-ButterflyMap' 'MooseIDE-Tests' ) ];
		package: 'MooseIDE-QueriesDashboard' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-LayerVisualization' with: [ spec requires: #( 'MooseIDE-Core' 'MooseIDE-QueriesDashboard' ) ];
		package: 'MooseIDE-ClassBlueprint' with: [ spec requires: #( 'MooseIDE-Core' 'ClassBlueprint' ) ];
		package: 'MooseIDE-Spotter';
		package: 'MooseIDE-Core-Reporter' with: [ spec requires: #( 'MooseIDE-Core' ) ];
		package: 'MooseIDE-Spotter-Tests' with: [ spec requires: #( 'MooseIDE-Spotter' ) ];
		package: 'MooseIDE-BulkEditor';
		package: 'MooseIDE-Github-Importer' with: [ spec requires: #( 'MooseIDE-Meta' ) ];
		package: 'MooseIDE-Github-Importer-Tests' with: [ spec requires: #( 'MooseIDE-Github-Importer' ) ].

	self defineMooseCriticsPackages: spec.
	self defineArchitecturalRulesPackages: spec
]

{ #category : 'packages' }
BaselineOfMooseIDE >> definePackagesWhenNoFamix: spec [

	spec
		package: 'MooseIDE-Core' with: [ spec requires: #( 'Famix' 'FamixTagging' ) ];
		package: 'MooseIDE-Tagging' with: [ spec requires: #( 'FamixTagging' ) ];
		package: 'MooseIDE-CoUsageMap' with: [ spec requires: #( 'FamixTagging' ) ];
		package: 'MooseIDE-Duplication' with: [ spec requires: #( 'FamixReplication' ) ];
		
		package: 'Famix-CriticBrowser-Entities' with: [ spec requires: #( 'Famix') ];
		package: 'Famix-CriticBrowser-Generator' with: [ spec requires: 'Famix' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> famix: spec [

	spec
		baseline: 'Famix'
		with: [ 
		spec repository: 'github://moosetechnology/Famix:development/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> famixQueries: spec [

	spec
		baseline: 'FamixQueries'
		with: [ spec repository: 'github://moosetechnology/FamixQueries:development' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> famixReplication: spec [

	spec
		baseline: 'FamixReplication'
		with: [ 
		spec repository: 'github://moosetechnology/FamixReplication' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> famixTagging: spec [

	spec
		baseline: 'FamixTagging'
		with: [
		spec repository: 'github://moosetechnology/FamixTagging:development/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> hierarchicalVisualizations: spec [

	spec baseline: 'HierarchicalVisualizations' with: [
		spec repository:
			'github://moosetechnology/HierarchicalVisualizations:main/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> interactiveNotebook: spec [

	spec
		baseline: 'InteractiveNotebook'
		with: [ 
		spec repository: 'github://moosetechnology/InteractiveNotebook/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> labelContractor: spec [

	spec
		baseline: 'LabelContractor'
		with: [ 
		spec repository: 'github://moosetechnology/LabelContractor/src' ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> microdown: spec [

	spec for: #( #'pharo11.x' #'pharo10.x' ) do: [
		spec
			baseline: 'Microdown'
			with: [
			spec repository: 'github://pillar-markup/Microdown:master/src' ] ].

	spec for: #( #'pharo12.x' ) do: [
		spec
			baseline: 'Microdown'
			with: [
			spec repository: 'github://pillar-markup/Microdown:Pharo12/src' ] ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> pharoAIHierachicalClustering: spec [

	spec
		baseline: 'AIHierarchicalClustering'
		with: [ 
		spec repository: 'github://pharo-ai/hierarchical-clustering/src' ]
]

{ #category : 'actions' }
BaselineOfMooseIDE >> registerCustomTools [

	self registerShortcuts. "MiPlayground could be absent if we load only a group"
	(Smalltalk classNamed: #MiPlaygroundBrowser) ifNotNil: [ :miPlayground | miPlayground register ].

	Smalltalk at: #MooseIDEWelcomeBrowser ifPresent: [ :mooseWelcome | mooseWelcome register ]
]

{ #category : 'actions' }
BaselineOfMooseIDE >> registerShortcuts [

	(Smalltalk classNamed: #MiShortcutsCategory) ifNotNil: [
		:miShortcutsCategory |
		miShortcutsCategory new installAsGlobalCategory ]
]

{ #category : 'dependencies' }
BaselineOfMooseIDE >> roassalExporters: spec [

	spec
		baseline: 'RoassalExporters'
		with: [ 
		spec repository: 'github://pharo-graphics/RoassalExporters:v1.02/src' ]
]
