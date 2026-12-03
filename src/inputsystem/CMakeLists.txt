#-----------------------------------------------------------------------------
#	inputsystem
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( INPUTSYSTEM_SOURCE_FILES )
BEGIN_SRC( INPUTSYSTEM_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"inputstacksystem.cpp"
			"inputsystem.cpp"
			"inputsystem.h"
			"$<$<NOT:${IS_POSIX}>:joystick.cpp>"
			"$<${IS_OSX}:joystick_osx.cpp>"
			"$<${IS_LINUX}:joystick_linux.cpp>"
			"key_translation.cpp"
			"key_translation.h"
			"$<$<NOT:${IS_POSIX}>:xcontroller.cpp>"
			"steamcontroller.cpp"
		#}
	)
END_SRC( INPUTSYSTEM_SOURCE_FILES "Source Files" )

set( INPUTSYSTEM_HEADER_FILES )
BEGIN_SRC( INPUTSYSTEM_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/inputsystem/analogcode.h"
			"${SRCDIR}/public/inputsystem/buttoncode.h"
			"${SRCDIR}/public/inputsystem/iinputsystem.h"
			"${SRCDIR}/public/inputsystem/iinputstacksystem.h"
			"${SRCDIR}/public/inputsystem/inputenums.h"
			"${SRCDIR}/dx9sdk/include/XInput.h"
		#}
	)
END_SRC( INPUTSYSTEM_HEADER_FILES "Header Files" )

add_object(
	TARGET inputsystem
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${INPUTSYSTEM_SOURCE_FILES} ${INPUTSYSTEM_HEADER_FILES}
)

target_compile_definitions(
	inputsystem PRIVATE

	NO_STRING_T
	VERSION_SAFE_STEAM_API_INTERFACES
	PROTECTED_THINGS_ENABLE
)

target_link_libraries(
	inputsystem PRIVATE

	$<${IS_WINDOWS}:Winmm>
	$<${IS_OSX}:iconv>
	$<${IS_OSX}:${CARBON_LIBRARY};${FORCEFEEDBACK_LIBRARY};${IOKIT_LIBRARY}>

	$<${IS_PS3}:${SCE_PPU_LIBROOT}/libio_stub.a>

	tier2
	#steam_api
)

if( ${USE_SDL} )
target_use_sdl2( inputsystem )
endif()

target_use_steamapi( inputsystem )
