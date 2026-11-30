Extension { #name : 'MiLogsBrowser' }

{ #category : '*MooseIDE-Tests' }
MiLogsBrowser class >> openForTests: aTestApplication [

	^ (self newApplication: aTestApplication model: self newModel)
		  followBuses: aTestApplication buses;
		  open;
		  updateToolbars;
		  yourself
]
