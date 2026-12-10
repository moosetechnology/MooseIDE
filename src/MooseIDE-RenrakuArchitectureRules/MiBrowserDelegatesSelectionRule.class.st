"
I check that browsers delegate #miSelectedEntities to their model (issue #1692, complement of MiModelSelectionDoesNotFallBackRule): a subclass of MiAbstractBrowser must not override #miSelectedEntities, the model keeps the selection (#selectedEntities:, #miSelectedEntities, #entitiesForActions).

Collaborators: MiAbstractBrowser, which implements #miSelectedEntities as `specModel miSelectedEntities`; MiAbstractArchitecturalRule (#isBrowser:); Renraku, which gives me each class.

Invariants: MiAbstractBrowser itself is exempt; I report each Mi*Browser class of a MooseIDE-* package, inheriting from MiAbstractBrowser, that defines #miSelectedEntities itself.

Main API: #basicCheck:.
"
Class {
	#name : 'MiBrowserDelegatesSelectionRule',
	#superclass : 'MiAbstractArchitecturalRule',
	#category : 'MooseIDE-RenrakuArchitectureRules',
	#package : 'MooseIDE-RenrakuArchitectureRules'
}

{ #category : 'accessing' }
MiBrowserDelegatesSelectionRule class >> rationale [

	^ 'A browser delegates #miSelectedEntities to its model (MiAbstractBrowser>>#miSelectedEntities). The actions work on the model (#entitiesForActions), so a browser answering something else would be bypassed. Move the logic to the model, which the browser informs of selection changes with #selectedEntities:.'
]

{ #category : 'accessing' }
MiBrowserDelegatesSelectionRule class >> ruleName [

	^ 'MooseIDE browser overrides #miSelectedEntities'
]

{ #category : 'manifest' }
MiBrowserDelegatesSelectionRule class >> uniqueIdentifierName [

	^ 'MiBrowserDelegatesSelectionRule'
]

{ #category : 'running' }
MiBrowserDelegatesSelectionRule >> basicCheck: aClass [

	^ (self isBrowser: aClass) and: [ (aClass inheritsFrom: MiAbstractBrowser) and: [ aClass includesSelector: #miSelectedEntities ] ]
]
