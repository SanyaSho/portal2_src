#-----------------------------------------------------------------------------
#	vmpi_launch
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_LAUNCH_SOURCE_FILES )
BEGIN_SRC( VMPI_LAUNCH_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/utils/vmpi/iphelpers.cpp"
			"StdAfx.cpp"
			"vmpi_launch.cpp"
		#}
	)
END_SRC( VMPI_LAUNCH_SOURCE_FILES "Source Files" )

set( VMPI_LAUNCH_HEADER_FILES )
BEGIN_SRC( VMPI_LAUNCH_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"StdAfx.h"
		#}
	)
END_SRC( VMPI_LAUNCH_HEADER_FILES "Header Files" )

add_object(
	TARGET vmpi_launch
	EXECUTABLE
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VMPI_LAUNCH_SOURCE_FILES} ${VMPI_LAUNCH_HEADER_FILES}
)

target_include_directories(
	vmpi_launch PRIVATE

	"${SRCDIR}/utils/vmpi/testapps/vmpi_launch"
	"${SRCDIR}/utils/vmpi"
)

target_link_libraries(
	vmpi_launch PRIVATE

	ws2_32
	odbc32
	odbccp32
)
