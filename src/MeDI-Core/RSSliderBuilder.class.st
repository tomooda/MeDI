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
		'pinToCorner',
		'orientation'
	],
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'examples' }
RSSliderBuilder class >> example [

	| canvas ellipse |
	canvas := RSCanvas new extent: 500 @ 500.
	ellipse := RSEllipse new
		           extent: 10 @ 10;
		           color: Color red;
		           position: 100 @ 100.
	canvas add: ellipse.
	self new
		container: canvas;
		min: 0;
		max: 200;
		value: 10;
		length: 100;
		position: 430 @ 490;
		pinToCorner: true;
		action: [ :v |
				ellipse extent: v @ ellipse extent y.
				canvas signalUpdate ];
		build.
	self new
		container: canvas;
		beVertical;
		min: 0;
		max: 200;
		value: 10;
		length: 100;
		position: 490 @ 430;
		pinToCorner: true;
		action: [ :v |
				ellipse extent: ellipse extent x @ v.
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

{ #category : 'accessing' }
RSSliderBuilder >> beHorizontal [

	self orientation: #horizontal
]

{ #category : 'accessing' }
RSSliderBuilder >> beVertical [

	self orientation: #vertical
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
RSSliderBuilder >> defaultOrientation [

	^ #horizontal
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

	| half dp |
	half := self length * 0.5.
	dp := self ifHorizontal: [ half @ 0 ] ifVertical: [ 0 @ half ].
	^ RSLine new
		  startPoint: self position - dp;
		  endPoint: self position + dp;
		  color: (Color gray: 0.9);
		  width: 3;
		  yourself
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultSlider [

	^ RSCircle new
		  extent: 20 @ 20;
		  color: (Color gray: 0.9);
		  borderColor: (Color gray: 0.5);
		  borderWidth: 0;
		  position: self sliderPosition;
		  yourself
]

{ #category : 'defaults' }
RSSliderBuilder >> defaultValue [

	^ self min + self max * 0.5
]

{ #category : 'controlling' }
RSSliderBuilder >> ifHorizontal: aBlock ifVertical: anotherBlock [

	^ self orientation = #horizontal
		  ifTrue: [ aBlock value ]
		  ifFalse: [ anotherBlock value ]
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
RSSliderBuilder >> orientation [

	^ orientation ifNil: [ orientation := self defaultOrientation ]
]

{ #category : 'accessing' }
RSSliderBuilder >> orientation: aSymbol [

	orientation := aSymbol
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

	self slider position: self sliderPosition.
	aCanvas add: self rail.
	aCanvas add: self slider.
	self rail setAsFixed.
	self slider setAsFixed.
	self pinToCorner ifTrue: [
			aCanvas
				when: RSExtentChangedEvent do: [ :ev | self slider translateBy: ev newExtent - ev oldExtent ] for: self slider;
				when: RSExtentChangedEvent do: [ :ev | self rail translateBy: ev newExtent - ev oldExtent ] for: self rail ].
	self slider @ ((self ifHorizontal: [ RSHorizontalSliderInteraction new ] ifVertical: [ RSVerticalSliderInteraction new ])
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

	| delta |
	delta := self value - (self min + self max * 0.5) * self length / (self max - self min).
	^ self ifHorizontal: [ delta @ 0 + self position ] ifVertical: [ 0 @ delta negated + self position ]
]

{ #category : 'accessing' }
RSSliderBuilder >> value [

	^ value ifNil: [ value := self defaultValue ]
]

{ #category : 'accessing' }
RSSliderBuilder >> value: aNumber [

	value := aNumber
]
