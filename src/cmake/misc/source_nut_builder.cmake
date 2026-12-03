#=============================================================================
# source_nut_buidler.cmake
#
# $
#=============================================================================

#$CustomBuildStep "nut"
#{
#	$CommandLine	"$SRCDIR/devtools/srcsrv/perl/bin/perl.exe $SRCDIR/devtools/bin/texttoarray.pl $(InputPath) g_Script_$(InputName)> $(IntDir)/$(InputName)_nut.h" [$WINDOWS]
#	$CommandLine	"perl $SRCDIR/devtools/bin/texttoarray.pl $(InputPath) g_Script_$(InputName)> $(IntDir)/$(InputName)_nut.h" [$POSIX]
#	$Description	"$(InputFileName) produces $(InputName)_nut.h"
#	$Outputs		"$(IntDir)/$(InputName)_nut.h"
#}

include_guard( GLOBAL )

function( add_nut_files )

	cmake_parse_arguments(
		NUT_ARGS
		""
		"TARGET;OUT_DIR"
		"NUTS"
		${ARGN}
	)

	# First, check for normal "python" binary
	find_program( PYTHON_EXE python )
	if( PYTHON_EXE MATCHES "NOTFOUND" )
		# If not found, try to use "python3"
		find_program( PYTHON_EXE python3 )

		if( PYTHON_EXE MATCHES "NOTFOUND" )
			message( FATAL_ERROR "Failed to find python executable!" )
		endif()
	endif()

	if( ${IS_OSX} )
		set( PYTHON_EXE "python3" )
	endif()

	foreach( NUT_FILE ${NUT_ARGS_NUTS} )

		set( NUT_FILENAME )
		get_filename_component( NUT_FILENAME ${NUT_FILE} NAME_WLE )

		add_custom_command(
				OUTPUT "${NUT_ARGS_OUT_DIR}/${NUT_FILENAME}_nut.h"

				COMMAND ${PYTHON_EXE}

				ARGS	${SRCDIR}/devtools/bin/texttoarray.py
						${NUT_FILE}
						g_Script_${NUT_FILENAME} > ${NUT_ARGS_OUT_DIR}/${NUT_FILENAME}_nut.h

				DEPENDS ${NUT_FILE}

				WORKING_DIRECTORY ${NUT_ARGS_OUT_DIR}

				COMMENT "Compiling NUT file ${NUT_FILE} -> ${NUT_ARGS_OUT_DIR}/${NUT_FILENAME}_nut.h..."

				VERBATIM
		)

		target_sources(
			${NUT_ARGS_TARGET} PRIVATE
			"${NUT_ARGS_OUT_DIR}/${NUT_FILENAME}_nut.h"
		)

	endforeach()

endfunction()
