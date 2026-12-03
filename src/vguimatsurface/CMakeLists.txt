#-----------------------------------------------------------------------------
#	vguimatsurface
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VGUIMATSURFACE_SOURCE_FILES )
BEGIN_SRC( VGUIMATSURFACE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"clip2d.cpp"
			"cursor.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"input.cpp"
			"matsystemsurface.cpp"
			"$<${IS_WINDOWS}:memorybitmap.cpp>"
			"$<${IS_WINDOWS}:${SRCDIR}/vgui2/src/htmlwindow.cpp>"
			"$<$<NOT:$<OR:${IS_PS3},${IS_X360}>>:${SRCDIR}/vgui2/src/chromehtmlwindow.cpp>"
			"${SRCDIR}/vgui2/src/vgui_key_translation.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
		#}
	)
END_SRC( VGUIMATSURFACE_SOURCE_FILES "Source Files" )

set( VGUIMATSURFACE_HEADER_FILES )
BEGIN_SRC( VGUIMATSURFACE_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"clip2d.h"
			"cursor.h"
			"input.h"
			"$<${IS_WINDOWS}:memorybitmap.h>"
			"vguimatsurface.h"
			"matsystemsurface.h"
			"${SRCDIR}/vgui2/src/vgui_key_translation.h"
		#}
	)
END_SRC( VGUIMATSURFACE_HEADER_FILES "Header Files" )

BEGIN_SRC( VGUIMATSURFACE_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/tier1/characterset.h"
			"${SRCDIR}/public/tier1/checksum_crc.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/FileSystem.h"
			"${SRCDIR}/public/filesystem_helpers.h"
			"${SRCDIR}/common/vgui_surfacelib/FontAmalgam.h"
			"${SRCDIR}/common/vgui_surfacelib/FontManager.h"
			"$<${IS_WINDOWS}:${SRCDIR}/common/vgui/HtmlWindow.h>"
			"${SRCDIR}/common/vgui/ChromeHtmlWindow.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialsystem.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/vguimatsurface/imatsystemsurface.h"
			"${SRCDIR}/public/materialsystem/imesh.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/materialsystem/itexture.h"
			"${SRCDIR}/public/pixelwriter.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/common/vgui_surfacelib/texturedictionary.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/vtf/vtf.h"
			"${SRCDIR}/common/vgui_surfacelib/win32font.h"
		#}
	)
END_SRC( VGUIMATSURFACE_HEADER_FILES "Public Header Files" )


add_object(
	TARGET vguimatsurface
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VGUIMATSURFACE_SOURCE_FILES} ${VGUIMATSURFACE_HEADER_FILES}
)

target_include_directories(
	vguimatsurface PRIVATE

	"${FREETYPE_INCLUDE_DIRS}"

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	vguimatsurface PRIVATE

	fopen=dont_use_fopen
	BENCHMARK
	VGUIMATSURFACE_DLL_EXPORT
	GAMEUI_EXPORTS
	DONT_PROTECT_FILEIO_FUNCTIONS
	PROTECTED_THINGS_ENABLE

	# !VS2010
	#$<${IS_WINDOWS}:ENABLE_HTMLWINDOW>
	#$<${IS_WINDOWS}:ENABLE_CHROMEHTMLWINDOW>

	$<${IS_OSX}:ENABLE_CHROMEHTMLWINDOW>
)

target_link_libraries(
	vguimatsurface PRIVATE

	$<${IS_OSX}:iconv>
	$<${IS_OSX}:${CARBON_LIBRARY}>

	bitmap
	mathlib
	tier2
	tier3
	vgui_controls
	vgui_surfacelib
	dmxloader

	#$Lib SDL2 [$WIN32 && $GL]
)

if( ${IS_LINUX} )
target_link_libraries(
	vguimatsurface PRIVATE

	Freetype::Freetype
	Fontconfig::Fontconfig
)
endif()

if( ${USE_SDL} )
target_use_sdl2( vguimatsurface )
endif()

##
## CMAKETODO - vguimatsurface.vpc
##

#		$File "$SRCDIR\lib\$PLATFORM\release\libcef.lib" [$WIN32]
#		{
#			$Configuration "Debug"
#			{
#				$ExcludedFromBuild	"Yes"
#			}
#		}
#		$File "$SRCDIR\lib\$PLATFORM\debug\libcef.lib" [$WIN32]
#		{
#			$Configuration "Release"
#			{
#				$ExcludedFromBuild "Yes"
#			}
#		}
#		$File "$SRCDIR\lib\$PLATFORM\release\libcef_dll_wrapper.lib" [$WIN32]
#		{
#			$Configuration "Debug"
#			{
#				$ExcludedFromBuild	"Yes"
#			}
#		}
#		$File "$SRCDIR\lib\$PLATFORM\debug\libcef_dll_wrapper.lib" [$WIN32]
#		{
#			$Configuration "Release"
#			{
#				$ExcludedFromBuild "Yes"
#			}
#		}
#	
#		$File "$SRCDIR\lib\$PLATFORM\release\libcef.dylib" [$OSXALL]
#		$File "$SRCDIR\lib\$PLATFORM\release\libcef_dll_wrapper$_STATICLIB_EXT" [$OSXALL]
