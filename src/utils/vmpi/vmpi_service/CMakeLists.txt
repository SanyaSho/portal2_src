#-----------------------------------------------------------------------------
#	vmpi_service
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_SERVICE_SOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/iphelpers.cpp"
			"service_conn_mgr.cpp"
			"service_helpers.cpp"
			"perf_counters.cpp"
			"vmpi_service.rc"
			"StdAfx.cpp"
			"${SRCDIR}/utils/vmpi/tcpsocket_helpers.cpp"
			"${SRCDIR}/utils/vmpi/ThreadedTCPSocket.cpp"
			"${SRCDIR}/utils/vmpi/ThreadedTCPSocketEmu.cpp"
			"${SRCDIR}/utils/vmpi/threadhelpers.cpp"
			"vmpi_service.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.h"
		#}
	)
END_SRC( VMPI_SERVICE_SOURCE_FILES "Source Files" )

set( VMPI_SERVICE_HEADER_FILES )
BEGIN_SRC( VMPI_SERVICE_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"service_conn_mgr.h"
			"service_helpers.h"
			"perf_counters.h"
			"StdAfx.h"
			"resource.h"
			"vmpi_service.h"
		#}
	)
END_SRC( VMPI_SERVICE_HEADER_FILES "Header Files" )

set( VMPI_SERVICE_RESOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/vmpi_service_ui/idi_busy_icon.ico"
			"${SRCDIR}/utils/vmpi/vmpi_service_ui/idi_disabled_icon.ico"
			"${SRCDIR}/utils/vmpi/vmpi_service_ui/idi_waiting_icon.ico"
			"${SRCDIR}/utils/vmpi/vmpi_service_ui/vmpi_service.ico"
		#}
	)
END_SRC( VMPI_SERVICE_RESOURCE_FILES "Resource Files" )

add_object(
	TARGET vmpi_service
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VMPI_SERVICE_SOURCE_FILES} ${VMPI_SERVICE_HEADER_FILES} ${VMPI_SERVICE_RESOURCE_FILES}
)

target_include_directories(
	vmpi_service PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi"
)

target_compile_definitions(
	vmpi_service PRIVATE

	PROTECTED_THINGS_DISABLE
)

target_link_libraries(
	vmpi_service PRIVATE

	pdh
	ws2_32
	odbc32
	odbccp32
)
