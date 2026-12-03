#-----------------------------------------------------------------------------
#	launcher
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( LAUNCHER_SOURCE_FILES )
BEGIN_SRC( LAUNCHER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/filesystem_init.cpp"
			"launcher.cpp"
			"reslistgenerator.cpp"
			"$<${IS_PS3}:prx.cpp>"
		#}
	)
END_SRC( LAUNCHER_SOURCE_FILES "Source Files" )

set( LAUNCHER_HEADER_FILES )
BEGIN_SRC( LAUNCHER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/common/engine_launcher_api.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/icommandline.h"
			"ifilesystem.h"
			"${SRCDIR}/public/vgui/ihtml.h"
			"${SRCDIR}/public/vgui/iimage.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/vgui/isurface.h"
			"${SRCDIR}/public/vgui/keycode.h"
			"${SRCDIR}/public/tier0/mem.h"
			"${SRCDIR}/public/tier0/memalloc.h"
			"${SRCDIR}/public/vgui/mousecode.h"
			"${SRCDIR}/public/tier0/platform.h"
			"reslistgenerator.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/vgui/vgui.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
		#}
	)
END_SRC( LAUNCHER_HEADER_FILES "Header Files" )

if( ${IS_PS3} )
set(
	LAUNCHER_EXCLUDE_SOURCE_LIST

	"${SRCDIR}/common/ps3/prx.cpp" # PS3
)
else()
set(
	LAUNCHER_EXCLUDE_SOURCE_LIST
)
endif()

add_object(
	TARGET launcher
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE ${LAUNCHER_EXCLUDE_SOURCE_LIST}
	SOURCES ${LAUNCHER_SOURCE_FILES} ${LAUNCHER_HEADER_FILES}
)

target_compile_definitions(
	launcher PRIVATE

	LAUNCHERONLY
)

target_link_libraries(
	launcher PRIVATE

	$<${IS_WINDOWS}:shlwapi;winmm;wsock32;odbc32;odbccp32>
	$<${IS_OSX}:${CARBON_LIBRARY};${APPKIT_LIBRARY};${OPENGL_LIBRARY};${IOKIT_LIBRARY}>
	$<${IS_OSX}:iconv>
	#SDL2 #[$LINUXALL]

	$<$<AND:$<CONFIG:Debug>,${IS_X360}>:Xonlined>

	$<$<AND:$<CONFIG:Release>,${IS_X360}>:Xonline>

	appframework
	tier2
	tier3

	#steam_api
	$<${USE_GL}:togl> #[!$IS_LIB_PROJECT && $GL]
)

if( ${USE_SDL} )
target_use_sdl2( launcher )
endif()

target_use_steamapi( launcher )

##
## TODO - launcher.vpc
##

#	$General
#	{
#		$AdditionalProjectDependencies	"$BASE;togl" [$OSXALL && $SDL]
#	}

#		// We run from the ./game dir, but want to look in the ./game/bin directory when loading libraries.
#		//   To dump rpath/runpath of a library, use "chrpath --list blah.so" or "objdump -x blah.so" or "readelf -d bin/launcher.so"
#		$GCC_ExtraLinkerFlags		"-Wl,--enable-new-dtags -Wl,-z,origin -Wl,-rpath,'$$ORIGIN' -L/usr/lib32 -L/usr/lib" [$LINUXALL]
