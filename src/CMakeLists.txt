cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

if( POLICY CMP0177 )
	cmake_policy( SET CMP0177 OLD )
endif()

set( CMAKE_CONFIGURATION_TYPES "Debug;Release" CACHE STRING "" FORCE )

set( CMAKE_POSITION_INDEPENDENT_CODE ON )

if( UNIX )
	set( CMAKE_SKIP_BUILD_RPATH FALSE )
	set( CMAKE_BUILD_WITH_INSTALL_RPATH TRUE )
	if( APPLE )
		set( CMAKE_MACOSX_RPATH ON )
		set( CMAKE_INSTALL_RPATH "@loader_path" )
	else()
		set( CMAKE_INSTALL_RPATH "$\{ORIGIN\}" )
	endif()
endif()

project( SourceEngine CXX C )

# For some reason, checking if CMAKE_BUILD_TYPE is defined is unreliable
# So simply check if it's empty instead
if( "${CMAKE_BUILD_TYPE}" STREQUAL "" )
	set( CMAKE_BUILD_TYPE "Release" CACHE STRING "Build type" FORCE )
endif()

set( CMAKE_CXX_STANDARD 11 )
set( CMAKE_CXX_STANDARD_REQUIRED ON )
set( CMAKE_CXX_VISIBILITY_PRESET hidden ) # source_posix_base.vpc

set_property( GLOBAL PROPERTY USE_FOLDERS ON )

set( BUILD_GROUP "everything" CACHE STRING "Build Group" )
set_property( CACHE BUILD_GROUP PROPERTY STRINGS "everything" "dedicated" ) # Must match //cmake/groups.cmake

set( SRCDIR "${CMAKE_CURRENT_LIST_DIR}" )
set( GAMEDIR "${CMAKE_CURRENT_LIST_DIR}/../game" CACHE STRING "Build output folder" )
set( THIRDPARTYDIR "${SRCDIR}/thirdparty" )


# Compile options that are populated and set for each target depending on their type
set( ADDITIONAL_COMPILE_OPTIONS_EXE )
set( ADDITIONAL_COMPILE_OPTIONS_DLL )
set( ADDITIONAL_COMPILE_OPTIONS_LIB )

# Libraries that are linked to for each target depending on their type
set( ADDITIONAL_LINK_LIBRARIES_EXE )
set( ADDITIONAL_LINK_LIBRARIES_DLL )

# Linker options that are populated and set for each target depending on their type
set( ADDITIONAL_LINK_OPTIONS_EXE )
set( ADDITIONAL_LINK_OPTIONS_DLL )
set( ADDITIONAL_LINK_OPTIONS_LIB )

# Sources that are added to each target depending on their type
set( ADDITIONAL_SOURCES_EXE )
set( ADDITIONAL_SOURCES_DLL )
set( ADDITIONAL_SOURCES_LIB )

# Compile definitions that are added to each target depending on their type
set( ADDITIONAL_COMPILE_DEFINITIONS_EXE )
set( ADDITIONAL_COMPILE_DEFINITIONS_DLL )
set( ADDITIONAL_COMPILE_DEFINITIONS_LIB )

set( ADDITIONAL_INCLUDES_EXE )
set( ADDITIONAL_INCLUDES_DLL )
set( ADDITIONAL_INCLUDES_LIB )


add_compile_definitions( $<$<CONFIG:Debug>:DEBUG> $<$<CONFIG:Debug>:_DEBUG> )
add_compile_definitions( $<$<CONFIG:Release>:NDEBUG> )


include( "cmake/base.cmake" )

include( "cmake/video_base.cmake" )
include( "cmake/postbuild.cmake" )
include( "cmake/misc/install_lib.cmake" )
include( "cmake/misc/parse_shaders.cmake" )

if( ${IS_WINDOWS} )
	include( "cmake/windows_base.cmake" )
elseif( ${IS_POSIX} )
	include( "cmake/posix_base.cmake" )
endif()

include( "cmake/misc/forceinclude.cmake" )
include( "cmake/misc/srcgrp.cmake" )

# Misc
include( "cmake/misc/source_use_steamapi.cmake" )
include( "cmake/misc/source_use_sdl2.cmake" )
include( "cmake/misc/source_nut_builder.cmake" )
include( "cmake/misc/protobuf_builder.cmake" )
include( "cmake/misc/vpc_pch.cmake" )
include( "cmake/misc/projects.cmake" )

# Each group loads the projects so groups.cmake must be the very last included script
include( "cmake/groups.cmake" )

# cmake/projects.cmake
get_all_targets( ALL_TARGETS )

message( "--- Targets for \"${BUILD_GROUP}\":" )

# Iterates over all the targets and add memoverride stuff for debugging
foreach( target ${ALL_TARGETS} )
	get_target_property( target_type ${target} TYPE )
	message( "---- ${target} (${target_type})" )

	add_dependency_filtered( ${target} update_revision ) # Make every target depend on this command

	if( ${target_type} STREQUAL "EXECUTABLE" )
		add_compile_options_filtered( ${target} ADDITIONAL_COMPILE_OPTIONS_EXE )
		add_libraries_filtered( ${target} ADDITIONAL_LINK_LIBRARIES_EXE )
		add_sources_filtered( ${target} ADDITIONAL_SOURCES_EXE )
		add_include_dirs_filtered( ${target} ADDITIONAL_INCLUDES_EXE )
		target_link_options( ${target} PRIVATE ${ADDITIONAL_LINK_OPTIONS_EXE} )
		target_compile_definitions( ${target} PRIVATE MEMOVERRIDE_MODULE=$<TARGET_NAME_IF_EXISTS:${target}> )
		add_compile_definitions_filtered( ${target} ADDITIONAL_COMPILE_DEFINITIONS_EXE )
	elseif( (${target_type} STREQUAL "SHARED_LIBRARY") OR (${target_type} STREQUAL "MODULE_LIBRARY") )
		add_compile_options_filtered( ${target} ADDITIONAL_COMPILE_OPTIONS_DLL )
		add_libraries_filtered( ${target} ADDITIONAL_LINK_LIBRARIES_DLL )
		add_sources_filtered( ${target} ADDITIONAL_SOURCES_DLL )
		add_include_dirs_filtered( ${target} ADDITIONAL_INCLUDES_DLL )
		target_link_options( ${target} PRIVATE ${ADDITIONAL_LINK_OPTIONS_DLL} )
		target_compile_definitions( ${target} PRIVATE MEMOVERRIDE_MODULE=$<TARGET_NAME_IF_EXISTS:${target}> DLLNAME=$<TARGET_NAME_IF_EXISTS:${target}> )
		add_compile_definitions_filtered( ${target} ADDITIONAL_COMPILE_DEFINITIONS_DLL )
	elseif( (${target_type} STREQUAL "STATIC_LIBRARY") OR (${target_type} STREQUAL "OBJECT_LIBRARY") )
		add_compile_options_filtered( ${target} ADDITIONAL_COMPILE_OPTIONS_LIB )
		add_sources_filtered( ${target} ADDITIONAL_SOURCES_LIB )
		add_include_dirs_filtered( ${target} ADDITIONAL_INCLUDES_LIB )
		target_link_options( ${target} PRIVATE ${ADDITIONAL_LINK_OPTIONS_LIB} )
		target_compile_definitions( ${target} PRIVATE LIBNAME=$<TARGET_NAME_IF_EXISTS:${target}> )
		add_compile_definitions_filtered( ${target} ADDITIONAL_COMPILE_DEFINITIONS_LIB )
	endif()
endforeach()
