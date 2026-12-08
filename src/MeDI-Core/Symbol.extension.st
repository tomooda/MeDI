Extension { #name : 'Symbol' }

{ #category : '*MeDI-Core' }
Symbol >> ! anObject [

	^ self asMediEvent
		  communicationFields: { anObject asMediExpression };
		  yourself
]

{ #category : '*MeDI-Core' }
Symbol >> ? anObject [

	^ self asMediEvent
		  communicationFields: { anObject asMediPattern };
		  yourself
]

{ #category : '*MeDI-Core' }
Symbol >> asMediEvent [

	^ MediEvent channel: self
]

{ #category : '*MeDI-Core' }
Symbol >> asMediExpression [

	^ MediVariable identifier: self
]

{ #category : '*MeDI-Core' }
Symbol >> asMediPattern [

	^ MediIdentifierPattern identifier: self
]

{ #category : '*MeDI-Core' }
Symbol >> asMediProcess [

	self = #STOP ifTrue: [ ^ MediStop current ].
	^ MediProcessName identifier: self
]

{ #category : '*MeDI-Core' }
Symbol >> asMediVariable [

	^ MediVariable identifier: self
]

{ #category : '*MeDI-Core' }
Symbol >> ~ anArray [

	^ self asMediEvent
		  fields: (anArray collect: #asMediExpression);
		  yourself
]

{ #category : '*MeDI-Core' }
Symbol >> ~> aMediProcessOrSymbol [

	^ self asMediEvent ~> aMediProcessOrSymbol
]
