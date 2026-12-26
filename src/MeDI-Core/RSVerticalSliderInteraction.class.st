Class {
	#name : 'RSVerticalSliderInteraction',
	#superclass : 'RSSliderInteraction',
	#category : 'MeDI-Core-Roassal',
	#package : 'MeDI-Core',
	#tag : 'Roassal'
}

{ #category : 'hooks' }
RSVerticalSliderInteraction >> processDragging: anRSMouseDragging [

	| oldValue dy |
	oldValue := self value.
	self value: (self value + (anRSMouseDragging step y negated asFloat / length asFloat * (max - min)) min: max max: min).
	dy := (self value - oldValue * length / (max - min)) negated.
	anRSMouseDragging shape position: anRSMouseDragging shape position + (0 @ dy)
]
