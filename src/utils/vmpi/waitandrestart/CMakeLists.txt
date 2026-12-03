#-----------------------------------------------------------------------------
#	waitandrestart
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( WAITANDRESTART_SOURCE_FILES )
BEGIN_SRC( WAITANDRESTART_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"WaitAndRestart.cpp"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.cpp"
		#}
	)
END_SRC( WAITANDRESTART_SOURCE_FILES "Source Files" )

set( WAITANDRESTART_HEADER_FILES )
BEGIN_SRC( WAITANDRESTART_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			#"WaitAndRestart.h"
			"${SRCDIR}/utils/vmpi/vmpi_logfile.h"
		#}
	)
END_SRC( WAITANDRESTART_HEADER_FILES "Header Files" )

set(
	WAITANDRESTART_EXCLUDE_SOURCE_FILES

	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET waitandrestart
	EXECUTABLE
	PROPERTY_FOLDER "Utils//VMPI//Executables"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	INSTALL_OUTNAME "WaitAndRestart"
	EXCLUDE_SOURCES ${WAITANDRESTART_EXCLUDE_SOURCE_FILES}
	SOURCES ${WAITANDRESTART_SOURCE_FILES} ${WAITANDRESTART_HEADER_FILES}
)

target_include_directories(
	waitandrestart PRIVATE

	"${SRCDIR}/utils/vmpi"
)

target_compile_definitions(
	waitandrestart PRIVATE

	PROTECTED_THINGS_DISABLE
)
