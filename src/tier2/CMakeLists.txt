#-----------------------------------------------------------------------------
#	tier2
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( TIER2_SOURCE_FILES )
BEGIN_SRC( TIER2_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"beamsegdraw.cpp"
			"defaultfilesystem.cpp"
			"fileutils.cpp"
			"keybindings.cpp"
			"${SRCDIR}/public/map_utils.cpp"
			"${SRCDIR}/public/materialsystem/MaterialSystemUtil.cpp"
			"meshutils.cpp"
			"p4helpers.cpp"
			"renderutils.cpp"
			"riff.cpp"
			"soundutils.cpp"
			"tier2.cpp"
			"tier2_logging.cpp"
			"tokenreader.cpp"
			"util_init.cpp"
			"utlstreambuffer.cpp"
			"vconfig.cpp"
			"schemaclassbinding.cpp"
			"socketcreator.cpp"
			"resourceprecacher.cpp"
			"interval.cpp"
		#}
	)
END_SRC( TIER2_SOURCE_FILES "Source Files" )

set( TIER2_HEADER_FILES )
BEGIN_SRC( TIER2_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier2/beamsegdraw.h"
			"${SRCDIR}/public/tier2/fileutils.h"
			"${SRCDIR}/public/tier2/meshutils.h"
			"${SRCDIR}/public/tier2/keybindings.h"
			"${SRCDIR}/public/tier2/renderutils.h"
			"${SRCDIR}/public/tier2/riff.h"
			"${SRCDIR}/public/tier2/socketcreator.h"
			"${SRCDIR}/public/tier2/soundutils.h"
			"${SRCDIR}/public/tier2/tier2.h"
			"${SRCDIR}/public/tier2/tier2_logging.h"
			"${SRCDIR}/public/tier2/tokenreader.h"
			"${SRCDIR}/public/tier2/utlstreambuffer.h"
			"${SRCDIR}/public/tier2/resourceprecacher.h"
			"${SRCDIR}/public/tier2/interval.h"
		#}
	)
END_SRC( TIER2_HEADER_FILES "Public Header Files" )

add_object(
	TARGET tier2
	STATIC
	SOURCES ${TIER2_SOURCE_FILES} ${TIER2_HEADER_FILES}
)

target_include_directories(
	tier2 PRIVATE

	"${SRCDIR}/public/tier2"
)
