#-----------------------------------------------------------------------------
#	vmpi_services_watch
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_SERVICES_WATCH_SOURCE_FILES )
BEGIN_SRC( VMPI_SERVICES_WATCH_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/idle_dialog.cpp"
			"${SRCDIR}/utils/vmpi/net_view_thread.cpp"
			"PatchTimeout.cpp"
			"ServicesDlg.cpp"
			"SetPasswordDlg.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_browser_helpers.cpp"
			"vmpi_browser_services.cpp"
			"vmpi_browser_services.rc"
			"${SRCDIR}/utils/vmpi/win_idle.cpp"
			"${SRCDIR}/utils/vmpi/window_anchor_mgr.cpp"
			"StdAfx.cpp"
		#}
	)
END_SRC( VMPI_SERVICES_WATCH_SOURCE_FILES "Source Files" )

set( VMPI_SERVICES_WATCH_HEADER_FILES )
BEGIN_SRC( VMPI_SERVICES_WATCH_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/idle_dialog.h"
			"${SRCDIR}/utils/vmpi/net_view_thread.h"
			"PatchTimeout.h"
			"Resource.h"
			"ServicesDlg.h"
			"SetPasswordDlg.h"
			"StdAfx.h"
			"vmpi_browser_services.h"
			"${SRCDIR}/utils/vmpi/vmpi_defs.h"
			"${SRCDIR}/utils/vmpi/win_idle.h"
			"${SRCDIR}/utils/vmpi/window_anchor_mgr.h"
		#}
	)
END_SRC( VMPI_SERVICES_WATCH_HEADER_FILES "Header Files" )

set( VMPI_SERVICES_WATCH_RESOURCE_FILES )
BEGIN_SRC( VMPI_SERVICES_WATCH_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"res/vmpi_browser_services.ico"
			"res/vmpi_browser_services.rc2"
		#}
	)
END_SRC( VMPI_SERVICES_WATCH_RESOURCE_FILES "Resource Files" )

set(
	VMPI_SERVICES_WATCH_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_services_watch
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_SERVICES_WATCH_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_SERVICES_WATCH_SOURCE_FILES} ${VMPI_SERVICES_WATCH_HEADER_FILES} ${VMPI_SERVICES_WATCH_RESOURCE_FILES}
)

target_include_directories(
	vmpi_services_watch PRIVATE

	"${SRCDIR}/utils/vmpi/vmpi_services_watch"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/common"
)

target_compile_definitions(
	vmpi_services_watch PRIVATE

	PROTECTED_THINGS_DISABLE
)

target_link_libraries(
	vmpi_services_watch PRIVATE

	ws2_32

	vmpi
)
