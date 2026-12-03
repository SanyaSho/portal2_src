#-----------------------------------------------------------------------------
#	vmpi_service_ui
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_SERVICE_UI_SOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_UI_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/iphelpers.cpp"
			"shell_icon_mgr.cpp"
			"vmpi_service_ui.cpp"
			"vmpi_service_ui.rc"
			"StdAfx.cpp"
			"${SRCDIR}/utils/vmpi/tcpsocket_helpers.cpp"
			"${SRCDIR}/utils/vmpi/ThreadedTCPSocket.cpp"
			"${SRCDIR}/utils/common/consolewnd.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_service/service_conn_mgr.cpp"
			"${SRCDIR}/utils/vmpi/ThreadedTCPSocketEmu.cpp"
			"${SRCDIR}/utils/vmpi/threadhelpers.cpp"
			"vwatchdlg.cpp"
			"simplestringdlg.cpp"
			"simplestringdlg.h"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.cpp"
		#}
	)
END_SRC( VMPI_SERVICE_UI_SOURCE_FILES "Source Files" )

set( VMPI_SERVICE_UI_HEADER_FILES )
BEGIN_SRC( VMPI_SERVICE_UI_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"shell_icon_mgr.h"
			"resource.h"
			"StdAfx.h"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.h"
		#}
	)
END_SRC( VMPI_SERVICE_UI_HEADER_FILES "Header Files" )

set( VMPI_SERVICE_UI_RESOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_UI_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"idi_busy_icon.ico"
			"idi_disabled_icon.ico"
			"idi_waiting_icon.ico"
			"unconnec.ico"
			"vmpi_service.ico"
		#}
	)
END_SRC( VMPI_SERVICE_UI_RESOURCE_FILES "Resource Files" )

set(
	VMPI_SERVICE_UI_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_service_ui
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_SERVICE_UI_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_SERVICE_UI_SOURCE_FILES} ${VMPI_SERVICE_UI_HEADER_FILES} ${VMPI_SERVICE_UI_RESOURCE_FILES}
)

target_include_directories(
	vmpi_service_ui PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/vmpi/vmpi_service"
)

target_compile_definitions(
	vmpi_service_ui PRIVATE

	PROTECTED_THINGS_DISABLE
)

target_link_libraries(
	vmpi_service_ui PRIVATE

	ws2_32
	odbc32
	odbccp32

	vwatchlib
)
