#-----------------------------------------------------------------------------
#	vpklib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VPKLIB_SOURCE_FILES )
BEGIN_SRC( VPKLIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"packedstore.cpp"
		#}
	)
END_SRC( VPKLIB_SOURCE_FILES "Source Files" )

set( VPKLIB_HEADER_FILES )
BEGIN_SRC( VPKLIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/vpklib/packedstore.h"
			"packedstore_internal.h"
		#}
	)
END_SRC( VPKLIB_HEADER_FILES "Header Files" )

add_object(
	TARGET vpklib
	STATIC
	SOURCES ${VPKLIB_SOURCE_FILES} ${VPKLIB_HEADER_FILES}
)
