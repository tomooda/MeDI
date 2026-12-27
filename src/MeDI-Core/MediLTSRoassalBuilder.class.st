Class {
	#name : 'MediLTSRoassalBuilder',
	#superclass : 'RSBuilder',
	#instVars : [
		'lts',
		'nodeShapes',
		'backEdges',
		'startShape',
		'horizontalGap',
		'verticalGap'
	],
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'examples' }
MediLTSRoassalBuilder class >> exampleSchedulerStateDiagram: n [

	<script: '(self exampleSchedulerStateDiagram: 2) inspect'>
	^ (self new
		   lts: ((MediScript exampleScheduler: n) ltsAt: #System);
		   build)
		  zoomToFit;
		  yourself
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> eventLabelColor [

	^ Color lightGray alpha: 0.5
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> horizontalGap [

	^ horizontalGap
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> horizontalGap: aNumber [

	horizontalGap := aNumber
]

{ #category : 'initialization' }
MediLTSRoassalBuilder >> initialize [

	super initialize.
	nodeShapes := Dictionary new.
	backEdges := OrderedCollection new.
	horizontalGap := 240.
	verticalGap := 80
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> layoutDag [

	RSSugiyamaLayout new
		horizontalGap: horizontalGap;
		verticalGap: verticalGap;
		applyOn: { startShape } , nodeShapes values asArray
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> lts [

	^ lts
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> lts: aMediLabelledTransitionSystem [

	lts := aMediLabelledTransitionSystem
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newBezierFrom: aRSShape to: anotherRSShape for: aMediEvent [

	| size |
	size := 10.
	^ RSBezier new
		  from: aRSShape;
		  to: anotherRSShape;
		  width: 2;
		  attachPoint: (RSBorderAttachPoint new endOffset: size // 2);
		  controlPointsController: MediBezierCPAPController new;
		  markerEnd: ((RSShapeFactory arrow size: size) asMarker offset: size // 2);
		  model: aMediEvent
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newLabelForEvent: aMediEvent [

	| label |
	label := RSLabel new text: aMediEvent printString.
	^ {
		  (RSBox new
			   extent: label extent + (4 @ 4);
			   color: self eventLabelColor).
		  label } asShapeFor: aMediEvent
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newLineFrom: aRSShape to: anotherRSShape for: aMediEvent [

	| size |
	size := 10.
	^ RSLine new
		  from: aRSShape;
		  to: anotherRSShape;
		  width: 2;
		  attachPoint: (RSBorderAttachPoint new endOffset: size // 2);
		  markerEnd: ((RSShapeFactory arrow size: size) asMarker offset: size // 2);
		  model: aMediEvent
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newShapeForNode: aMediLTSNode [

	^ nodeShapes at: aMediLTSNode ifAbsentPut: [
			  | label |
			  label := RSLabel new text: 'S' , (lts indexAtNode: aMediLTSNode) printString.
			  {
				  (RSBox new
					   extent: label extent + (20 @ 8);
					   color: self nodeLabelColor;
					   borderColor: Color black;
					   borderWidth: 1).
				  label } asShapeFor: aMediLTSNode ]
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newShapeForStart [

	^ startShape ifNil: [
			  startShape := RSCircle new
				                extent: 20 @ 20;
				                color: Color black ]
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> nodeLabelColor [

	^ Color white
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderBackEdgesIn: aRSCanvas [

	backEdges do: [ :triple |
			| edge edgeLabel |
			edge := self newBezierFrom: (nodeShapes at: triple first) to: (nodeShapes at: triple third) for: triple.
			edgeLabel := self newLabelForEvent: triple second.
			edge
				when: RSExtentChangedEvent
				do: [ edgeLabel position: edge controlPoints last * 2.0 + edge controlPoints first / 3.0 ]
				for: edgeLabel.
			edge
				when: RSPositionChangedEvent
				do: [ edgeLabel position: edge controlPoints last * 2.0 + edge controlPoints first / 3.0 ]
				for: edgeLabel.
			aRSCanvas
				add: edge;
				add: edgeLabel ]
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderDagEdgesIn: aRSCanvas [

	| agenda done |
	agenda := OrderedCollection new.
	done := Set new.
	lts startNodesDo: [ :node |
			| shape |
			shape := nodeShapes at: node.
			aRSCanvas add: (self newLineFrom: startShape to: shape for: nil).
			agenda addLast: {
					node.
					{  } }.
			done add: node ].
	[ agenda notEmpty ] whileTrue: [
			| node path shape newPath |
			agenda removeFirst in: [ :pair |
					node := pair first.
					path := pair second ].
			shape := nodeShapes at: node.
			newPath := path copyWith: node.
			lts atNode: node eventsAndDestinationsDo: [ :event :nextNode |
					(path includes: nextNode)
						ifTrue: [
								backEdges add: {
										node.
										event.
										nextNode } ]
						ifFalse: [
								| edge edgeLabel |
								edge := self newBezierFrom: shape to: (nodeShapes at: nextNode) for: {
										        node.
										        event.
										        nextNode }.
								edgeLabel := self newLabelForEvent: event.
								edge
									when: RSExtentChangedEvent
									do: [ edgeLabel position: edge controlPoints last * 2.0 + edge controlPoints first / 3.0 ]
									for: edgeLabel.
								aRSCanvas
									add: edge;
									add: edgeLabel.
								(done includes: nextNode) ifFalse: [
										done add: nextNode.
										agenda addLast: {
												nextNode.
												newPath } ] ] ] ]
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderIn: aCanvas [

	self
		renderNodesIn: aCanvas;
		renderDagEdgesIn: aCanvas;
		layoutDag;
		renderBackEdgesIn: aCanvas.
	"aCanvas zoomToFit"
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderNodesIn: aRSCanvas [

	aRSCanvas add: (startShape := self newShapeForStart).
	lts nodesDo: [ :node | aRSCanvas add: (self newShapeForNode: node) ]
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> startShape [

	^ startShape
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> verticalGap [

	^ verticalGap
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> verticalGap: aNumber [

	verticalGap := aNumber
]
