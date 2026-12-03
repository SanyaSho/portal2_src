#-----------------------------------------------------------------------------
#	puzzlemaker_lib
#
#	Project Script
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

set( PUZZLEMAKER_LIB_SOURCE_FILES )
BEGIN_SRC( PUZZLEMAKER_LIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"puzzlemaker_stub.cpp"
		#}
	)
END_SRC( PUZZLEMAKER_LIB_SOURCE_FILES "Source Files" )

set( PUZZLEMAKER_LIB_HEADER_FILES )
BEGIN_SRC( PUZZLEMAKER_LIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/puzzlemaker/puzzlemaker.h"
		#}
	)
END_SRC( PUZZLEMAKER_LIB_HEADER_FILES "Header Files" )

add_object(
	TARGET puzzlemaker_lib
	STATIC
	SOURCES ${PUZZLEMAKER_LIB_SOURCE_FILES} ${PUZZLEMAKER_LIB_HEADER_FILES}
)

target_include_directories(
	puzzlemaker_lib PRIVATE

	"${SRCDIR}/public/puzzlemaker"
)

target_compile_definitions(
	puzzlemaker_lib PRIVATE

	PORTAL2_PUZZLEMAKER
)
