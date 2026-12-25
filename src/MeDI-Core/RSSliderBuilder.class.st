Class {
	#name : 'RSSliderBuilder',
	#superclass : 'RSBuilder',
	#instVars : [
		'rail',
		'slider',
		'min',
		'max',
		'value',
		'length',
		'action',
		'position',
		'pinToCorner'
	],
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'examples' }
RSSliderBuilder class >> example [

	| canvas circle |
	canvas := RSCanvas new extent: 500 @ 500.
	circle := RSCircle new
		          extent: 10 @ 10;
		          color: Color red;
		          position: 100 @ 100.
	canvas add: circle.
	self new
		container: canvas;
		position: 350 @ 450;
		pinToCorner: true;
		action: [ :v |
				circle extent: v @ v.
				canvas signalUpdate ];
		build.
	canvas inspect
]

{ #category : 'accessing' }
RSSliderBuilder >> action [

	^ action
]

{ #category : 'accessing' }
RSSliderBuilder >> action: aBlock [

	action := aBlock
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultLength [

	^ 100
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultMax [

	^ 100
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultMin [

	^ 0
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultPinToCorner [

	^ false
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultPosition [

	^ 450 @ 450
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultRail [

	^ RSLine new
		  startPoint: self position - (self length * 0.5 @ 0);
		  endPoint: self position + (self length * 0.5 @ 0);
		  color: Color lightGray;
		  width: 3;
		  yourself
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultSlider [

	^ RSBox new
		  extent: 20 @ 20;
		  color: Color lightGray;
		  position: self sliderPosition;
		  cornerRadius: 5;
		  yourself
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultValue [

	^ self min + self max * 0.5
]

{ #category : 'accessing' }
RSSliderBuilder >> length [

	^ length ifNil: [ length := self defaultLength ]
]

{ #category : 'accessing' }
RSSliderBuilder >> length: aNumber [

	length := aNumber
]

{ #category : 'accessing' }
RSSliderBuilder >> max [

	^ max ifNil: [ max := self defaultMax ]
]

{ #category : 'accessing' }
RSSliderBuilder >> max: aNumber [

	max := aNumber
]

{ #category : 'accessing' }
RSSliderBuilder >> min [

	^ min ifNil: [ min := self defaultMin ]
]

{ #category : 'accessing' }
RSSliderBuilder >> min: aNumber [

	min := aNumber
]

{ #category : 'accessing' }
RSSliderBuilder >> pinToCorner [

	^ pinToCorner ifNil: [ pinToCorner := self defaultPinToCorner ]
]

{ #category : 'accessing' }
RSSliderBuilder >> pinToCorner: aBoolean [

	pinToCorner := aBoolean
]

{ #category : 'accessing' }
RSSliderBuilder >> position [

	^ position ifNil: [ position := self defaultPosition ]
]

{ #category : 'accessing' }
RSSliderBuilder >> position: aPoint [

	position := aPoint
]

{ #category : 'accessing' }
RSSliderBuilder >> rail [

	^ rail ifNil: [ rail := self defaultRail ]
]

{ #category : 'accessing' }
RSSliderBuilder >> rail: aRSShape [

	rail := aRSShape
]

{ #category : 'rendering' }
RSSliderBuilder >> renderIn: aCanvas [

	self rail setAsFixed.
	self slider
		position: self sliderPosition;
		setAsFixed.
	aCanvas add: self rail.
	aCanvas add: slider.
	self pinToCorner ifTrue: [
			aCanvas
				when: RSExtentChangedEvent do: [ :ev | self slider translateBy: ev newExtent - ev oldExtent ] for: self slider;
				when: RSExtentChangedEvent do: [ :ev | self rail translateBy: ev newExtent - ev oldExtent ] for: self rail ].
	self slider @ (RSHorizontalSliderInteraction new
		 min: self min;
		 max: self max;
		 value: self value;
		 length: self length;
		 action: self action)
]

{ #category : 'accessing' }
RSSliderBuilder >> slider [

	^ slider ifNil: [ slider := self defaultSlider ]
]

{ #category : 'accessing' }
RSSliderBuilder >> slider: aRSShape [

	slider := aRSShape
]

{ #category : 'accessing' }
RSSliderBuilder >> sliderPosition [

	^ self value - (self min + self max * 0.5) * self length / (self max - self min) @ 0 + self position
]

{ #category : 'accessing' }
RSSliderBuilder >> value [

	^ value ifNil: [ value := self defaultValue ]
]

{ #category : 'accessing' }
RSSliderBuilder >> value: aNumber [

	value := aNumber
]
