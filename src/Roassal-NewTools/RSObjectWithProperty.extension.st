Extension { #name : 'RSObjectWithProperty' }

{ #category : '*Roassal-NewTools' }
RSObjectWithProperty class >> exampleCanvas [

	| c |
	c := RSCanvas new.
	c propertyAt: #rick put: #morty.
	^ c properties inspector
]

{ #category : '*Roassal-NewTools' }
RSObjectWithProperty class >> exampleShapeBox [

	| shape |
	shape := RSBox new.
	shape propertyAt: #randy put: #stan.
	^ shape properties inspector
]
