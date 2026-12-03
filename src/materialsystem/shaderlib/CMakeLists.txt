#-----------------------------------------------------------------------------
#	shaderlib
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "shaderlib_inc.cmake" )

set( SHADERLIB_HEADER_FILES )
BEGIN_SRC( SHADERLIB_HEADER_FILES "External Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/tier0/basetypes.h"
			"${SRCDIR}/public/tier0/commonmacros.h"
			"${SRCDIR}/public/tier0/dbg.h"
			"${SRCDIR}/public/tier0/fasttimer.h"
			"${SRCDIR}/public/appframework/iappsystem.h"
			"${SRCDIR}/public/tier0/icommandline.h"
			"${SRCDIR}/public/icvar.h"
			"${SRCDIR}/public/materialsystem/imaterial.h"
			"${SRCDIR}/public/materialsystem/imaterialsystem.h"
			"${SRCDIR}/public/materialsystem/imaterialsystemhardwareconfig.h"
			"${SRCDIR}/public/materialsystem/imaterialvar.h"
			"${SRCDIR}/public/materialsystem/imesh.h"
			"${SRCDIR}/public/materialsystem/ishader.h"
			"${SRCDIR}/public/materialsystem/ishaderapi.h"
			"${SRCDIR}/public/materialsystem/ishadersystem.h"
			"${SRCDIR}/public/materialsystem/itexture.h"
			"${SRCDIR}/public/materialsystem/materialsystem_config.h"
			"${SRCDIR}/public/tier0/memdbgoff.h"
			"${SRCDIR}/public/tier0/memdbgon.h"
			"${SRCDIR}/public/tier0/platform.h"
			"${SRCDIR}/public/string_t.h"
			"${SRCDIR}/public/tier1/strtools.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/public/mathlib/vector.h"
			"${SRCDIR}/public/mathlib/vector2d.h"
			"${SRCDIR}/public/mathlib/vector4d.h"
			"${SRCDIR}/public/mathlib/vmatrix.h"
			"${SRCDIR}/public/mathlib/vplane.h"
			"${SRCDIR}/public/vstdlib/vstdlib.h"
		#}
	)
END_SRC( SHADERLIB_HEADER_FILES "External Header Files" )

add_object(
	TARGET shaderlib
	STATIC
	SOURCES ${SHADERLIB_HEADER_FILES}
)

include_shaderlib( shaderlib "${SRCDIR}/materialsystem/shaderlib" )

target_compile_definitions(
	shaderlib PRIVATE

	FAST_MATERIALVAR_ACCESS
)

target_include_directories(
	shaderlib PRIVATE

	"${SRCDIR}/materialsystem"
)
