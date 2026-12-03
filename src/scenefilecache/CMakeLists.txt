#-----------------------------------------------------------------------------
#	scenefilecache
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SCENEFILECACHE_SOURCE_FILES )
BEGIN_SRC( SCENEFILECACHE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"scenefilecache.cpp"
		#}
	)
END_SRC( SCENEFILECACHE_SOURCE_FILES "Source Files" )

set( SCENEFILECACHE_HEADER_FILES )
BEGIN_SRC( SCENEFILECACHE_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/scenefilecache/iscenefilecache.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
		#}
	)
END_SRC( SCENEFILECACHE_HEADER_FILES "Public Header Files" )

add_object(
	TARGET scenefilecache
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SCENEFILECACHE_SOURCE_FILES} ${SCENEFILECACHE_HEADER_FILES}
)

target_include_directories(
	scenefilecache PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	scenefilecache PRIVATE

	_WINDOWS
	PROTECTED_THINGS_ENABLE
)

target_link_libraries(
	scenefilecache PRIVATE

	$<${IS_OSX}:iconv>
)
