Class {
	#name : 'TVLibraryLocationTest',
	#superclass : 'TestCase',
	#category : 'ThirdParty-Validator',
	#package : 'ThirdParty-Validator'
}

{ #category : 'asserting' }
TVLibraryLocationTest >> assertLibraryInVM: aLibraryClass [ 
	
	| libraryName libraryRef vmDirectory vmDirectoryString |
	
	libraryName := aLibraryClass uniqueInstance libraryName.
	libraryRef := libraryName asFileReference.
	vmDirectoryString := Smalltalk vm directory.
	vmDirectory := vmDirectoryString asFileReference.
	
	libraryRef isRelative ifTrue: [ 
		libraryRef := (OSPlatform current ffiLibraryFinder findLibrary: libraryName) asFileReference ].
	
	self assert: libraryRef isAbsolute.
	
	self assert: (vmDirectory containsReference: libraryRef) description: libraryName , ' is outside vm directory ', vmDirectoryString .
]

{ #category : 'tests' }
TVLibraryLocationTest >> testAlexandrieCairo [

	self assertLibraryInVM: AeCairoLibrary
]

{ #category : 'tests' }
TVLibraryLocationTest >> testAlexandrieFreeType [

	self assertLibraryInVM: AeFreeTypeLibrary 
]

{ #category : 'tests' }
TVLibraryLocationTest >> testCairo [

	self assertLibraryInVM: CairoLibrary
]

{ #category : 'tests' }
TVLibraryLocationTest >> testFreetype [

	self assertLibraryInVM: FT2FFILibrary
]

{ #category : 'tests' }
TVLibraryLocationTest >> testHarfbuzz [

	self assertLibraryInVM: AeHarfbuzzLibrary
]

{ #category : 'tests' }
TVLibraryLocationTest >> testLibArchive [

	self assertLibraryInVM: LibArchive
]

{ #category : 'tests' }
TVLibraryLocationTest >> testLibgit [

	self assertLibraryInVM: LGitLibrary
]

{ #category : 'tests' }
TVLibraryLocationTest >> testSDL2 [

	self assertLibraryInVM: SDL2Library 
]

{ #category : 'tests' }
TVLibraryLocationTest >> testSDL3 [

	self assertLibraryInVM: SDL3Library
]
