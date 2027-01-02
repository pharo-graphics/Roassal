"
A BMMapBuilderTest is a test class for testing the behavior of BMMapBuilder
"
Class {
	#name : 'RSMapBuilderTest',
	#superclass : 'TestCase',
	#category : 'Roassal-BaselineMap-Tests',
	#package : 'Roassal-BaselineMap-Tests'
}

{ #category : 'tests' }
RSMapBuilderTest >> testAttributes [
	| map |
	map := RSMapBuilder new.
	map baseline: BaselineOfMorphic.
	self assert: map models isCollection.
	self assert: map models size > 1
]

{ #category : 'tests' }
RSMapBuilderTest >> testBasic [
	RSMapBuilder new
		baseline: BaselineOfMorphic;
		build
]

{ #category : 'tests' }
RSMapBuilderTest >> testHighlightOnNode [
	| builder |
	builder := RSThemedMapBuilder new.
	builder baseline: BaselineOfGeometry.
	builder build.
	builder highlight: (RSHighlightEvent new
		shape: builder canvas nodes first;
		yourself)
]

{ #category : 'tests' }
RSMapBuilderTest >> testInspectionBaselineMapUsesDefaultBuilderWhenSettingIsNil [
	| originalBuilder model modelPresenter baselinePresenter |
	originalBuilder := RSBaselineMapSettings classMapBuilder.
	[
		RSBaselineMapSettings classMapBuilder: nil.
		self
			assert: RSBaselineMapSettings classMapBuilder
			equals: RSBaselineMapSettings defaultClassMapBuilder.

		model := RSBaselineModel new
			baselineClass: BaselineOfGeometry;
			yourself.
		modelPresenter := model inspectionBaselineMap: SpPresenterBuilder new.
		self assert: modelPresenter canvas isNotNil.

		baselinePresenter := BaselineOfGeometry new inspectionBaselineMap: SpPresenterBuilder new.
		self assert: baselinePresenter canvas isNotNil ]
		ensure: [ RSBaselineMapSettings classMapBuilder: originalBuilder ]
]
