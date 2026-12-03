#-----------------------------------------------------------------------------
#	vmpi_job_watch
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_JOB_WATCH_SOURCE_FILES )
BEGIN_SRC( VMPI_JOB_WATCH_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/consolewnd.cpp"
			"GraphControl.cpp"
			"${SRCDIR}/utils/vmpi/idle_dialog.cpp"
			"JobWatchDlg.cpp"
			"${SRCDIR}/utils/vmpi/mysql_async.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_browser_helpers.cpp"
			"vmpi_browser_job_watch.cpp"
			"vmpi_browser_job_watch.rc"
			"${SRCDIR}/utils/vmpi/win_idle.cpp"
			"${SRCDIR}/utils/vmpi/window_anchor_mgr.cpp"
		#}
	)
END_SRC( VMPI_JOB_WATCH_SOURCE_FILES "Source Files" )

set( VMPI_JOB_WATCH_HEADER_FILES )
BEGIN_SRC( VMPI_JOB_WATCH_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/common/consolewnd.h"
			"GraphControl.h"
			"${SRCDIR}/utils/vmpi/idle_dialog.h"
			"JobWatchDlg.h"
			"${SRCDIR}/utils/vmpi/mysql_async.h"
			"${SRCDIR}/utils/vmpi/mysql_wrapper.h"
			"Resource.h"
			"StdAfx.h"
			"vmpi_browser_job_watch.h"
			"${SRCDIR}/utils/vmpi/win_idle.h"
		#}
	)
END_SRC( VMPI_JOB_WATCH_HEADER_FILES "Header Files" )

set( VMPI_JOB_WATCH_RESOURCE_FILES )
BEGIN_SRC( VMPI_JOB_WATCH_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"res/vmpi_browser_job_watch.ico"
			"res/vmpi_browser_job_watch.rc2"
		#}
	)
END_SRC( VMPI_JOB_WATCH_RESOURCE_FILES "Resource Files" )

set(
	VMPI_JOB_WATCH_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_job_watch
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_JOB_WATCH_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_JOB_WATCH_SOURCE_FILES} ${VMPI_JOB_WATCH_HEADER_FILES} ${VMPI_JOB_WATCH_RESOURCE_FILES}
)

target_use_exceptions( vmpi_job_watch )

target_include_directories(
	vmpi_job_watch PRIVATE

	"${SRCDIR}/utils/vmpi/vmpi_job_watch"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi/mysql/include"
)

target_compile_definitions(
	vmpi_job_watch PRIVATE

	PROTECTED_THINGS_DISABLE
	WINVER=0x501
)

target_link_libraries(
	vmpi_job_watch PRIVATE

	# NOTE(SanyaSho): This is not how original VPC file behavied 

	$<$<CONFIG:Debug>:nafxcwd>

	$<$<CONFIG:Release>:nafxcw>
	$<$<CONFIG:Release>:libcmt>
)
