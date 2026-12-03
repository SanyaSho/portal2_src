#-----------------------------------------------------------------------------
#	vrad_launcher
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VRAD_LAUNCHER_SOURCE_FILES )
BEGIN_SRC( VRAD_LAUNCHER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"vrad_launcher.cpp"

			"stdafx.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Create Precompiled Header (/Yc)"
			#		}
			#	}
			#}
		#}
		CREATE_PCH
		#{
			"stdafx.cpp"
			"stdafx.h"
			"$(IntDir)/stdafx.pch"
		#}
	)
END_SRC( VRAD_LAUNCHER_SOURCE_FILES "Source Files" )

set( VRAD_LAUNCHER_HEADER_FILES )
BEGIN_SRC( VRAD_LAUNCHER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/ivraddll.h"
			"stdafx.h"
		#}
	)
END_SRC( VRAD_LAUNCHER_HEADER_FILES "Source Files" )

set(
	VRAD_LAUNCHER_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
)

add_object(
	TARGET vrad_launcher
	EXECUTABLE
	PROPERTY_FOLDER "Utils//BSP//Executables"
	INSTALL_OUTNAME "vrad"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE ${VRAD_LAUNCHER_EXCLUDE_SOURCE}
	SOURCES ${VRAD_LAUNCHER_SOURCE_FILES} ${VRAD_LAUNCHER_HEADER_FILES}
)
