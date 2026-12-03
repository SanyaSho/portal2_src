#-----------------------------------------------------------------------------
#	bzip2
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( BZIP2_SOURCE_FILES )
BEGIN_SRC( BZIP2_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"blocksort.c"
			"bzip2.c"
			"bzlib.c"
			"compress.c"
			"crctable.c"
			"decompress.c"
			"huffman.c"
			"randtable.c"
		#}
	)
END_SRC( BZIP2_SOURCE_FILES "Source Files" )

set( BZIP2_HEADER_FILES )
BEGIN_SRC( BZIP2_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"bzlib.h"
			"bzlib_private.h"
		#}
	)
END_SRC( BZIP2_HEADER_FILES "Header Files" )

add_object(
	TARGET bzip2
	STATIC
	PROPERTY_FOLDER "Utils//Static Libs"
	SOURCES ${BZIP2_SOURCE_FILES} ${BZIP2_HEADER_FILES}
)

target_compile_definitions(
	bzip2 PRIVATE

	$<${IS_PS3}:_PS3>
)
