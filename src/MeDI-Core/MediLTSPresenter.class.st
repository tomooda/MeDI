Class {
	#name : 'MediLTSPresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'roassal',
		'horizontalGap',
		'verticalGap'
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
MediLTSPresenter >> horizontalGap [

	^ horizontalGap ifNil: [ horizontalGap := 160 ]
]

{ #category : 'accessing' }
MediLTSPresenter >> horizontalGap: aNumber [

	horizontalGap := aNumber.
	self horizontalGapChanged
]

{ #category : 'updating' }
MediLTSPresenter >> horizontalGapChanged [

	self updateCanvas
]

{ #category : 'initialization' }
MediLTSPresenter >> initializePresenters [

	roassal := self newRoassal.
	self renderSlidersIn: roassal canvas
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
MediLTSPresenter >> renderSlidersIn: aRSCanvas [

	RSSliderBuilder new
		container: aRSCanvas;
		min: 0;
		max: self horizontalGap * 3;
		value: self horizontalGap;
		length: 100;
		position: aRSCanvas extent - (70 @ 10);
		pinToCorner: true;
		action: [ :v | self horizontalGap: v ];
		build.
	RSSliderBuilder new
		container: aRSCanvas;
		beVertical;
		min: 0;
		max: self verticalGap * 3;
		value: self verticalGap;
		length: 100;
		position: aRSCanvas extent - (10 @ 70);
		pinToCorner: true;
		action: [ :v | self verticalGap: v ];
		build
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
		@ RSCanvasController;
"		zoomToFit;"
		signalUpdate
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalGap [

	^ verticalGap ifNil: [ verticalGap := 80 ]
]

{ #category : 'accessing' }
MediLTSPresenter >> verticalGap: aNumber [

	verticalGap := aNumber.
	self verticalGapChanged
]

{ #category : 'updating' }
MediLTSPresenter >> verticalGapChanged [

	self updateCanvas
]
