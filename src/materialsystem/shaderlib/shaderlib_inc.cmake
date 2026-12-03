include_guard( GLOBAL )

function( include_shaderlib target shaderlibdir )
	set( SHADERLIB_SOURCE_FILES )
	BEGIN_SRC( SHADERLIB_SOURCE_FILES "ShaderLib" )
		SRC_GRP(
			SUBGROUP "Source Files"
			SOURCES
			#{
				"${shaderlibdir}/baseshader.cpp"
				"${shaderlibdir}/shaderdll.cpp"
				"${shaderlibdir}/shaderlib_cvar.cpp"
			#}
		)

		SRC_GRP(
			SUBGROUP "Header Files"
			SOURCES
			#{
				"${shaderlibdir}/shaderdll_global.h"
				"${shaderlibdir}/shaderlib_cvar.h"
				"${SRCDIR}/public/shaderlib/baseshader.h"
				"${SRCDIR}/public/shaderlib/cshader.h"
				"${SRCDIR}/public/shaderlib/shaderdll.h"
				"${SRCDIR}/public/shaderlib/commandbuilder.h"
			#}
		)
	END_SRC( SHADERLIB_SOURCE_FILES "ShaderLib" )

	target_sources( ${target} PRIVATE ${SHADERLIB_SOURCE_FILES} )
endfunction()
