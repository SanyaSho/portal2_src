#-----------------------------------------------------------------------------
#	dedicated
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DEDICATED_SOURCE_FILES )
BEGIN_SRC( DEDICATED_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"dedicated.rc"
			"$<${IS_POSIX}:sys_linux.cpp>"
			"filesystem.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/common/netapi.cpp"
			"${SRCDIR}/common/steamappstartup.cpp"
			"sys_common.cpp"
			"sys_ded.cpp"
			"sys_subproc.cpp"
			"$<${IS_WINDOWS}:sys_windows.cpp>"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$AdditionalOptions					"/EHa"
			#			$EnableC++Exceptions				"Yes (/EHsc)"
			#		}
			#	}
			#}
		#}
	)

	SRC_GRP(
		SUBGROUP "Console"
		SOURCES
		#{
			"console/conproc.cpp"
			"console/textconsole.cpp"
			"$<${IS_POSIX}:console/textconsoleunix.cpp>"
			"$<${IS_WINDOWS}:console/textconsolewin32.cpp>"
		#}
	)

	SRC_GRP(
		SUBGROUP "VGUI"
		SOURCES
		#{
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:vgui/createmultiplayergameserverpage.cpp>"
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:vgui/mainpanel.cpp>"
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:${SRCDIR}/public/vgui_controls/vgui_controls.cpp>"
			"$<$<OR:${IS_WINDOWS},${IS_POSIX}>:vgui/vguihelpers.cpp>"
		#}
	)

	SRC_GRP(
		SUBGROUP "FileSystem"
		SOURCES
		#{
			"${SRCDIR}/filesystem/filetracker.cpp"
			"${SRCDIR}/filesystem/basefilesystem.cpp"
			"${SRCDIR}/filesystem/basefilesystemasync.cpp"
			"${SRCDIR}/filesystem/filesystem_stdio.cpp"
			"${SRCDIR}/filesystem/filesystem_steam.cpp"
			"${SRCDIR}/filesystem/filesystemasync.cpp"
			"${SRCDIR}/public/zip_utils.cpp"
			"$<${IS_POSIX}:${SRCDIR}/filesystem/linux_support.cpp>"
		#}
	)
END_SRC( DEDICATED_SOURCE_FILES "Source Files" )

set( DEDICATED_HEADER_FILES )
BEGIN_SRC( DEDICATED_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/filesystem/filetracker.h"
			"${SRCDIR}/filesystem/threadsaferefcountedobject.h"
			"${SRCDIR}/public/ifilelist.h"
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"dedicated.h"
			"${SRCDIR}/public/engine_hlds_api.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/common/iadminserver.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/icommandline.h"
			"${SRCDIR}/public/idedicatedexports.h"
			"${SRCDIR}/common/imanageserver.h"
			"${SRCDIR}/public/tier1/interface.h"
			"isys.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/common/netapi.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/common/steamappstartup.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Console Headers"
		SOURCES
		#{
			"console/conproc.h"
			"${SRCDIR}/common/iobjectcontainer.h"
			"console/textconsole.h"
			"console/textconsolewin32.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "VGUI Headers"
		SOURCES
		#{
			"vgui/createmultiplayergameserverpage.h"
			"vgui/mainpanel.h"
			"vgui/vguihelpers.h"
		#}
	)
END_SRC( DEDICATED_HEADER_FILES "Header Files" )

add_object(
	TARGET dedicated
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${DEDICATED_SOURCE_FILES} ${DEDICATED_HEADER_FILES}
)

target_include_directories(
	dedicated PRIVATE

	"."
	"${SRCDIR}/engine"
)

target_compile_definitions(
	dedicated PRIVATE

	DEDICATED
	LAUNCHERONLY
)

target_link_libraries(
	dedicated PRIVATE

	$<${IS_WINDOWS}:wsock32;odbc32;odbccp32;winmm>
	$<${IS_OSX}:${APPKIT_LIBRARY}>
	$<${IS_OSX}:iconv>

	appframework
	dmxloader
	#steam_api
	mathlib
	tier2
	tier3
	vpklib
	$<$<OR:${IS_WINDOWS},${IS_OSX}>:vgui_controls>
)

target_use_steamapi( dedicated )
