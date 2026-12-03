#-----------------------------------------------------------------------------
#	soundemittersystem
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( SOUNDEMITTERSYSTEM_SOURCE_FILES )
BEGIN_SRC( SOUNDEMITTERSYSTEM_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"soundemittersystembase.cpp"
			"${SRCDIR}/public/soundparametersinternal.cpp"
		#}
	)
END_SRC( SOUNDEMITTERSYSTEM_SOURCE_FILES "Source Files" )

set( SOUNDEMITTERSYSTEM_HEADER_FILES )
BEGIN_SRC( SOUNDEMITTERSYSTEM_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"soundemittersystembase.h"
			"cbase.h"
		#}
	)
END_SRC( SOUNDEMITTERSYSTEM_HEADER_FILES "Header Files" )

BEGIN_SRC( SOUNDEMITTERSYSTEM_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/color.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/filesystem.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/icommandline.h"
			"${SRCDIR}/public/engine/ienginesound.h"
			"${SRCDIR}/public/vstdlib/ikeyvaluessystem.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/irecipientfilter.h"
			"${SRCDIR}/public/soundemittersystem/isoundemittersystembase.h"
			"${SRCDIR}/public/tier1/keyvalues.h"
			"${SRCDIR}/public/tier0/mem.h"
			"${SRCDIR}/public/tier0/memdbgoff.h"
			"${SRCDIR}/public/tier0/memdbgon.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/vstdlib/random.h"
			"${SRCDIR}/public/soundchars.h"
			"${SRCDIR}/public/soundflags.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utldict.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlsymbol.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/tier2/interval.h"
		#}
	)
END_SRC( SOUNDEMITTERSYSTEM_HEADER_FILES "Public Header Files" )

add_object(
	TARGET soundemittersystem
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${SOUNDEMITTERSYSTEM_SOURCE_FILES} ${SOUNDEMITTERSYSTEM_HEADER_FILES}
)

target_include_directories(
	soundemittersystem PRIVATE

	"."
	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	soundemittersystem PRIVATE

	SOUNDEMITTERSYSTEM_EXPORTS
	_WINDOWS
	PROTECTED_THINGS_ENABLE
)

target_link_libraries(
	soundemittersystem PRIVATE

	$<${IS_OSX}:iconv>

	tier2
)
