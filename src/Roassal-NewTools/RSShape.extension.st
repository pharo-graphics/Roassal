Extension { #name : 'RSShape' }

{ #category : '*Roassal-NewTools' }
RSShape class >> exampleBox [

	| box |
	box := RSBox new.
	^ box inspector
]

{ #category : '*Roassal-NewTools' }
RSShape class >> exampleLabel [

	| lb |
	lb := RSLabel text: 'Roassal'.
	^ lb inspector
]

{ #category : '*Roassal-NewTools' }
RSShape class >> exampleLine [

	| l |
	l := RSLine new controlPoints: {10@10. 20@20}.
	^ l inspector
]
