Class {
	#name : 'RSHorizontalSliderInteraction',
	#superclass : 'RSSliderInteraction',
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'examples' }
RSHorizontalSliderInteraction class >> example [

	| canvas circle rail slider |
	canvas := RSCanvas new extent: 500 @ 500.
	circle := RSCircle new
		          extent: 10 @ 10;
		          color: Color red;
		          position: 100 @ 100.
	canvas add: circle.
	rail := RSLine new
		        startPoint: 380 @ 480;
		        endPoint: 480 @ 480;
		        color: Color lightGray;
		        width: 3;
		        setAsFixed.
	canvas add: rail.
	slider := RSBox new
		          extent: 20 @ 20;
		          color: Color lightGray;
		          position: 380 @ 480;
		          cornerRadius: 5;
		          setAsFixed.
	canvas
		when: RSExtentChangedEvent
		do: [ :ev |
				slider translateBy: ev newExtent - ev oldExtent.
				rail translateBy: ev newExtent - ev oldExtent ]
		for: slider.
	canvas add: slider.
	slider @ (self new
		 min: 10;
		 max: 500;
		 value: 10;
		 length: 100;
		 action: [ :v |
				 circle extent: v @ v.
				 canvas signalUpdate ]).
	canvas inspect
]

{ #category : 'hooks' }
RSHorizontalSliderInteraction >> processDragging: anRSMouseDragging [

	| oldValue dx |
	oldValue := self value.
	self value: (self value + (anRSMouseDragging step x asFloat / length asFloat * (max - min)) min: max max: min).
	dx := self value - oldValue * length / (max - min).
	anRSMouseDragging shape position: anRSMouseDragging shape position + (dx @ 0)
]
