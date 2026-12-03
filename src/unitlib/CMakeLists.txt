#-----------------------------------------------------------------------------
#	unitlib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( UNITLIB_SOURCE_FILES )
BEGIN_SRC( UNITLIB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"unitlib.cpp"
		#}
	)
END_SRC( UNITLIB_SOURCE_FILES "Source Files" )

set( UNITLIB_HEADER_FILES )
BEGIN_SRC( UNITLIB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/unitlib/unitlib.h"
		#}
	)
END_SRC( UNITLIB_HEADER_FILES "Header Files" )

add_object(
	TARGET unitlib
	SHARED
	NO_LIB_PREFIX
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${UNITLIB_SOURCE_FILES} ${UNITLIB_HEADER_FILES}
)

target_compile_definitions(
	unitlib PRIVATE

	UNITLIB_DLL_EXPORT
)

target_link_libraries(
	unitlib PRIVATE

	$<${IS_WINDOWS}:odbc32;odbccp32>
)

##
## TODO - unitlib.vpc
##

#	$PreLinkEvent [!$POSIX]
#	{	
#		$CommandLine	"call $SRCDIR\vpc_scripts\valve_p4_edit.cmd $SRCDIR\lib\public\$(TargetName).lib $SRCDIR" "\n" \
#						"call $SRCDIR\vpc_scripts\valve_p4_edit.cmd $SRCDIR\lib\public\$(TargetName).exp $SRCDIR" "\n" \
#						"$BASE"
#	}
