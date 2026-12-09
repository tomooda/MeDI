Extension { #name : 'Object' }

{ #category : '*MeDI-Core' }
Object >> ifMediParameter: aBlock otherwise: anotherBlock [

	^ anotherBlock value: self
]

{ #category : '*MeDI-Core' }
Object >> isMediParameter [

	^ false
]
