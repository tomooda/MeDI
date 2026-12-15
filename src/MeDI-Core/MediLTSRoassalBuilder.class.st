Class {
	#name : 'MediLTSRoassalBuilder',
	#superclass : 'RSBuilder',
	#instVars : [
		'lts',
		'nodeShapes',
		'backEdges',
		'startShape'
	],
	#category : 'MeDI-Core-LST',
	#package : 'MeDI-Core',
	#tag : 'LST'
}

{ #category : 'accessing' }
MediLTSRoassalBuilder >> eventLabelColor [

	^ Color lightGray
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> horizontalGap [

	^ 160
]

{ #category : 'initialization' }
MediLTSRoassalBuilder >> initialize [

	super initialize.
	nodeShapes := Dictionary new.
	backEdges := OrderedCollection new
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> layoutDag [

	RSSugiyamaLayout new
		horizontalGap: self horizontalGap;
		verticalGap: self verticalGap;
		applyOn: nodeShapes values asArray.
	startShape position:
		(Array streamContents: [ :stream | lts startNodesDo: [ :node | stream nextPut: (nodeShapes at: node) position ] ]) average
		+ (0 @ -80)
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
MediLTSRoassalBuilder >> newHBezierFrom: aRSShape to: anotherRSShape for: aMediEvent [

	| size |
	size := 10.
	^ RSBezier new
		  from: aRSShape;
		  to: anotherRSShape;
		  width: 2;
		  attachPoint: (RSBorderAttachPoint new endOffset: size // 2);
		  markerEnd: ((RSShapeFactory arrow size: size) asMarker offset: size // 2);
		  model: aMediEvent
]

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newLabelForEvent: aMediEvent [

	| label |
	label := RSLabel new text: aMediEvent printString.
	^ {
		  (RSBox new
			   extent: label extent;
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
		  "controlPointsController: RSHorizontalCPAPController new;"markerEnd:
			  ((RSShapeFactory arrow size: size) asMarker offset: size // 2);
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

{ #category : 'instance creation' }
MediLTSRoassalBuilder >> newVBezierFrom: aRSShape to: anotherRSShape for: aMediEvent [

	| size |
	size := 10.
	^ RSBezier new
		  from: aRSShape;
		  to: anotherRSShape;
		  width: 2;
		  attachPoint: (RSHorizontalAttachPoint new endOffset: size // 2);
		  controlPointsController: RSHorizontalCPAPController new;
		  markerEnd: ((RSShapeFactory arrow size: size) asMarker offset: size // 2);
		  model: aMediEvent
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> nodeLabelColor [

	^ Color white
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderBackEdgesIn: aRSCanvas [

	backEdges do: [ :triple |
		aRSCanvas add: (self newVBezierFrom: (nodeShapes at: triple first) to: (nodeShapes at: triple third) for: triple) ]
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
								aRSCanvas add: (self newLineFrom: shape to: (nodeShapes at: nextNode) for: {
											 node.
											 event.
											 nextNode }).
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
	aCanvas zoomToFit
]

{ #category : 'rendering' }
MediLTSRoassalBuilder >> renderNodesIn: aRSCanvas [

	aRSCanvas add: (startShape := self newShapeForStart).
	lts nodesDo: [ :node | aRSCanvas add: (self newShapeForNode: node) ]
]

{ #category : 'accessing' }
MediLTSRoassalBuilder >> verticalGap [

	^ 40
]
