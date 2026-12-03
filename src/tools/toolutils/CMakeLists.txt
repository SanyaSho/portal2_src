#-----------------------------------------------------------------------------
#	toolutils
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( TOOLUTILS_SOURCE_FILES )
BEGIN_SRC( TOOLUTILS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"attributeelementchoicelist.cpp"
			"basepropertiescontainer.cpp"
			"basestatusbar.cpp"
			"BaseToolSystem.cpp"
			"ConsolePage.cpp"
			"miniviewport.cpp"
			"recentfilelist.cpp"
			"savewindowpositions.cpp"
			"ScriptEditorPanel.cpp"
			"tool_main.cpp"
			"tooleditmenubutton.cpp"
			"ToolFileMenuButton.cpp"
			"ToolHelpMenuButton.cpp"
			"toolmenubar.cpp"
			"ToolMenuButton.cpp"
			"ToolSwitchMenuButton.cpp"
			"ToolUI.cpp"
			"vgui_tools.cpp"
		#}
	)
END_SRC( TOOLUTILS_SOURCE_FILES "Source Files" )

set( TOOLUTILS_HEADER_FILES )
BEGIN_SRC( TOOLUTILS_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/toolutils/AttributeElementChoiceList.h"
			"${SRCDIR}/public/toolutils/basepropertiescontainer.h"
			"${SRCDIR}/public/toolutils/basestatusbar.h"
			"${SRCDIR}/public/toolutils/BaseToolSystem.h"
			"${SRCDIR}/public/toolutils/DmeMdlRenderable.h"
			"${SRCDIR}/public/toolutils/DmeRenderable.h"
			"${SRCDIR}/public/toolutils/enginetools_int.h"
			"${SRCDIR}/public/toolutils/miniviewport.h"
			"${SRCDIR}/public/toolutils/recentfilelist.h"
			"${SRCDIR}/public/toolutils/savewindowpositions.h"
			"${SRCDIR}/public/toolutils/ScriptEditorPanel.h"
			"${SRCDIR}/public/toolutils/ToolEditMenuButton.h"
			"${SRCDIR}/public/toolutils/ToolFileMenuButton.h"
			"${SRCDIR}/public/toolutils/ToolHelpMenuButton.h"
			"${SRCDIR}/public/toolutils/toolmenubar.h"
			"${SRCDIR}/public/toolutils/ToolMenuButton.h"
			"${SRCDIR}/public/toolutils/ToolSwitchMenuButton.h"
			"ToolUI.h"
			"${SRCDIR}/public/toolutils/vgui_tools.h"
		#}
	)
END_SRC( TOOLUTILS_HEADER_FILES "Header Files" )

add_object(
	TARGET toolutils
	STATIC
	SOURCES ${TOOLUTILS_SOURCE_FILES} ${TOOLUTILS_HEADER_FILES}
)
