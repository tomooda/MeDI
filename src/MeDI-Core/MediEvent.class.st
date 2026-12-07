Class {
	#name : 'MediEvent',
	#superclass : 'MediNode',
	#instVars : [
		'selector',
		'fields',
		'communicationFields'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediEvent >> communicationFields [

	^ communicationFields
]

{ #category : 'accessing' }
MediEvent >> communicationFields: anArrayOfMediField [

	communicationFields := anArrayOfMediField
]

{ #category : 'accessing' }
MediEvent >> fields [

	^ fields
]

{ #category : 'accessing' }
MediEvent >> fields: anArrayOfMediField [

	fields := anArrayOfMediField
]

{ #category : 'accessing' }
MediEvent >> selector [

	^ selector
]

{ #category : 'accessing' }
MediEvent >> selector: anObject [

	selector := anObject
]
