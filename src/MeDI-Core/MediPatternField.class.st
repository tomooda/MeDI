Class {
	#name : 'MediPatternField',
	#superclass : 'MediField',
	#instVars : [
		'pattern'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediPatternField >> pattern [

	^ pattern
]

{ #category : 'accessing' }
MediPatternField >> pattern: aMediPattern [

	pattern := aMediPattern
]
