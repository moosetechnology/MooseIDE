Extension { #name : 'MiApplication' }

{ #category : '*MooseIDE-Roassal' }
MiApplication class >> useRoassalFrontEnd [
	"Open the browsers of the Roassal front-end (MiRoassalFrontEnd) from now on, in the Moose menu and when a browser is opened by its name"

	<script>
	self current frontEnd: MiRoassalFrontEnd new
]
