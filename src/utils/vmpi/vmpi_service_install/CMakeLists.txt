#-----------------------------------------------------------------------------
#	vmpi_service_install
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VMPI_SERVICE_INSTALL_SOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_INSTALL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"StdAfx.cpp"

			"ServiceInstallDlg.cpp"
			"vmpi_service_install.cpp"
			"vmpi_service_install.rc"
		#}
		CREATE_PCH
		#{
			"StdAfx.cpp"
			"StdAfx.h"
			"$(IntDir)/StdAfx.pch"
		#}
	)
END_SRC( VMPI_SERVICE_INSTALL_SOURCE_FILES "Source Files" )

set( VMPI_SERVICE_INSTALL_HEADER_FILES )
BEGIN_SRC( VMPI_SERVICE_INSTALL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"ServiceInstallDlg.h"
			"Resource.h"
			"StdAfx.h"
			"vmpi_service_install.h"
		#}
	)
END_SRC( VMPI_SERVICE_INSTALL_HEADER_FILES "Header Files" )

set( VMPI_SERVICE_INSTALL_RESOURCE_FILES )
BEGIN_SRC( VMPI_SERVICE_INSTALL_RESOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"res/vmpi_service_install.ico"
			"res/vmpi_service_install.rc2"
		#}
	)
END_SRC( VMPI_SERVICE_INSTALL_RESOURCE_FILES "Resource Files" )

set(
	VMPI_SERVICE_INSTALL_EXCLUDE_SOURCE
	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vmpi_service_install
	EXECUTABLE WIN32
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE "${VMPI_SERVICE_INSTALL_EXCLUDE_SOURCE}"
	SOURCES ${VMPI_SERVICE_INSTALL_SOURCE_FILES} ${VMPI_SERVICE_INSTALL_HEADER_FILES} ${VMPI_SERVICE_INSTALL_RESOURCE_FILES}
)

target_include_directories(
	vmpi_service_install PRIVATE

	"${SRCDIR}/utils/vmpi/vmpi_service_install"
	"${SRCDIR}/utils/vmpi"
	"${SRCDIR}/utils/common"
)

target_compile_definitions(
	vmpi_service_install PRIVATE

	PROTECTED_THINGS_DISABLE
	WINVER=0x501
)

target_link_libraries(
	vmpi_service_install PRIVATE

	vmpi
)
