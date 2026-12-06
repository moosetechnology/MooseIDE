"
I check that browsers delegate #miSelectedItem to their model (issue #1692, complement of MiModelSelectionDoesNotFallBackRule): a subclass of MiAbstractBrowser must not override #miSelectedItem, the model keeps the selection (#selectedEntities:, #miSelectedItem, #entitiesForActions).

Collaborators: MiAbstractBrowser, which implements #miSelectedItem as `specModel miSelectedItem`; MiAbstractArchitecturalRule (#isBrowser:); Renraku, which gives me each class.

Invariants: MiAbstractBrowser itself is exempt; I report each Mi*Browser class of a MooseIDE-* package, inheriting from MiAbstractBrowser, that defines #miSelectedItem itself.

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

	^ 'A browser delegates #miSelectedItem to its model (MiAbstractBrowser>>#miSelectedItem). The actions work on the model (#entitiesForActions), so a browser answering something else would be bypassed. Move the logic to the model, which the browser informs of selection changes with #selectedEntities:.'
]

{ #category : 'accessing' }
MiBrowserDelegatesSelectionRule class >> ruleName [

	^ 'MooseIDE browser overrides #miSelectedItem'
]

{ #category : 'manifest' }
MiBrowserDelegatesSelectionRule class >> uniqueIdentifierName [

	^ 'MiBrowserDelegatesSelectionRule'
]

{ #category : 'running' }
MiBrowserDelegatesSelectionRule >> basicCheck: aClass [

	^ (self isBrowser: aClass) and: [ (aClass inheritsFrom: MiAbstractBrowser) and: [ aClass includesSelector: #miSelectedItem ] ]
]
