Class {
	#name : 'RSExamplesTest',
	#superclass : 'RSTest',
	#category : 'Roassal-Global-Tests-Examples',
	#package : 'Roassal-Global-Tests',
	#tag : 'Examples'
}

{ #category : 'private' }
RSExamplesTest >> exampleMethodsFrom: methods [

	^ (methods
			reject: [ :each | each hasPragmaNamed: 'noTest' ])
			select: [ :each | 
				(each selector beginsWith: 'example')
					or: [ (each hasPragmaNamed: 'example')
					or: [ (each hasPragmaNamed: 'sampleInstance') ] ] ]
]

{ #category : 'private' }
RSExamplesTest >> executeTest: method in: exampleClass [
	| res |
	res := exampleClass perform: method selector.
	self
		deny: res = exampleClass
		description: '''' , method selector, ''', should return a canvas or view.'
]

{ #category : 'tests' }
RSExamplesTest >> testClassSideExamples [

	| methods errors noSystemWindow |
	self timeLimit: 10 minutes.
	methods := self exampleMethodsFrom: (RSObject withAllSubclasses
		flatCollect: [:cls | cls class methods ]).
	errors := OrderedCollection new.
	noSystemWindow := OrderedCollection new.

	methods do:[ :met | | window |
		[ window := met selector value: met methodClass soleInstance.
		(window isSystemWindow or: [window isWindowPresenter])
			ifTrue: [ window delete ]
			ifFalse: [ noSystemWindow add: met -> window class name ]
		 ] onErrorDo: [ :error | errors add: met -> error printString ].
		]
		displayingProgress: [ :met | met fullDisplayString ]
		every: 500.
	"class side example should return a window and run without errors"
	self
		assert: errors isEmpty
		description: [
			String streamContents: [ :stream |
				stream nextPutAll: 'Errors in class side examples: '.
				errors
					do: [ :assoc |
						stream
							nextPutAll: assoc key printString;
							nextPutAll: ' (';
							nextPutAll: assoc value;
							nextPut: $) ]
					separatedBy: [ stream nextPutAll: ', ' ] ] ].
	self
		assert: noSystemWindow isEmpty
		description: [
			String streamContents: [ :stream |
				stream nextPutAll: 'Class side examples not returning a window: '.
				noSystemWindow
					do: [ :assoc |
						stream
							nextPutAll: assoc key printString;
							nextPutAll: ' (returned ';
							nextPutAll: assoc value;
							nextPut: $) ]
					separatedBy: [ stream nextPutAll: ', ' ] ] ]
]

{ #category : 'tests' }
RSExamplesTest >> testExamples [
	"This tests execute all the examples of Roassal. Introspectively, it looks for subclasses of RSAbstractExamples"

	| clazz withErrors sameResult |
	self timeLimit: 10 minutes.
	clazz := Smalltalk at: #RSAbstractExamples ifAbsent: [ ^ self ].
	withErrors := OrderedCollection new.
	sameResult := OrderedCollection new.

	clazz subclasses do: [ :cls |
		| inst methods |
		inst := cls new.
		methods := self exampleMethodsFrom: cls methods.

		methods
			do: [ :met | | res |
				[res := inst perform: met selector.
				res = inst ifTrue: [ sameResult add: met ]]
				on: Error do: [ :ex | | message |
					message := String streamContents: [ :stream |
						ex signalerContext shortDebugStackOn: stream ].
					withErrors add: message -> met ]
				 ]
			displayingProgress: [ :met | met selector ]
			every: 100 ]
		displayingProgress: [ :cls | cls asString ]
		every: 500.
	withErrors ifNotEmpty: [
		'>>> Examples with errors: ' traceNewLine.
		withErrors do: [ :report |
			report value printString traceNewLine.
			report key traceNewLine.
			'' traceNewLine.
			 ] ].
	withErrors := withErrors collect: [ :each | each value ].

	self assert: withErrors isEmpty description: 'All examples in roassal should run'.
	self assert: sameResult isEmpty description: 'All examples should return a canvas or builder'
]
