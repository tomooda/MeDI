Class {
	#name : 'MediLTSPresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'roassal',
		'horizontalPositionScale',
		'verticalPositionScale',
		'nodePositions'
	],
	#category : 'MeDI-Core-Labelled Transition System',
	#package : 'MeDI-Core',
	#tag : 'Labelled Transition System'
}

{ #category : 'examples' }
MediLTSPresenter class >> exampleSchedulerStateDiagram: n [

	<script: 'self exampleSchedulerStateDiagram: 2'>
	^ (self on: ((MediScript exampleScheduler: n) ltsAt: #System))
		  open
]

{ #category : 'layout' }
MediLTSPresenter >> defaultLayout [

	^ SpBoxLayout newVertical add: roassal expand: true
]

{ #category : 'accessing' }
MediLTSPresenter >> horizontalPositionScale [

	^ horizontalPositionScale ifNil: [ horizontalPositionScale := 1.0 ]
]

{ #category : 'accessing' }
MediLTSPresenter >> horizontalPositionScale: aNumber [

	horizontalPositionScale := aNumber.
	self horizontalPositionScaleChanged
]

{ #category : 'updating' }
MediLTSPresenter >> horizontalPositionScaleChanged [

	self updateNodePositions
]

{ #category : 'initialization' }
MediLTSPresenter >> initializePresenters [

	roassal := self newRoassal.
	self renderSlidersIn: roassal canvas.
	roassal canvas @ RSCanvasController
]

{ #category : 'initialization' }
MediLTSPresenter >> initializeWindow: aSpWindowPresenter [

	super initializeWindow: aSpWindowPresenter.
	aSpWindowPresenter title: 'MeDI : Labelled Transition System Viewer'
]

{ #category : 'initialization' }
MediLTSPresenter >> modelChanged [

	self updateCanvas
]

{ #category : 'rendering' }
MediLTSPresenter >> renderDiagramIn: aRSCanvas [

	self model ifNotNil: [ :lts |
			| builder center |
			builder := MediLTSRoassalBuilder new.
			builder
				container: aRSCanvas;
				lts: lts;
				build.
			center := builder canvas encompassingRectangle center.
			builder startShape model: #start.
			nodePositions := Dictionary new: lts numberOfNodes.
			builder canvas shapes do: [ :shape |
				(shape model isKindOf: MediLTSNode) ifTrue: [ nodePositions at: shape model put: shape position - center ] ].
			nodePositions at: #start put: builder startShape position - center ]
]

{ #category : 'rendering' }
MediLTSPresenter >> renderSlidersIn: aRSCanvas [

	RSSliderBuilder new
		container: aRSCanvas;
		min: -1.0;
		max: 1.0;
		value: 0.0;
		length: 100;
		position: aRSCanvas extent - (70 @ 10);
		pinToCorner: true;
		action: [ :v | self horizontalPositionScale: 10.0 ** v ];
		build.
	RSSliderBuilder new
		container: aRSCanvas;
		beVertical;
		min: -1.0;
		max: 1.0;
		value: 0.0;
		length: 100;
		position: aRSCanvas extent - (10 @ 70);
		pinToCorner: true;
		action: [ :v | self verticalPositionScale: 10.0 ** v ];
		build
]

{ #category : 'updating' }
MediLTSPresenter >> updateCanvas [

	| canvas |
	canvas := roassal canvas.
	self renderDiagramIn: canvas.
	self updateNodePositions.
	canvas signalUpdate
]

{ #category : 'updating' }
MediLTSPresenter >> updateNodePositions [

	| canvas |
	canvas := roassal canvas.
	canvas shapes do: [ :shape |
			nodePositions
				at: shape model
				ifPresent: [ :point | shape position: point x * self horizontalPositionScale @ (point y * self verticalPositionScale) ] ].
	canvas signalUpdate
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalPositionScale [

	^ verticalPositionScale ifNil: [ verticalPositionScale := 1.0 ]
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalPositionScale: aNumber [

	verticalPositionScale := aNumber.
	self verticalPositionScaleChanged
]

{ #category : 'updating' }
MediLTSPresenter >> verticalPositionScaleChanged [

	self updateNodePositions
]
