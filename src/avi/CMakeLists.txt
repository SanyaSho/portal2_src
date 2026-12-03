#-----------------------------------------------------------------------------
#	valve_avi
#
#	Project Script
#
# MGP 4/010 Updated to support Quicktime on OSX.  Win32 builds can optionally
#   be enabled for cross platform work if quickTime is installed on the Win32
#   PC.
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( QUICKTIME_VIDEO 0 )

set( VALVE_AVI_SOURCE_FILES )
BEGIN_SRC( VALVE_AVI_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"$<${IS_WINDOWS}:avi.cpp>"
			"$<${IS_OSX}:avi_osx.cpp>"
			"$<$<NOT:${IS_OSX}>:bink.cpp>"
			"$<$<OR:${QUICKTIME_VIDEO},${QUICKTIME_WINDOWS}>:quicktime.cpp>"
		#}
	)
END_SRC( VALVE_AVI_SOURCE_FILES "Source Files" )

set( VALVE_AVI_HEADER_FILES )
BEGIN_SRC( VALVE_AVI_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"avi.h"
			"quicktime.h"
#			"${SRCDIR}/BinkSDK/bink.h"
			"${SRCDIR}/public/pixelwriter.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface"
		SOURCES
		#{
			"${SRCDIR}/public/avi/iavi.h"
			"${SRCDIR}/public/avi/ibik.h"
			"${SRCDIR}/public/avi/iquicktime.h"
		#}
	)
END_SRC( VALVE_AVI_HEADER_FILES "Header Files" )

add_object(
	TARGET valve_avi
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VALVE_AVI_SOURCE_FILES} ${VALVE_AVI_HEADER_FILES}
)

target_include_directories(
	valve_avi PRIVATE

	# Win32 - need to point to Quicktime 7 for Win SDK directory so that dependant includes will work
	$<${QUICKTIME_WINDOWS}:${SRCDIR}/common/quicktime_win32>
	$<${IS_WINDOWS}:${SRCDIR}/thirdparty/dxsdk/Include>
	$<${IS_LINUX}:${SRCDIR}/thirdparty/sdl/include>
	$<${IS_LINUX}:${SRCDIR}/thirdparty/sdl_mixer>
)

target_link_directories(
	valve_avi PRIVATE

	$<${IS_WINDOWS}:${SRCDIR}/dxsdk/Lib${PLATFORM_SUBDIR}>
	#$<${IS_LINUX}:${SRCDIR}/thirdparty/sdl/build/.libs>
)

target_link_libraries(
	valve_avi PRIVATE

	$<${IS_WINDOWS}:vfw32>
	$<${IS_OSX}:iconv>
	#$<${IS_OSX}:${QUICKTIME_LIBRARY};${CARBON_LIBRARY}>
	$<${IS_OSX}:${CARBON_LIBRARY}>

	tier2
	tier3

	$<${QUICKTIME_WINDOWS}:${SRCDIR}/lib/common/quicktime/QTMLClient.lib>
	$<${QUICKTIME_WINDOWS}:dsound>
	$<${QUICKTIME_WINDOWS}:dxguid>
	$<${IS_LINUX}:${SRCDIR}/lib/common/libSDL2_mixer.a>
)

if( ${IS_LINUX} ) # OSX does not need SDL2 for this library
target_use_sdl2( valve_avi )
endif()
