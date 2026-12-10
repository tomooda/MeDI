Trait {
	#name : 'TMediNamespace',
	#instVars : [
		'processes',
		'channels'
	],
	#category : 'MeDI-Core-Namespace',
	#package : 'MeDI-Core',
	#tag : 'Namespace'
}

{ #category : 'DSL' }
TMediNamespace >> e: aSymbol [

	^ MediEvent channel: aSymbol
]

{ #category : 'testing' }
TMediNamespace >> hasChannel: aSymbol [

	^ channels includes: aSymbol
]

{ #category : 'testing' }
TMediNamespace >> hasProcess: aSymbol [

	^ processes includesKey: aSymbol
]

{ #category : 'initialization' }
TMediNamespace >> initializeNamespace [

	channels := IdentitySet new.
	processes := IdentityDictionary new
]

{ #category : 'DSL' }
TMediNamespace >> p: aSymbol [

	^ MediProcessName identifier: aSymbol asSymbol
]

{ #category : 'accessing' }
TMediNamespace >> processAt: aSymbol [

	^ processes at: aSymbol
]

{ #category : 'initialization' }
TMediNamespace >> setChannels: anIdentitySet processes: anIdentityDictionary [

	channels := anIdentitySet.
	processes := anIdentitySet
]

{ #category : 'DSL' }
TMediNamespace >> skip [

	^ MediSkip current
]

{ #category : 'DSL' }
TMediNamespace >> stop [

	^ MediStop current
]

{ #category : 'DSL' }
TMediNamespace >> tick [

	^ MediTickEvent current
]
