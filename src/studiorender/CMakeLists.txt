#-----------------------------------------------------------------------------
#	studiorender
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( STUDIORENDER_SOURCE_FILES )
BEGIN_SRC( STUDIORENDER_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"studiorender.cpp"
			"studiorendercontext.cpp"
			"flexrenderdata.cpp"
			"r_studio.cpp"
			"r_studiodecal.cpp"
			"r_studiodraw.cpp"
			"r_studiodraw_computeflexedvertex.cpp"
			"r_studioflex.cpp"
			"r_studiosubd.cpp"
			"r_studiosubd_patches.cpp"
			"r_studiogettriangles.cpp"
			"r_studiolight.cpp"
		#}
	)
END_SRC( STUDIORENDER_SOURCE_FILES "Source Files" )

set( STUDIORENDER_HEADER_FILES )
BEGIN_SRC( STUDIORENDER_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"r_studiolight.h"
			"r_studiosubd_patches.h"
			"studiorender.h"
			"studiorendercontext.h"
			"flexrenderdata.h"
		#}
	)
END_SRC( STUDIORENDER_HEADER_FILES "Header Files" )

BEGIN_SRC( STUDIORENDER_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/basehandle.h"
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/bspflags.h"
			"${SRCDIR}/public/clientstats.h"
			"${SRCDIR}/public/cmodel.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/mathlib/compressed_vector.h"
			"${SRCDIR}/public/const.h"
			"${SRCDIR}/public/tier1/convar.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/gametrace.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/icommandline.h"
			"${SRCDIR}/public/ihandleentity.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialsystem.h"
			"${SRCDIR}/public/materialsystem/imaterialsystemhardwareconfig.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/materialsystem/imesh.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/public/istudiorender.h"
			"${SRCDIR}/public/materialsystem/itexture.h"
			"${SRCDIR}/public/mathlib/mathlib.h"
			"${SRCDIR}/public/measure_section.h"
			"${SRCDIR}/public/tier0/mem.h"
			"${SRCDIR}/public/tier0/memalloc.h"
			"${SRCDIR}/public/tier0/memdbgoff.h"
			"${SRCDIR}/public/tier0/memdbgon.h"
			"${SRCDIR}/public/model_types.h"
			"${SRCDIR}/public/optimize.h"
			"${SRCDIR}/public/pixelwriter.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/studio.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/vcollide.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/mathlib/vplane.h"
			"${SRCDIR}/public/tier0/vprof.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
			"${SRCDIR}/public/vtf/vtf.h"
			"${SRCDIR}/public/tier1/utlstringmap.h"
		#}
	)
END_SRC( STUDIORENDER_HEADER_FILES "Public Header Files" )

add_object(
	TARGET studiorender
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${STUDIORENDER_SOURCE_FILES} ${STUDIORENDER_HEADER_FILES}
)

target_compile_definitions(
	studiorender PRIVATE

	STUDIORENDER_EXPORTS
	PROTECTED_THINGS_ENABLE
)

if( ${IS_PS3} )
target_compile_options(
	studiorender PRIVATE

	--pending_instantiations=256
)
endif()

target_link_libraries(
	studiorender PRIVATE

	$<${IS_OSX}:iconv>

	vstdlib
	bitmap
	mathlib
	tier2
	tier3
)
