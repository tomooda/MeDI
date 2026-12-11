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

{ #category : 'namespace' }
TMediNamespace >> copyNamespaceTo: aMediNamespace [

	aMediNamespace setChannels: channels copy processes: processes copy
]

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

{ #category : 'namespace' }
TMediNamespace >> processAt: aSymbol [

	^ processes at: aSymbol
]

{ #category : 'private' }
TMediNamespace >> setChannels: anIdentitySet processes: anIdentityDictionary [

	channels := anIdentitySet.
	processes := anIdentitySet
]

{ #category : 'namespace' }
TMediNamespace >> shareNamespaceWith: aMediNamespace [

	aMediNamespace setChannels: channels processes: processes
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
