Class {
	#name : 'RSOSMTest',
	#superclass : 'RSTest',
	#category : 'Roassal-OpenStreetMap',
	#package : 'Roassal-OpenStreetMap'
}

{ #category : 'tests' }
RSOSMTest >> testEncompassingRectangleCoversAllWorldCoordinates [
	| b canvas osm cities |
	b := RSOSMBuilder new.
	b build.
	canvas := b canvas.
	osm := canvas shapes first.
	cities := {
		30.0444 @ 31.2357.
		-34.6037 @ -58.3816.
		-17.4139 @ -66.1653.
		51.50722 @ -0.12750.
		40.7127 @ -74.0059.
		48.8567 @ 2.3508.
		35.6894 @ 139.6917.
		85.0 @ 179.9.
		-85.0 @ -179.9 }.
	cities do: [ :latLong |
		| entries |
		b latLong: latLong.
		entries := canvas shapeCollection entriesAtRectangle: canvas visibleRectangle.
		self assert: (entries includes: osm) ]
]

{ #category : 'tests' }
RSOSMTest >> testOpen [
	| b window |
	b := RSOSMBuilder new.
	window := b open.
	self assert: window isDisplayed.
	window delete.
]

{ #category : 'tests' }
RSOSMTest >> testRender [
	| b |
	b := RSOSMBuilder new.
	b build.
	b canvas createMorph drawOnMockCanvas
]

{ #category : 'tests' }
RSOSMTest >> testStartEnd [
	| osm canvas |
	osm := RSOSMShape new.
	canvas := RSCanvas new.
	canvas addShape: osm.
	canvas extent: 500@500.
	canvas camera scale: 1.
	osm updateOsmZoomLevel.

	self assert: osm start equals: 63@63
]
