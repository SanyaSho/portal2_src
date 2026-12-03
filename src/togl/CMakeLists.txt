#-----------------------------------------------------------------------------
#	togl
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

if( ${IS_WINDOWS} OR ${IS_LINUX} )
set( TOGL_SRCDIR "${SRCDIR}/togl/linuxwin" )
set( TOGL_INCDIR "${SRCDIR}/public/togl/linuxwin" )
elseif( ${IS_OSX} )
set( TOGL_SRCDIR "${SRCDIR}/togl/osx" )
set( TOGL_INCDIR "${SRCDIR}/public/togl/osx" )
endif()

set( TOGL_SOURCE_FILES )
BEGIN_SRC( TOGL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${TOGL_SRCDIR}/dx9asmtogl2.cpp"
			"${TOGL_SRCDIR}/dxabstract.cpp"
			"${TOGL_SRCDIR}/glentrypoints.cpp"
			"${TOGL_SRCDIR}/glmgr.cpp"
			"${TOGL_SRCDIR}/glmgrbasics.cpp"
			"$<${IS_OSX}:${TOGL_SRCDIR}/glmgrcocoa.mm>"
			"${TOGL_SRCDIR}/cglmtex.cpp"
			"${TOGL_SRCDIR}/cglmfbo.cpp"
			"${TOGL_SRCDIR}/cglmprogram.cpp"
			"${TOGL_SRCDIR}/cglmbuffer.cpp"
			"${TOGL_SRCDIR}/cglmquery.cpp"
		#}
	)
END_SRC( TOGL_SOURCE_FILES "Source Files" )

set( TOGL_HEADER_FILES )
BEGIN_SRC( TOGL_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${TOGL_SRCDIR}/dx9asmtogl2.h"
			"$<$<NOT:${IS_OSX}>:${TOGL_SRCDIR}/glmgr_flush.inl>"
		#}
	)
END_SRC( TOGL_HEADER_FILES "Header Files" )

BEGIN_SRC( TOGL_HEADER_FILES "Public Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/togl/rendermechanism.h"
			"${TOGL_INCDIR}/dxabstract.h"
			"${TOGL_INCDIR}/dxabstract_types.h"
			"$<$<NOT:${IS_OSX}>:${TOGL_INCDIR}/glbase.h>"
			"${TOGL_INCDIR}/glentrypoints.h"
			"${TOGL_INCDIR}/glmgr.h"
			"${TOGL_INCDIR}/glmdebug.h"
			"${TOGL_INCDIR}/glmgrbasics.h"
			"${TOGL_INCDIR}/glmgrext.h"
			"${TOGL_INCDIR}/glmdisplay.h"
			"$<$<NOT:${IS_OSX}>:${TOGL_INCDIR}/glmdisplaydb.h>"
			"${TOGL_INCDIR}/glfuncs.h"
			"${TOGL_INCDIR}/cglmtex.h"
			"${TOGL_INCDIR}/cglmfbo.h"
			"${TOGL_INCDIR}/cglmprogram.h"
			"${TOGL_INCDIR}/cglmbuffer.h"
			"${TOGL_INCDIR}/cglmquery.h"
		#}
	)
END_SRC( TOGL_HEADER_FILES "Public Header Files" )

add_object(
	TARGET togl
	SHARED
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${TOGL_SOURCE_FILES} ${TOGL_HEADER_FILES}
)

target_include_directories(
	togl PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	togl PRIVATE

	TOGL_DLL_EXPORT
	PROTECTED_THINGS_ENABLE
	strncpy=use_Q_strncpy_instead
	_snprintf=use_Q_snprintf_instead
)

target_link_libraries(
	togl PRIVATE

	$<${IS_OSX}:${CARBON_LIBRARY};${OPENGL_LIBRARY};${QUARTZ_LIBRARY};${COCOA_LIBRARY};${IOKIT_LIBRARY}>

	tier2
	mathlib
)
