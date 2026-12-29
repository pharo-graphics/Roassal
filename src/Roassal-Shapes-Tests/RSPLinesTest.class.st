Class {
	#name : 'RSPLinesTest',
	#superclass : 'ParametrizedTestCase',
	#instVars : [
		'shapeClass',
		'canvas'
	],
	#category : 'Roassal-Shapes-Tests',
	#package : 'Roassal-Shapes-Tests'
}

{ #category : 'building suites' }
RSPLinesTest class >> testParameters [
	| m classesToConsider |
	m := ParametrizedTestMatrix new.
	classesToConsider := RSAbstractLine allSubclasses select: [ :c | c isAbstract not ].
	classesToConsider do: [ :cls |
		m addCase: { (#shapeClass -> cls) }
	].
	^ m
]

{ #category : 'running' }
RSPLinesTest >> setUp [
	super setUp.
	canvas := RSCanvas new
]

{ #category : 'accessing' }
RSPLinesTest >> shapeClass [
	^ shapeClass
]

{ #category : 'accessing' }
RSPLinesTest >> shapeClass: aClass [
	"It is expected to have a subclass of RSAbstractLine"
	shapeClass := aClass
]

{ #category : 'tests' }
RSPLinesTest >> testCopyKeepsPointsOfOriginal [
	| line |
	line := self shapeClass new startPoint: 0@0; endPoint: 15@15; yourself.
	line copy from: 40@40; to: 60@60.
	self assert: line startPoint equals: 0@0.
	self assert: line endPoint equals: 15@15
]

{ #category : 'tests' }
RSPLinesTest >> testDraw [

	canvas addShape: (self shapeClass new
		strokeColor: Color red;
		width: 2).
	canvas createMorph drawOnMockCanvas
]

{ #category : 'tests' }
RSPLinesTest >> testDrawMarkers [
	| line marker |
	marker := RSPolygon new
		points: { -10@0. 0@ -10. 10@0 };
		color: Color black;
		size: 10.
	line := self shapeClass new
		startPoint: 50@50;
		endPoint: 250@50.
	line markerStart: marker.
	canvas addShape: line.
	canvas createMorph drawOnMockCanvas
]

{ #category : 'tests' }
RSPLinesTest >> testPosition [
	"This test is related to RSTPositionable"
	| line position delta newPos |
	line := self shapeClass new.
	delta := 20.
	newPos := -100@ -100.
	position := line position.
	line translateBy: delta.
	self assert: line position equals: position + delta.

	line translateTo: newPos.
	self assert: line position closeTo: newPos
]

{ #category : 'tests' }
RSPLinesTest >> testRectangleBetweenTwoPoints [
	| line expected |
	line := self shapeClass new from: 0@0; to: 15@15; yourself.
	expected := self shapeClass new startPoint: 0@0; endPoint: 15@15; yourself.
	self assert: line encompassingRectangle equals: expected encompassingRectangle.
	self assert: line startPoint equals: 0@0.
	self assert: line endPoint equals: 15@15
]

{ #category : 'tests' }
RSPLinesTest >> testUpdateKeepsTranslationBetweenTwoPoints [
	| line |
	line := self shapeClass new from: 0@0; to: 15@15; yourself.
	line translateBy: 10@20.
	line update.
	self assert: line startPoint closeTo: 10@20.
	self assert: line endPoint closeTo: 25@35
]
