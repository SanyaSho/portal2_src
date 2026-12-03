#-----------------------------------------------------------------------------
#	vlocalize
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VLOCALIZE_SOURCE_FILES )
BEGIN_SRC( VLOCALIZE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"CreateTokenDialog.cpp"
			"LocalizationDialog.cpp"
			"main.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
		#}
	)
END_SRC( VLOCALIZE_SOURCE_FILES "Source Files" )

set( VLOCALIZE_HEADER_FILES )
BEGIN_SRC( VLOCALIZE_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"CreateTokenDialog.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier1/interface.h"
			"LocalizationDialog.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/vgui/vgui.h"
			"${SRCDIR}/public/color.h"
			"${SRCDIR}/public/vgui/Dar.h"
			"${SRCDIR}/public/vgui/IClientPanel.h"
			"${SRCDIR}/public/vgui/IHTML.h"
			"${SRCDIR}/public/vgui/ILocalize.h"
			"${SRCDIR}/public/vgui/IScheme.h"
			"${SRCDIR}/public/vgui/ISurface.h"
			"${SRCDIR}/public/vgui/IVGui.h"
			"${SRCDIR}/public/vgui/KeyCode.h"
			"${SRCDIR}/public/tier1/keyvalues.h"
			"${SRCDIR}/public/vgui_controls/MessageMap.h"
			"${SRCDIR}/public/vgui/MouseCode.h"
			"${SRCDIR}/public/vgui_controls/Button.h"
			"${SRCDIR}/public/vgui_controls/Controls.h"
			"${SRCDIR}/public/vgui_controls/EditablePanel.h"
			"${SRCDIR}/public/vgui_controls/FileOpenDialog.h"
			"${SRCDIR}/public/vgui_controls/FocusNavGroup.h"
			"${SRCDIR}/public/vgui_controls/Frame.h"
			"${SRCDIR}/public/vgui_controls/Label.h"
			"${SRCDIR}/public/vgui_controls/ListPanel.h"
			"${SRCDIR}/public/vgui_controls/Menu.h"
			"${SRCDIR}/public/vgui_controls/MenuButton.h"
			"${SRCDIR}/public/vgui_controls/MessageBox.h"
			"${SRCDIR}/public/vgui_controls/Panel.h"
			"${SRCDIR}/public/vgui_controls/PHandle.h"
			"${SRCDIR}/public/vgui_controls/TextEntry.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/winlite.h"
		#}
	)
END_SRC( VLOCALIZE_HEADER_FILES "Header Files" )

add_object(
	TARGET vlocalize
	EXECUTABLE WIN32
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VLOCALIZE_SOURCE_FILES} ${VLOCALIZE_HEADER_FILES}
)

target_link_libraries(
	vlocalize PRIVATE

	odbc32
	odbccp32
	WS2_32

	appframework
	dmxloader
	mathlib
	tier2
	tier3
	vgui_controls
)
