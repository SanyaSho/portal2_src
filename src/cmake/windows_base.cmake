#=============================================================================
#	windows_base.cmake
#=============================================================================

add_compile_definitions(
	# Defines to differentiate 32 from 64 bit builds
	$<${IS_64BIT}:PLATFORM_64BITS>
	$<${IS_64BIT}:WIN64>
	$<${IS_64BIT}:_WIN64>
	$<${IS_64BIT}:COMPILER_MSVC64>

	$<${IS_64BIT}:PLATFORM_32BITS>
	$<${IS_32BIT}:WIN32>
	$<${IS_32BIT}:_WIN32>
	$<${IS_32BIT}:COMPILER_MSVC32>
)

if( MSVC )
	include( "${CMAKE_CURRENT_LIST_DIR}/msvc_base.cmake" )
endif()

list(
	APPEND ADDITIONAL_SOURCES_DLL
	"${SRCDIR}/common/debug_dll_check.cpp"
)
set_source_files_properties( "${SRCDIR}/common/debug_dll_check.cpp" PROPERTIES SKIP_PRECOMPILE_HEADERS ON )

list(
	APPEND ADDITIONAL_SOURCES_LIB
	"${SRCDIR}/common/debug_lib_check.cpp"
)
set_source_files_properties( "${SRCDIR}/common/debug_lib_check.cpp" PROPERTIES SKIP_PRECOMPILE_HEADERS ON )

list(
	APPEND ADDITIONAL_LINK_LIBRARIES_EXE
	tier0
	tier1
	interfaces
	vstdlib
)

list(
	APPEND ADDITIONAL_LINK_LIBRARIES_DLL
	tier0
	tier1
	interfaces
	vstdlib
)
