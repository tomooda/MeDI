Extension { #name : 'Array' }

{ #category : '*MeDI-Core' }
Array >> ~> aMediProcess [

	^ self
		  ifNotEmpty: [
		  self reverse inject: aMediProcess into: [ :process :event | MediPrefix event: event asMediEvent process: process ] ]
		  ifEmpty: [ aMediProcess ]
]
