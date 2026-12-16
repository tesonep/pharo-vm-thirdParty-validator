Class {
	#name : 'TVVersionTest',
	#superclass : 'TestCase',
	#category : 'ThirdParty-Validator',
	#package : 'ThirdParty-Validator'
}

{ #category : 'tests' }
TVVersionTest >> testAlexandrieCairo [

	self assert: AeCairoLibrary uniqueInstance versionString isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testAlexandrieFreeType [

	self assert: AeFTLibrary newInitialized versionString isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testCairoVersion [

	self assert: CairoLibrary uniqueInstance versionString isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testFreetype [

	self assert: FT2Library current libraryVersion isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testHarfbuzz [

	self assert: AeHarfbuzzLibrary uniqueInstance versionString isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testLibArchive [

	self assert: LibArchive uniqueInstance version_string isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testLibgitVersion [

	self assert: LGitLibrary uniqueInstance version isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testSDL2Version [

	self assert: SDL2 version isNotNil
]

{ #category : 'tests' }
TVVersionTest >> testSDL3Version [

	self assert: SDL3Library uniqueInstance getVersion isNotNil
]
