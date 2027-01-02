Extension { #name : 'RSCamera' }

{ #category : '*Roassal-NewTools' }
RSCamera class >> example [

	| camera canvas |
	camera := self new.
	camera position: 100@100.
	canvas := RSCanvas new.
	camera canvas: canvas.
	canvas camera: camera.
	^ camera inspector
]
