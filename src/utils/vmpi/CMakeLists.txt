#-----------------------------------------------------------------------------
#	vmpi
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_SOURCE_FILES )
BEGIN_SRC( VMPI_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/filesystem_init.cpp"
			"${SRCDIR}/utils/common/filesystem_tools.cpp"
			"iphelpers.cpp"
			"loopback_channel.cpp"
			"messbuf.cpp"
			"ThreadedTCPSocket.cpp"
			"ThreadedTCPSocketEmu.cpp"
			"threadhelpers.cpp"
			"vmpi.cpp"
			"vmpi_distribute_tracker.cpp"
			"vmpi_distribute_work.cpp"
			"vmpi_distribute_work_sdk.cpp"
			"vmpi_distribute_work_default.cpp"
			"vmpi_filesystem.cpp"
			"vmpi_filesystem_internal.h"
			"vmpi_filesystem_master.cpp"
			"vmpi_filesystem_worker.cpp"
			"vmpi_logfile.cpp"
			"vmpi_logfile.h"
		#}
	)
END_SRC( VMPI_SOURCE_FILES "Source Files" )

set( VMPI_HEADER_FILES )
BEGIN_SRC( VMPI_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/bitbuf.h"
			"ichannel.h"
			"iphelpers.h"
			"IThreadedTCPSocket.h"
			"loopback_channel.h"
			"messbuf.h"
			"tcpsocket.h"
			"ThreadedTCPSocketEmu.h"
			"threadhelpers.h"
			"vmpi.h"
			"vmpi_defs.h"
			"vmpi_filesystem.h"
		#}
	)
END_SRC( VMPI_HEADER_FILES "Header Files" )

add_object(
	TARGET vmpi
	STATIC
	PROPERTY_FOLDER "Utils//VMPI//Static Libs"
	SOURCES ${VMPI_SOURCE_FILES} ${VMPI_HEADER_FILES}
)

target_compile_definitions(
	vmpi PRIVATE

	PROTECTED_THINGS_DISABLE
	MPI
)

target_include_directories(
	vmpi PRIVATE

	"${SRCDIR}/utils/common"
	"${SRCDIR}/utils/vmpi/zlib"
	"${SRCDIR}/utils/vmpi"
)

target_link_libraries(
	vmpi PRIVATE

	"${SRCDIR}/utils/vmpi/ZLib.lib"
)
