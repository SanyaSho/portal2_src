#-----------------------------------------------------------------------------
# SRCGRP.CMAKE
#
# SanyaSho (2024)
#-----------------------------------------------------------------------------

include_guard( GLOBAL )

# Utility function used by srcgrp.cmake and install_lib.cmake (NOTE: You can't use generator complex expressions (like $<AND:1,1>) in ifelse)
function( strip_generator_expressions input expression )
	if( ${input} MATCHES "\\$<(\\$<.*>):(.*)>$|\\$<([0-9]):(.*)>$" ) # Dual regex cuz idk how to combine it in one. First part is for large expressions, second for small.
		# CMAKE_MATCH_1 - Expression for CMAKE_MATCH_2
		# CMAKE_MATCH_2 - If "$<$<AND:$<OR:1,0>,1>:C:/proj/main.cpp>" or "$<$<AND:$<OR:1,0>,1>:/home/user/proj/main.cpp>"
		# CMAKE_MATCH_3 - Expression for CMAKE_MATCH_4
		# CMAKE_MATCH_4 - If "$<1:C:/proj/main.cpp>" or "$<1:/home/user/proj/main.cpp>"

		if( NOT "${CMAKE_MATCH_2}" STREQUAL "" AND "${CMAKE_MATCH_4}" STREQUAL "" )
			#message( STATUS "Using match2 ${CMAKE_MATCH_2} expr match1 ${CMAKE_MATCH_1}" )
			set( ${expression} ${CMAKE_MATCH_1} PARENT_SCOPE )
			set( ${input} "${CMAKE_MATCH_2}" PARENT_SCOPE )
		elseif( "${CMAKE_MATCH_2}" STREQUAL "" AND NOT "${CMAKE_MATCH_4}" STREQUAL "" )
			#message( STATUS "Using match4 ${CMAKE_MATCH_4} expr match3 ${CMAKE_MATCH_3}" )
			set( ${expression} ${CMAKE_MATCH_3} PARENT_SCOPE )
			set( ${input} "${CMAKE_MATCH_4}" PARENT_SCOPE )
		else()
			message( FATAL_ERROR "Failed to parse input!" )
		endif()
	else()
		set( ${expression} 1 PARENT_SCOPE ) # make expression check always valid if input is not captured by regex
	endif()
endfunction()

macro( BEGIN_SRC TARGET_SRC GROUP_NAME )
	set( _CURRENT_SRC	${TARGET_SRC} )
	set( _CURRENT_GROUP	${GROUP_NAME} )
endmacro()

macro( SRC_GRP )
	cmake_parse_arguments(
		GRP_ARGS
		""
		"TARGET_SRC;SUBGROUP"
		"SOURCES;CREATE_PCH;USE_PCH;NO_PCH"
		${ARGN}
	)

	if( NOT GRP_ARGS_TARGET_SRC )
		set( GRP_ARGS_TARGET_SRC "${_CURRENT_SRC}" )
	endif()

	if( NOT GRP_ARGS_SUBGROUP )
		set( GRP_ARGS_SUBGROUP "" )
	endif()

	if( NOT GRP_ARGS_SOURCES )
		message( "WARNING: No SOURCES set for SRC_GRP ${GRP_ARGS_TARGET_SRC}" )
	endif()

	#message( STATUS "GROUP: ${_CURRENT_GROUP}//${GRP_ARGS_SUBGROUP}" )

	##
	## SOURCES
	##
	foreach( FILE IN LISTS GRP_ARGS_SOURCES )
		#message( STATUS "\tSOURCES: ${FILE}" )

		set( GROUP_NAME "${_CURRENT_GROUP}//${GRP_ARGS_SUBGROUP}" )
		list( APPEND ${GRP_ARGS_TARGET_SRC} ${FILE} )

		set( FILE_EXPRESSION )
		strip_generator_expressions( FILE FILE_EXPRESSION )

		source_group( ${GROUP_NAME} FILES "${FILE}" )
	endforeach()

	##
	## CREATE_PCH
	##
	if( GRP_ARGS_CREATE_PCH )
		list( LENGTH GRP_ARGS_CREATE_PCH CREATE_PCH_LENGTH )

		if( NOT CREATE_PCH_LENGTH EQUAL 3 )
			message(
				FATAL_ERROR
				"SRC_GRP ${GRP_ARGS_TARGET_SRC}: "
				"CREATE_PCH requires exactly 3 arguments: "
				"<source> <header> <pch>"
			)
		endif()

		list( GET GRP_ARGS_CREATE_PCH 0 PCH_SOURCE )
		list( GET GRP_ARGS_CREATE_PCH 1 PCH_HEADER )
		list( GET GRP_ARGS_CREATE_PCH 2 PCH_FILE )

		list( APPEND ${GRP_ARGS_TARGET_SRC} ${PCH_SOURCE} )

		create_pch(
			INPUT_SOURCE_FILE ${PCH_SOURCE}
			INPUT_HEADER_FILE ${PCH_HEADER}
			OUTPUT_PCH_FILE ${PCH_FILE}
		)

		set( GROUP_NAME "${_CURRENT_GROUP}//${GRP_ARGS_SUBGROUP}" )
		list( APPEND ${GRP_ARGS_TARGET_SRC} ${PCH_SOURCE} )

		set( FILE_EXPRESSION )
		strip_generator_expressions( PCH_SOURCE FILE_EXPRESSION )

		source_group( ${GROUP_NAME} FILES "${PCH_SOURCE}" )
	endif()

	##
	## USE_PCH
	##
	if( GRP_ARGS_USE_PCH )
		list( LENGTH GRP_ARGS_USE_PCH USE_PCH_LENGTH )

		if( USE_PCH_LENGTH LESS 3 )
			message(
				FATAL_ERROR
				"SRC_GRP ${GRP_ARGS_TARGET_SRC}: "
				"USE_PCH requires at least 3 arguments: "
				"<header> <pch> <file> [<file> ...]"
			)
		endif()

		list( GET GRP_ARGS_USE_PCH 0 PCH_HEADER )
		list( GET GRP_ARGS_USE_PCH 1 PCH_FILE )

		# Remove header and PCH file, leaving only source files
		list( SUBLIST GRP_ARGS_USE_PCH 2 -1 PCH_SOURCES )

		use_pch(
			INPUT_HEADER_FILE ${PCH_HEADER}
			INPUT_PCH_FILE ${PCH_FILE}
			FILES ${PCH_SOURCES}
		)
	endif()

	##
	## NO_PCH
	##
	if( GRP_ARGS_NO_PCH )
		no_pch(
			FILES ${GRP_ARGS_NO_PCH}
		)
	endif()

	set( ${GRP_ARGS_TARGET_SRC} ${${GRP_ARGS_TARGET_SRC}} PARENT_SCOPE )
endmacro()

macro( END_SRC TARGET_SRC GROUP_NAME )
	unset( _CURRENT_SRC )
	unset( _CURRENT_GROUP )
endmacro()
