#-----------------------------------------------------------------------------
#	vgui_surfacelib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VGUI_SURFACELIB_SOURCE_FILES )
BEGIN_SRC( VGUI_SURFACELIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"bitmapfont.cpp"
			"fontamalgam.cpp"
			"fontmanager.cpp"
			"fonteffects.cpp"
			"fonteffects.h"
			"fonttexturecache.cpp"
			"texturedictionary.cpp"
			"$<${IS_WINDOWS}:win32font.cpp>"
			"$<${IS_X360}:win32font_x360.cpp>"
			"$<${IS_PS3}:ps3font.cpp>"
			"$<${IS_OSX}:osxfont.cpp>"
			"$<${IS_LINUX}:linuxfont.cpp>"
		#}
	)
END_SRC( VGUI_SURFACELIB_SOURCE_FILES "Source Files" )

set( VGUI_SURFACELIB_HEADER_FILES )
BEGIN_SRC( VGUI_SURFACELIB_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/common/vgui_surfacelib/bitmapfont.h"
			"${SRCDIR}/common/vgui_surfacelib/fontamalgam.h"
			"${SRCDIR}/common/vgui_surfacelib/fontmanager.h"
			"${SRCDIR}/common/vgui_surfacelib/fonttexturecache.h"
			"${SRCDIR}/common/vgui_surfacelib/ifontsurface.h"
			"${SRCDIR}/common/vgui_surfacelib/texturedictionary.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/common/vgui_surfacelib/vguifont.h"
			"$<${IS_WINDOWS}:${SRCDIR}/common/vgui_surfacelib/Win32Font.h>"
			"$<${IS_PS3}:${SRCDIR}/common/vgui_surfacelib/ps3font.h>"
			"$<${IS_OSX}:${SRCDIR}/common/vgui_surfacelib/osxfont.h>"
		#}
	)
END_SRC( VGUI_SURFACELIB_HEADER_FILES "Public Header Files" )

add_object(
	TARGET vgui_surfacelib
	STATIC
	SOURCES ${VGUI_SURFACELIB_SOURCE_FILES} ${VGUI_SURFACELIB_HEADER_FILES}
)

target_include_directories(
	vgui_surfacelib PRIVATE

	"${FREETYPE_INCLUDE_DIRS}"
)
