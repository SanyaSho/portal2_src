#-----------------------------------------------------------------------------
#	fow
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( FOW_SOURCE_FILES )
BEGIN_SRC( FOW_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"fow.cpp"
			"fow_2dplane.cpp"
			"fow_horizontalslice.cpp"
			"fow_lineoccluder.cpp"
			"fow_radiusoccluder.cpp"
			"fow_trisoup.cpp"
			"fow_viewer.cpp"
		#}
	)
END_SRC( FOW_SOURCE_FILES "Source Files" )

set( FOW_HEADER_FILES )
BEGIN_SRC( FOW_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/fow/fow.h"
			"fow_2dplane.h"
			"fow_horizontalslice.h"
			"fow_lineoccluder.h"
			"fow_radiusoccluder.h"
			"fow_trisoup.h"
			"fow_viewer.h"
		#}
	)
END_SRC( FOW_HEADER_FILES "Header Files" )

add_object(
	TARGET fow
	STATIC
	SOURCES ${FOW_SOURCE_FILES} ${FOW_HEADER_FILES}
)

target_include_directories(
	fow PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/public/fow"
)
