#-----------------------------------------------------------------------------
#	datacache
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DATACACHE_SOURCE_FILES )
BEGIN_SRC( DATACACHE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"datacache.cpp"
			"mdlcache.cpp"
			"resourceaccesscontrol.cpp"
			"precachesystem.cpp"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/studio_virtualmodel.cpp"
			"${SRCDIR}/common/studiobyteswap.cpp"
			"${SRCDIR}/utils/common/datalinker.cpp"
		#}
	)
END_SRC( DATACACHE_SOURCE_FILES "Source Files" )

set( DATACACHE_HEADER_FILES )
BEGIN_SRC( DATACACHE_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"datacache.h"
			"datacache_common.h"
			"${SRCDIR}/public/studio.h"
			"${SRCDIR}/common/studiobyteswap.h"
			"${SRCDIR}/utils/common/datalinker.h"
		#}
	)
END_SRC( DATACACHE_HEADER_FILES "Header Files" )

BEGIN_SRC( DATACACHE_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/datacache/idatacache.h"
			"${SRCDIR}/public/datacache/imdlcache.h"
			"${SRCDIR}/public/datacache/iresourceaccesscontrol.h"
			"${SRCDIR}/public/datacache/iprecachesystem.h"
			"${SRCDIR}/public/vcollide.h"
		#}
	)
END_SRC( DATACACHE_HEADER_FILES "Interface" )

add_object(
	TARGET datacache
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${DATACACHE_SOURCE_FILES} ${DATACACHE_HEADER_FILES}
)

target_compile_definitions(
	datacache PRIVATE

	MDLCACHE_DLL_EXPORT
)

if( ${PS3SDKINSTALLED} )
target_include_directories(
	datacache PRIVATE

	"${SRCDIR}/ps3sdk/cell/host-common/include"
	"${SRCDIR}/ps3sdk/cell/target/common/include"
)

target_link_directories(
	datacache PRIVATE

	"${SRCDIR}/ps3sdk/cell/host-win32/lib"
)

target_link_libraries(
	datacache PRIVATE

	libedgegeomtool.Release.Win32.vs8
)
endif()

target_link_libraries(
	datacache PRIVATE

	$<${IS_OSX}:iconv>

	tier2
	tier3
)
