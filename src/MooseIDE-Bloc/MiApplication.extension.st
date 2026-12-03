Extension { #name : 'MiApplication' }

{ #category : '*MooseIDE-Bloc' }
MiApplication class >> blocFrontEnd [
	"Use browsers of the Bloc front-end (MiBlocFrontEnd) from now on, in the Moose menu and when a browser is opened by its name"

	<script>
	self current frontEnd: MiBlocFrontEnd new
]
