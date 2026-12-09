"
I pack the hierarchies of a canvas so that they fill it, and pack them again each time the canvas is resized, for example when its window is.

A hierarchy is a tree of connected shapes, laid out beforehand, for example with `RSTreeLayout`; I move each one as a whole and never change the positions inside it. A shape with no line is a hierarchy of its own. On each resize, my `RSRectanglePackLayout` places the hierarchies to fill the canvas extent (see `RSRectanglePackLayout>>#fitExtent:`), then I zoom to fit them.

Add me to a canvas once its shapes and lines are in it: I find the hierarchies when I am added.

Classes of a package, as circles sized by their number of methods; resize the window to see them packed again:
```
| classes canvas shapes |
classes := (PackageOrganizer default packageNamed: 'Roassal-Layouts') definedClasses.
canvas := RSCanvas new.
shapes := RSEllipse models: classes.
canvas addAll: shapes.
RSLineBuilder line
	canvas: canvas;
	connectFrom: #superclass.
RSNormalizer size
	shapes: shapes;
	normalize: [ :class | class numberOfMethods + 5 ].
RSTreeLayout on: shapes.
canvas @ RSCanvasController @ RSHierarchyPackerInteraction.
canvas open
```

The same classes as UML boxes:
```
| builder |
builder := RSUMLClassBuilder new.
builder classes: (PackageOrganizer default packageNamed: 'Roassal-Layouts') definedClasses.
builder renderer: RSTorchUMLClassRenderer new.
builder build.
builder canvas @ RSHierarchyPackerInteraction.
builder canvas open
```

`#rectanglePackLayout:` replaces my layout, for example to change its gap.

Instance variables:
- rectanglePackLayout: the layout that places the hierarchies.
"
Class {
	#name : 'RSHierarchyPackerInteraction',
	#superclass : 'RSAbstractCanvasInteraction',
	#instVars : [
		'rectanglePackLayout'
	],
	#category : 'Roassal-Interaction-Layouts',
	#package : 'Roassal-Interaction',
	#tag : 'Layouts'
}

{ #category : 'private' }
RSHierarchyPackerInteraction >> fill: group with: aShape [
	group add: aShape.
	aShape outgoingLines do: [ :ed |
		self fill: group with: ed to ]
]

{ #category : 'initialization' }
RSHierarchyPackerInteraction >> initialize [
	super initialize.

	rectanglePackLayout := RSRectanglePackLayout new
		doNotUseProgressBar;
		yourself
]

{ #category : 'hooks' }
RSHierarchyPackerInteraction >> onShape: aCanvas [

	| layout connectedAsGroups connected isolated all |
	layout := RSTreeLayout new edges: aCanvas edges.
	connectedAsGroups := aCanvas nodes.
	connected := connectedAsGroups select: #hasEdges.
	isolated := connectedAsGroups reject: #hasEdges.

	connectedAsGroups := (layout rootNodesFor: connected) collect: [ :rootNode |
		                     | group |
		                     group := RSGroup new.
		                     self fill: group with: rootNode.
		                     group ].

	all := connectedAsGroups , isolated.

	aCanvas
		when: RSExtentChangedEvent
		do: [
			rectanglePackLayout
				fitExtent: aCanvas extent;
				on: all.
			aCanvas
				zoomToFit;
				signalUpdate ]
		for: self
]

{ #category : 'accessing' }
RSHierarchyPackerInteraction >> rectanglePackLayout [
	^ rectanglePackLayout
]

{ #category : 'accessing' }
RSHierarchyPackerInteraction >> rectanglePackLayout: anObject [
	rectanglePackLayout := anObject
]
