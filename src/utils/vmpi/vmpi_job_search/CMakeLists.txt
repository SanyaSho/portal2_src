#-----------------------------------------------------------------------------
#	vmpi_job_search
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_JOB_SEARCH_SOURCE_FILES )
BEGIN_SRC( VMPI_JOB_SEARCH_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/net_view_thread.cpp"
			"vmpi_browser_job_search.cpp"
			"vmpi_browser_job_search.rc"
			"${SRCDIR}/utils/vmpi/window_anchor_mgr.cpp"

			"JobSearchDlg.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_browser_helpers.cpp"

			"StdAfx.cpp"
		#}
		CREATE_PCH
		#{
			"StdAfx.cpp"
			"StdAfx.h"
			"$(IntDir)/vmpi_browser_job_search.pch"
		#}
		NO_PCH
		#{
			"JobSearchDlg.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_browser_helpers.cpp"
		#}
	)
END_SRC( VMPI_JOB_SEARCH_SOURCE_FILES "Source Files" )

set( VMPI_JOB_SEARCH_HEADER_FILES )
BEGIN_SRC( VMPI_JOB_SEARCH_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"JobSearchDlg.h"
			"${SRCDIR}/utils/vmpi/mysql_wrapper.h"
			"${SRCDIR}/utils/vmpi/net_view_thread.h"
			"Resource.h"
			"StdAfx.h"
			"${SRCDIR}/utils/vmpi/vmpi_browser_helpers.h"
			"vmpi_browser_job_search.h"
			"${SRCDIR}/utils/vmpi/window_anchor_mgr.h"
		#}
	)
END_SRC( VMPI_JOB_SEARCH_HEADER_FILES "Header Files" )

set( VMPI_JOB_SEARCH_RESOURCE_FILES )
BEGIN_SRC( VMPI_JOB_SEARCH_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"res/vmpi_browser_job_search.ico"
			"res/vmpi_browser_job_search.rc2"
		#}
	)
END_SRC( VMPI_JOB_SEARCH_RESOURCE_FILES "Resource Files" )

set(
	VMPI_JOB_SEARCH_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_job_search
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_JOB_SEARCH_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_JOB_SEARCH_SOURCE_FILES} ${VMPI_JOB_SEARCH_HEADER_FILES} ${VMPI_JOB_SEARCH_RESOURCE_FILES}
)

target_use_exceptions( vmpi_job_search )

target_include_directories(
	vmpi_job_search PRIVATE

	"${SRCDIR}/utils/vmpi/vmpi_job_search"

	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/vmpi/mysql/include"
)

target_compile_definitions(
	vmpi_job_search PRIVATE

	PROTECTED_THINGS_DISABLE
	WINVER=0x501
)
