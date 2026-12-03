include_guard( GLOBAL )

function( include_shaderapidx9 target shaderapidx9dir )
	set( SHADERAPIDX9_SOURCE_FILES )
	BEGIN_SRC( SHADERAPIDX9_SOURCE_FILES "ShaderApiDx9" )
		SRC_GRP(
			SUBGROUP "Source Files"
			SOURCES
			#{
				"${shaderapidx9dir}/cmatrixstack.cpp"
				"${shaderapidx9dir}/colorformatdx8.cpp"
				"${shaderapidx9dir}/d3d_async.cpp"
				"${SRCDIR}/public/filesystem_helpers.cpp"
				"$<${IS_PS3}:${SRCDIR}/public/vjobs/edgegeom_shared.cpp>"
				"${shaderapidx9dir}/hardwareconfig.cpp"
				"${shaderapidx9dir}/meshbase.cpp"
				"${shaderapidx9dir}/meshdx8.cpp"
				"$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${shaderapidx9dir}/recording.cpp>"
				"${shaderapidx9dir}/shaderapidx8.cpp"
				"${shaderapidx9dir}/shaderdevicebase.cpp"
				"${shaderapidx9dir}/shaderapibase.cpp"
				"${shaderapidx9dir}/shaderdevicedx8.cpp"
				"${shaderapidx9dir}/shadershadowdx8.cpp"
				"${shaderapidx9dir}/texturedx8.cpp"
				"${shaderapidx9dir}/transitiontable.cpp"
				"${shaderapidx9dir}/cvballoctracker.cpp"
				"${shaderapidx9dir}/vertexdecl.cpp"
				"${shaderapidx9dir}/vertexshaderdx8.cpp"
				"$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${shaderapidx9dir}/wmi.cpp>"
				"$<${IS_X360}:${shaderapidx9dir}/textureheap.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobchain.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobchain4.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobutils.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/spu_job_shared.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/spugcm_lsring.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/spugcm_shared.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/dxabstract_gcm_shared.cpp>"
				"$<$<NOT:${IS_WINDOWS}>:${shaderapidx9dir}/winutils.cpp>"
			#}
		)

		if( ${IS_WINDOWS} AND NOT ${USE_GL} )
			SRC_GRP(
				SUBGROUP "Nvidia Stereo Header Files"
				SOURCES
				#{
					"${shaderapidx9dir}/hl2stereo.h"
				#}
			)

			SRC_GRP(
				SUBGROUP "DirectX Header Files"
				SOURCES
				#{
					"${SRCDIR}/dx9sdk/include/d3dx9.h"
					"${SRCDIR}/dx9sdk/include/d3dx9anim.h"
					"${SRCDIR}/dx9sdk/include/d3dx9core.h"
					"${SRCDIR}/dx9sdk/include/d3dx9effect.h"
					"${SRCDIR}/dx9sdk/include/d3dx9math.h"
					"${SRCDIR}/dx9sdk/include/d3dx9math.inl"
					"${SRCDIR}/dx9sdk/include/d3dx9mesh.h"
					"${SRCDIR}/dx9sdk/include/d3dx9shader.h"
					"${SRCDIR}/dx9sdk/include/d3dx9shape.h"
					"${SRCDIR}/dx9sdk/include/d3dx9tex.h"
				#}
			)
		endif()

		SRC_GRP(
			SUBGROUP "Public Header Files"
			SOURCES
			#{
				"${SRCDIR}/public/shaderapi/ishaderdevice.h"
				"${SRCDIR}/public/shaderapi/ishaderutil.h"
				"${SRCDIR}/public/shaderapi/ishaderapi.h"
				"${SRCDIR}/public/shaderapi/ishaderdynamic.h"
				"${SRCDIR}/public/shaderapi/ishadershadow.h"
				"${SRCDIR}/public/shaderapi/commandbuffer.h"
				"${SRCDIR}/public/materialsystem/idebugtextureinfo.h"
				"${SRCDIR}/public/materialsystem/ivballoctracker.h"
				"${SRCDIR}/public/materialsystem/shader_vcs_version.h"
				"${SRCDIR}/public/vjobs/fpcpatch_shared.h"
				"${SRCDIR}/public/vjobs/spudrawqueue_shared.h"
				"${SRCDIR}/public/vjobs/pcring.h"
				"${SRCDIR}/public/vjobs/root.h"
			#}
		)

		SRC_GRP(
			SUBGROUP "Header Files"
			SOURCES
			#{
				"${shaderapidx9dir}/transitiontable.h"
				"${shaderapidx9dir}/vertexdecl.h"
				"${shaderapidx9dir}/cmatrixstack.h"
				"${shaderapidx9dir}/colorformatdx8.h"
				"$<${IS_WINDOWS}:${shaderapidx9dir}/d3d_async.h>"
				"${shaderapidx9dir}/dynamicib.h"
				"${shaderapidx9dir}/dynamicvb.h"
				"${shaderapidx9dir}/hardwareconfig.h"
				"${shaderapidx9dir}/meshbase.h"
				"${shaderapidx9dir}/imeshdx8.h"
				"${shaderapidx9dir}/locald3dtypes.h"
				"${shaderapidx9dir}/recording.h"
				"${shaderapidx9dir}/shaderapidx8.h"
				"${shaderapidx9dir}/shaderdevicebase.h"
				"${shaderapidx9dir}/shaderapibase.h"
				"${shaderapidx9dir}/shaderdevicedx8.h"
				"${shaderapidx9dir}/shaderapidx8_global.h"
				"${shaderapidx9dir}/shadershadowdx8.h"
				"${shaderapidx9dir}/stubd3ddevice.h"
				"${shaderapidx9dir}/texturedx8.h"
				"${shaderapidx9dir}/vertexshaderdx8.h"
				"$<$<AND:${IS_WINDOWS},$<NOT:${USE_GL}>>:${shaderapidx9dir}/wmi.h>"
				"$<${IS_X360}:${shaderapidx9dir}/textureheap.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/ps3_gcm_shared.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/ps3_gcm_config.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobchain.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobchain4.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobutils.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobpool.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/ps3gcmmemory.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/dxabstract_gcm_shared.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/rsx_spu_double_ring.h>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/spu_utlvector.h>"
				"$<${IS_PS3}:${shaderapidx9dir}/hardwareconfig_ps3nonvirt.h>"
				"$<${IS_PS3}:${shaderapidx9dir}/hardwareconfig_ps3nonvirt.inl>"
				"$<${IS_PS3}:${shaderapidx9dir}/shaderapidx8_ps3nonvirt.inl>"
			#}
		)
	END_SRC( SHADERAPIDX9_SOURCE_FILES "ShaderApiDx9" )

	target_sources( ${target} PRIVATE ${SHADERAPIDX9_SOURCE_FILES} )
endfunction()
