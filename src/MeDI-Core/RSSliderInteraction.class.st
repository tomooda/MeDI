Class {
	#name : 'RSSliderInteraction',
	#superclass : 'RSInteraction',
	#instVars : [
		'length',
		'min',
		'max',
		'value',
		'action'
	],
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'accessing' }
RSSliderInteraction >> action [

	^ action
]

{ #category : 'accessing' }
RSSliderInteraction >> action: aBlock [

	action := aBlock
]

{ #category : 'accessing' }
RSSliderInteraction >> length [

	^ length
]

{ #category : 'accessing' }
RSSliderInteraction >> length: aNumber [

	length := aNumber
]

{ #category : 'accessing' }
RSSliderInteraction >> max [

	^ max
]

{ #category : 'accessing' }
RSSliderInteraction >> max: aNumber [

	max := aNumber
]

{ #category : 'accessing' }
RSSliderInteraction >> min [

	^ min
]

{ #category : 'accessing' }
RSSliderInteraction >> min: aNumber [

	min := aNumber
]

{ #category : 'hooks' }
RSSliderInteraction >> onShape: anRSShape [

	anRSShape
		when: RSMouseDragging send: #processDragging: to: self;
		when: RSMouseEnter send: #processEnter: to: self;
		when: RSMouseLeave send: #processLeave: to: self
]

{ #category : 'hooks' }
RSSliderInteraction >> processDragging: anRSMouseDragging [

	^ self subclassResponsibility
]

{ #category : 'hooks' }
RSSliderInteraction >> processEnter: aRSEvent [

	aRSEvent shape borderWidth: 2.
	aRSEvent canvas signalUpdate
]

{ #category : 'hooks' }
RSSliderInteraction >> processLeave: aRSEvent [

	aRSEvent shape borderWidth: 0.
	aRSEvent canvas signalUpdate
]

{ #category : 'accessing' }
RSSliderInteraction >> value [

	^ value
]

{ #category : 'accessing' }
RSSliderInteraction >> value: aNumber [

	value = aNumber ifFalse: [
			value := aNumber.
			action ifNotNil: [ action value: aNumber ] ]
]
