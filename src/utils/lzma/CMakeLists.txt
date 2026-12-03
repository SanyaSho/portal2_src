#-----------------------------------------------------------------------------
#	lzma
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( LZMA_SOURCE_FILES )
BEGIN_SRC( LZMA_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"lzma.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "7Zip Common"
		SOURCES
		#{
			"C/7zip/Common/OutBuffer.cpp"
			"C/7zip/Common/OutBuffer.h"
			"C/7zip/Common/StreamUtils.cpp"
			"C/7zip/Common/StreamUtils.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common"
		SOURCES
		#{
			"C/Common/Alloc.cpp"
			"C/Common/Alloc.h"
			"C/Common/CRC.cpp"
			"C/Common/CRC.h"
			"C/Common/Defs.h"
			"C/Common/MyCom.h"
			"C/Common/MyWindows.h"
			"C/Common/Types.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//LZ"
		SOURCES
		#{
			"C/7zip/Compress/LZ/IMatchFinder.h"
			"C/7zip/Compress/LZ/LZInWindow.cpp"
			"C/7zip/Compress/LZ/LZInWindow.h"
			"C/7zip/Compress/LZ/LZOutWindow.cpp"
			"C/7zip/Compress/LZ/LZOutWindow.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//LZ//BT"
		SOURCES
		#{
			"C/7zip/Compress/LZ/BinTree/BinTree.h"
			"C/7zip/Compress/LZ/BinTree/BinTree2.h"
			"C/7zip/Compress/LZ/BinTree/BinTree3.h"
			"C/7zip/Compress/LZ/BinTree/BinTree3Z.h"
			"C/7zip/Compress/LZ/BinTree/BinTree4.h"
			"C/7zip/Compress/LZ/BinTree/BinTreeMain.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//LZ//HC"
		SOURCES
		#{
			"C/7zip/Compress/LZ/HashChain/HC4.h"
			"C/7zip/Compress/LZ/HashChain/HCMain.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//LZMA"
		SOURCES
		#{
			"C/7zip/Compress/LZMA/LZMA.h"
			"C/7zip/Compress/LZMA/LZMADecoder.cpp"
			"C/7zip/Compress/LZMA/LZMADecoder.h"
			"C/7zip/Compress/LZMA/LZMAEncoder.cpp"
			"C/7zip/Compress/LZMA/LZMAEncoder.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//LZMA_C"
		SOURCES
		#{
			"C/7zip/Compress/LZMA_C/LzmaDecode.c"
			"C/7zip/Compress/LZMA_C/LzmaDecode.h"
			"C/7zip/Compress/LZMA_C/LzmaTypes.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Compress//RangeColor"
		SOURCES
		#{
			"C/7zip/Compress/RangeCoder/RangeCoder.h"
			"C/7zip/Compress/RangeCoder/RangeCoderBit.cpp"
			"C/7zip/Compress/RangeCoder/RangeCoderBit.h"
			"C/7zip/Compress/RangeCoder/RangeCoderBitTree.h"
			"C/7zip/Compress/RangeCoder/RangeCoderOpt.h"
		#}
	)
END_SRC( LZMA_SOURCE_FILES "Source Files" )

add_object(
	TARGET lzma
	STATIC
	PROPERTY_FOLDER "Utils//Static Libs"
	SOURCES ${LZMA_SOURCE_FILES}
)

if( ${IS_WINDOWS} )
	# HACK - VPC compiles all C files as C++, and we have an outdated LZMA SDK from 2006 which doesn't explicit that LzmaDecode() is a C function
	set_source_files_properties(
		"C/7zip/Compress/LZMA_C/LzmaDecode.c"
		PROPERTIES COMPILE_OPTIONS "/TP"
	)
endif()

target_include_directories(
	lzma PRIVATE

	"C"
)

target_compile_definitions(
	lzma PRIVATE

	_NO_EXCEPTIONS
	_LZMA_PROB32
)
