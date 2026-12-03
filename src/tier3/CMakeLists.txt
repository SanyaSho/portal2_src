#-----------------------------------------------------------------------------
#	tier3
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( TIER3_SOURCE_FILES )
BEGIN_SRC( TIER3_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"tier3.cpp"
			"mdlutils.cpp"
			"choreoutils.cpp"
			"scenetokenprocessor.cpp"
			"studiohdrstub.cpp"
		#}
	)
END_SRC( TIER3_SOURCE_FILES "Source Files" )

set( TIER3_HEADER_FILES )
BEGIN_SRC( TIER3_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier3/tier3.h"
			"${SRCDIR}/public/tier3/mdlutils.h"
			"${SRCDIR}/public/tier3/choreoutils.h"
			"${SRCDIR}/public/tier3/scenetokenprocessor.h"
		#}
	)
END_SRC( TIER3_HEADER_FILES "Header Files" )

add_object(
	TARGET tier3
	STATIC
	SOURCES ${TIER3_SOURCE_FILES} ${TIER3_HEADER_FILES}
)
