Class {
	#name : 'MediLTSPresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'roassal',
		'horizontalGapSlider',
		'verticalGapSlider'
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

	^ SpBoxLayout newVertical
		  add: (SpBoxLayout newHorizontal vAlignCenter
				   add: 'Horizontal gap' expand: false;
				   add: horizontalGapSlider expand: true)
		  expand: false;
		  add: (SpBoxLayout newHorizontal vAlignCenter
				   add: 'Vertical gap' expand: false;
				   add: verticalGapSlider expand: true)
		  expand: false;
		  add: roassal expand: true
]

{ #category : 'accessing' }
MediLTSPresenter >> horizontalGap [

	^ horizontalGapSlider value
]

{ #category : 'accessing' }
MediLTSPresenter >> horizontalGap: aNumber [

	horizontalGapSlider value: aNumber
]

{ #category : 'updating' }
MediLTSPresenter >> horizontalGapChanged [

	self updateCanvas
]

{ #category : 'initialization' }
MediLTSPresenter >> initializePresenters [

	roassal := self newRoassal.
	horizontalGapSlider := self newSlider
		                       min: 0;
		                       max: 640;
		                       quantum: 1;
		                       value: 320;
		                       whenValueChangedDo: [ self horizontalGapChanged ];
		                       yourself.
	verticalGapSlider := self newSlider
		                     min: 0;
		                     max: 160;
		                     quantum: 1;
		                     value: 80;
		                     whenValueChangedDo: [ self verticalGapChanged ];
		                     yourself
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

{ #category : 'updating' }
MediLTSPresenter >> updateCanvas [

	| canvas |
	canvas := roassal canvas.
	canvas shapes copy do: #remove.
	self model ifNotNil: [ :lts |
			MediLTSRoassalBuilder new
				container: canvas;
				lts: lts;
				horizontalGap: self horizontalGap;
				verticalGap: self verticalGap;
				build ].
	canvas
		zoomToFit;
		signalUpdate
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalGap [

	^ verticalGapSlider value
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalGap: aNumber [

	verticalGapSlider value: aNumber
]

{ #category : 'updating' }
MediLTSPresenter >> verticalGapChanged [

	self updateCanvas
]
