#-----------------------------------------------------------------------------
#	soundsystem
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SOUNDSYSTEM_SOURCE_FILES )
BEGIN_SRC( SOUNDSYSTEM_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/sentence.cpp"
			"${SRCDIR}/public/phonemeconverter.cpp"
			"snd_audio_source.cpp"
			"snd_dev_wave.cpp"
			"snd_io.cpp"
			"snd_wave_mixer.cpp"
			"snd_wave_mixer_adpcm.cpp"
			"snd_wave_source.cpp"
			"soundsystem.cpp"
		#}
	)
END_SRC( SOUNDSYSTEM_SOURCE_FILES "Source Files" )

set( SOUNDSYSTEM_HEADER_FILES )
BEGIN_SRC( SOUNDSYSTEM_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"snd_dev_wave.h"
			"snd_wave_mixer.h"
			"snd_wave_mixer_adpcm.h"
			"snd_wave_mixer_private.h"
			"snd_wave_source.h"
			"soundsystem.h"
		#}
	)
END_SRC( SOUNDSYSTEM_HEADER_FILES "Header Files" )

BEGIN_SRC( SOUNDSYSTEM_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/soundsystem/isoundsystem.h"
			"${SRCDIR}/public/soundsystem/snd_audio_source.h"
			"${SRCDIR}/public/soundsystem/snd_device.h"
		#}
	)
END_SRC( SOUNDSYSTEM_HEADER_FILES "Interface" )

add_object(
	TARGET soundsystem
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SOUNDSYSTEM_SOURCE_FILES} ${SOUNDSYSTEM_HEADER_FILES}
)

target_include_directories(
	soundsystem PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	soundsystem PRIVATE

	SOUNDSYSTEM_EXPORTS
)

target_link_libraries(
	soundsystem PRIVATE

	winmm

	${SRCDIR}/dx9sdk/lib/dsound.lib
	${SRCDIR}/dx9sdk/lib/dxguid.lib
	mathlib
	#mss32
	tier2
)
