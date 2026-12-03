#-----------------------------------------------------------------------------
#	vvis_launcher
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VVIS_LAUNCHER_SOURCE_FILES )
BEGIN_SRC( VVIS_LAUNCHER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"vvis_launcher.cpp"

			"StdAfx.cpp"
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
			"StdAfx.cpp"
			"StdAfx.h"
			"$(IntDir)/StdAfx.pch"
		#}
	)
END_SRC( VVIS_LAUNCHER_SOURCE_FILES "Source Files" )

set( VVIS_LAUNCHER_HEADER_FILES )
BEGIN_SRC( VVIS_LAUNCHER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/ivraddll.h"
			"StdAfx.h"
		#}
	)
END_SRC( VVIS_LAUNCHER_HEADER_FILES "Source Files" )

add_object(
	TARGET vvis_launcher
	EXECUTABLE
	PROPERTY_FOLDER "Utils//BSP//Executables"
	INSTALL_OUTNAME "vvis"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VVIS_LAUNCHER_SOURCE_FILES} ${VVIS_LAUNCHER_HEADER_FILES}
)
