#-----------------------------------------------------------------------------
#	vaudio_speex
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VAUDIO_SPEEX_SOURCE_FILES )
BEGIN_SRC( VAUDIO_SPEEX_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/tier1/interface.cpp"
			"${SRCDIR}/engine/voice_codecs/frame_encoder/voice_codec_frame.cpp"
			"VoiceEncoder_Speex.cpp"
		#}
	)
END_SRC( VAUDIO_SPEEX_SOURCE_FILES "Source Files" )

set( VAUDIO_SPEEX_HEADER_FILES )
BEGIN_SRC( VAUDIO_SPEEX_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/vaudio/ivaudio.h"
			"VoiceEncoder_Speex.h"
		#}
	)
END_SRC( VAUDIO_SPEEX_HEADER_FILES "Header Files" )

add_object(
	TARGET vaudio_speex
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VAUDIO_SPEEX_SOURCE_FILES} ${VAUDIO_SPEEX_HEADER_FILES}
)

target_include_directories(
	vaudio_speex PRIVATE

	"${SRCDIR}/engine/voice_codecs/frame_encoder"
	"${SRCDIR}/engine"
	"${SRCDIR}/engine/voice_codecs/speex/source/libspeex"
	"${SRCDIR}/engine/audio/public"
)

target_compile_definitions(
	vaudio_speex PRIVATE

	SPEEX_EXPORTS
)

target_link_directories(
	vaudio_speex PRIVATE

	"$<$<AND:${IS_WINDOWS},$<CONFIG:Release>>:${SRCDIR}/engine/voice_codecs/speex/source/win32/libspeex/2015/release>"
	"$<$<AND:${IS_WINDOWS},$<CONFIG:Debug>>:${SRCDIR}/engine/voice_codecs/speex/source/win32/libspeex/2015/debug>"
	"$<${IS_OSX}:${SRCDIR}/engine/voice_codecs/speex/source/libspeex/osx>"
	"$<${IS_LINUX}:${SRCDIR}/engine/voice_codecs/speex/source/libspeex/linux>"
)

target_link_libraries(
	vaudio_speex PRIVATE

	$<${IS_OSX}:iconv>

	$<${IS_WINDOWS}:libspeex>
	$<${IS_POSIX}:speex>
)
