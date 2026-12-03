#-----------------------------------------------------------------------------
#	videocfg
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VIDEOCFG_SOURCE_FILES )
BEGIN_SRC( VIDEOCFG_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"videocfg.cpp"
		#}
	)
END_SRC( VIDEOCFG_SOURCE_FILES "Source Files" )

set( VIDEOCFG_HEADER_FILES )
BEGIN_SRC( VIDEOCFG_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/videocfg/videocfg.h"
		#}
	)
END_SRC( VIDEOCFG_HEADER_FILES "Header Files" )

add_object(
	TARGET videocfg
	STATIC
	SOURCES ${VIDEOCFG_SOURCE_FILES} ${VIDEOCFG_HEADER_FILES}
)

target_include_directories(
	videocfg PRIVATE

	"${SRCDIR}/public/videocfg"
)
