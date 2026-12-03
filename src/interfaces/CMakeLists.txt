#-----------------------------------------------------------------------------
#	interfaces
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( INTERFACES_SOURCE_FILES )
BEGIN_SRC( INTERFACES_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"interfaces.cpp"
		#}
	)
END_SRC( INTERFACES_SOURCE_FILES "Source Files" )

set( INTERFACES_HEADER_FILES )
BEGIN_SRC( INTERFACES_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/interfaces/interfaces.h"
		#}
	)
END_SRC( INTERFACES_HEADER_FILES "Public Header Files" )

add_object(
	TARGET interfaces
	STATIC
	SOURCES ${INTERFACES_SOURCE_FILES} ${INTERFACES_HEADER_FILES}
)
