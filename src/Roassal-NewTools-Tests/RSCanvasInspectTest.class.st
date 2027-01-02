"
I test a canvas opened in the inspector of NewTools
"
Class {
	#name : 'RSCanvasInspectTest',
	#superclass : 'RSTest',
	#category : 'Roassal-NewTools-Tests',
	#package : 'Roassal-NewTools-Tests'
}

{ #category : 'tests' }
RSCanvasInspectTest >> testCanvasInspect [

	| c window |
	c := RSCanvas new.
	c add: (RSBox model: 1).
	window := c inspect.
	window class = RSCanvas
		ifTrue: [ c morph window delete ]
		ifFalse: [ window delete ].
	self assert: (c hasInteraction: RSSelectionPresentationInteraction)
]
