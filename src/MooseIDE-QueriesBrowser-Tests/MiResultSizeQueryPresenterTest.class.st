Class {
	#name : 'MiResultSizeQueryPresenterTest',
	#superclass : 'MiQueryConfiguratorPresenterTest',
	#instVars : [
		'innerQuery'
	],
	#category : 'MooseIDE-QueriesBrowser-Tests-Queries Configuration',
	#package : 'MooseIDE-QueriesBrowser-Tests',
	#tag : 'Queries Configuration'
}

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> assertSubpresentersAreConfigured [

	self
		assert: self subqueriesDropList selectedItem query
		equals: innerQuery
]

{ #category : 'running' }
MiResultSizeQueryPresenterTest >> classToTest [

	^ MiResultSizeQueryPresenter
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> configureInnerQuery [

	| rootQuery |
	rootQuery := FQRootQuery new
		             input: helper classesAndMethods;
		             yourself.
	innerQuery := (FQNavigationQuery defaultForParent: rootQuery)
		              resetAndChangeDirection: FQIncomingNavigation;
		              association: FamixStInvocation;
		              yourself.
	queriesListPresenter addNewFirstLevelQuery.
	queriesListPresenter queryItemsPresenters last configureFor:
		innerQuery.
	^ innerQuery
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> createNewQuery [

	self configureInnerQuery.
	^ FQResultSizeQuery
		  innerQuery: innerQuery
		  comparator: #>
		  valueToCompare: 2
]

{ #category : 'running' }
MiResultSizeQueryPresenterTest >> queryClass [

	^ FQResultSizeQuery
]

{ #category : 'running' }
MiResultSizeQueryPresenterTest >> resetPresenterWithEntities: aMooseGroup [

	| builder superPresenter |
	browser followEntities: aMooseGroup.
	queriesListPresenter
		addNewFirstLevelQuery;
		addNewFirstLevelQuery.
	queriesListPresenter componentList items first configureFor:
		self configureInnerQuery.
	superPresenter := queriesListPresenter componentList items last.
	superPresenter queryTypesDropList selectItem: self queryClass.
	presenter := superPresenter queryConfiguratorPresenter
]

{ #category : 'accessing-subpresenters' }
MiResultSizeQueryPresenterTest >> subqueriesDropList [

	^ presenter presenterAt: #subqueriesDropList
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> testImpossibleQueryInitialization [

	self assert: true
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> testPresenters [

	self
		assert: self subqueriesDropList class
		identicalTo: SpDropListPresenter
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> testPresentersOnImpossibleQuery [

	"this presenter will not have the impossible query presenter as it only have a droplist to select other queries"

	self assert: true
]

{ #category : 'tests' }
MiResultSizeQueryPresenterTest >> testQueryValidity [

	self configureInnerQuery.
	queriesListPresenter componentList items first configureFor:
		innerQuery.
	queriesListPresenter updateComponentList.

	self deny: presenter query isValid.

	self subqueriesDropList selectIndex: 1.
	self assert:
		(presenter query innerQuery hasSameParametersAs: innerQuery).
	self deny: presenter query isValid.

	(presenter presenterAt: #comparatorDropList) selectIndex: 1.
	self deny: presenter query isValid.

	(presenter presenterAt: #valueInputField) number: 2.
	(Delay forSeconds: 1) wait.
	self assert: presenter query isValid
]
