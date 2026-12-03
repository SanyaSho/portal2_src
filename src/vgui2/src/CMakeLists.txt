#-----------------------------------------------------------------------------
#	vgui_dll
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VGUI_DLL_SOURCE_FILES )
BEGIN_SRC( VGUI_DLL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bitmap.cpp"
			"border.cpp"
			"scalableimageborder.cpp"
			"imageborder.cpp"
			"fileimage.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"$<${IS_WINDOWS}:htmlwindow.cpp>"
			"$<$<OR:${IS_WINDOWS},${IS_X360},${IS_PS3},${IS_LINUX}>:inputwin32.cpp>"
			"$<${IS_OSX}:inputosx.cpp>"
			"memorybitmap.cpp"
			"memorybitmap.h"
			"messagelistener.cpp"
			"scheme.cpp"
			"$<${IS_WINDOWS}:Surface.cpp>"
			"$<$<OR:${IS_WINDOWS},${IS_X360},${IS_PS3}>:System.cpp>"
			"$<${IS_POSIX}:system_posix.cpp>"
			"${SRCDIR}/public/unicodefilehelpers.cpp"
			"vgui.cpp"
			"vgui_internal.cpp"
			"vgui_key_translation.cpp"
			"vpanel.cpp"
			"vpanelwrapper.cpp"
			"keyrepeat.cpp"
		#}
	)
END_SRC( VGUI_DLL_SOURCE_FILES "Source Files" )

set( VGUI_DLL_HEADER_FILES )
BEGIN_SRC( VGUI_DLL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"bitmap.h"
			"fileimage.h"
			"imessagelistener.h"
			"vgui_internal.h"
			"vgui_key_translation.h"
			"vpanel.h"
		#}
	)
END_SRC( VGUI_DLL_HEADER_FILES "Header Files" )

BEGIN_SRC( VGUI_DLL_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/color.h"
			"${SRCDIR}/public/vgui/Cursor.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/common/vgui_surfacelib/fontamalgam.h"
			"${SRCDIR}/common/vgui_surfacelib/fontmanager.h"
			"${SRCDIR}/common/vgui/htmlwindow.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/vgui/keycode.h"
			"${SRCDIR}/common/steambootstrapper.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/unicodefilehelpers.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlpriorityqueue.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/vgui/vgui.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"$<$<OR:${IS_WINDOWS},${IS_X360},${IS_PS3},${IS_LINUX}>:${SRCDIR}/common/vgui_surfacelib/win32font.h>"
			"$<${IS_OSX}:${SRCDIR}/common/vgui_surfacelib/OSXFont.h>"
			"${SRCDIR}/public/vgui/keyrepeat.h"
		#}
	)
END_SRC( VGUI_DLL_HEADER_FILES "Public Header Files" )

BEGIN_SRC( VGUI_DLL_HEADER_FILES "Interfaces" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/vgui/iborder.h"
			"${SRCDIR}/public/vgui/iclientpanel.h"
			"${SRCDIR}/public/vgui/ihtml.h"
			"${SRCDIR}/public/vgui/iimage.h"
			"${SRCDIR}/public/vgui/iinput.h"
			"${SRCDIR}/public/vgui/ilocalize.h"
			"${SRCDIR}/public/vgui/ipanel.h"
			"${SRCDIR}/public/vgui/ischeme.h"
			"${SRCDIR}/public/vgui/ischemesurface.h"
			"${SRCDIR}/public/vgui/isurface.h"
			"${SRCDIR}/public/vgui/isystem.h"
			"${SRCDIR}/public/vgui/ivgui.h"
			"${SRCDIR}/public/vgui/ivguimatinfo.h"
			"${SRCDIR}/public/vgui/ivguimatinfovar.h"
			"vgui_border.h"
			"scalableimageborder.h"
			"imageborder.h"
		#}
	)
END_SRC( VGUI_DLL_HEADER_FILES "Interfaces" )

add_object(
	TARGET vgui2
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VGUI_DLL_SOURCE_FILES} ${VGUI_DLL_HEADER_FILES}
)

target_include_directories(
	vgui2 PRIVATE

	"${FREETYPE_INCLUDE_DIRS}"

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	vgui2 PRIVATE

	DONT_PROTECT_FILEIO_FUNCTIONS
)

target_link_libraries(
	vgui2 PRIVATE

	$<${IS_WINDOWS}:Imm32;Shlwapi;odbc32;odbccp32;winmm>
	$<${IS_OSX}:iconv>
	$<${IS_OSX}:${CARBON_LIBRARY}>

	vgui_surfacelib
	tier2
	tier3
)

if( ${USE_SDL} )
target_use_sdl2( vgui2 )
endif()
