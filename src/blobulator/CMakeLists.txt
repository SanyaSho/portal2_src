#-----------------------------------------------------------------------------
#	blobulator / blobulator_job
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )


##
## blobulator
##

set( BLOBULATOR_SOURCE_FILES )
BEGIN_SRC( BLOBULATOR_SOURCE_FILES "" )
	SRC_GRP(
		SUBGROUP "Util"
		SOURCES
		#{
			"util/Constants.cpp"
			"util/fasttrunc.cpp"
			"util/rand.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Implicit"
		SOURCES
		#{
			"implicit/impparticle.cpp"
			"implicit/hashparticlecache.cpp"
			"implicit/hashrenderer.cpp"
			"implicit/impconsttable_winding.h"
			"implicit/impconsttable_winding_ccw.h"
			"implicit/impconsttable_winding_ccw2.h"
			"implicit/impconsttable_winding_ccw2_tris.h"
			"implicit/imptiler.cpp"
			"implicit/imprenderer.cpp"
			"implicit/infhashparticlecache.cpp"
			"implicit/infhashrenderer.cpp"
			"implicit/mcparticlecache.cpp"
			"implicit/mcrenderer.cpp"
			"implicit/projectingparticlecache.cpp"
			"implicit/volumetricparticlecache.cpp"
			"implicit/sideprojectingparticlecache.cpp"
			"implicit/sweeprenderer.cpp"
			"implicit/volumetricsweeprenderer.cpp"
			"implicit/syncro.cpp"
			"implicit/userfunctions.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "BucketImplementation"
		SOURCES
		#{
			"bucket_implementation/cbucket_blob_renderer.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "SectionImplementation"
		SOURCES
		#{
			"section_implementation/csection_blob_renderer.cpp"
			"section_implementation/cjob_cache.cpp"
			"section_implementation/cfragmented_vertex_buffer.cpp"
			"section_implementation/cthread_data.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "JobImplementation"
		SOURCES
		#{
			"job_implementation/job_csection_blob_renderer.cpp"
			"job_implementation/job_cjob_cache.cpp"
			"job_implementation/job_cfragmented_vertex_buffer.cpp"
			"job_implementation/job_cthread_data.cpp"
			"job_implementation/job_csection.cpp"
			"$<${IS_PS3}:job_implementation/job_vjob_instance.cpp>"
			"$<${IS_PS3}:job_implementation/job_vjob_instance.h>"
		#}
	)

	SRC_GRP(
		SUBGROUP "LightBucketImplementation"
		SOURCES
		#{
			"light_bucket_implementation/light_csection_blob_renderer.cpp"
			"light_bucket_implementation/light_cjob_cache.cpp"
			"light_bucket_implementation/light_cfragmented_vertex_buffer.cpp"
			"light_bucket_implementation/light_cthread_data.cpp"
			"light_bucket_implementation/light_csection.cpp"
			"$<${IS_PS3}:light_bucket_implementation/light_vjob_instance.cpp>"
			"$<${IS_PS3}:light_bucket_implementation/light_vjob_instance.h>"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/index3d.h"
			"${SRCDIR}/common/blobulator/point3d.h"
			"${SRCDIR}/common/blobulator/smartarray.h"
			"${SRCDIR}/common/blobulator/timer.h"
			"${SRCDIR}/common/blobulator/iblob_renderer.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//Util"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/util/fasttrunc.h"
			"${SRCDIR}/common/blobulator/util/constants.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//VertexBuffers"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/vertexbuffers/indextristripvertexbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/indextrivertexbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/localbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/mtindextrivertexbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/sortedindextrivertexbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/tristripvertexbuffer.h"
			"${SRCDIR}/common/blobulator/vertexbuffers/vertexbuffer.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//Physics"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/physics/physparticle.h"
			"${SRCDIR}/common/blobulator/physics/physparticlecache.h"
			"${SRCDIR}/common/blobulator/physics/physparticlecache_inl.h"
			"${SRCDIR}/common/blobulator/physics/phystiler.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//Implicit"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/implicit/impparticle.h"
			"${SRCDIR}/common/blobulator/implicit/hashparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/hashrenderer.h"
			"${SRCDIR}/common/blobulator/implicit/impdefines.h"
			"${SRCDIR}/common/blobulator/implicit/imprenderer.h"
			"${SRCDIR}/common/blobulator/implicit/imptiler.h"
			"${SRCDIR}/common/blobulator/implicit/infhashparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/infhashrenderer.h"
			"${SRCDIR}/common/blobulator/implicit/mcparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/mcrenderer.h"
			"${SRCDIR}/common/blobulator/implicit/particlecache.h"
			"${SRCDIR}/common/blobulator/implicit/projectingparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/volumetricparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/sideprojectingparticlecache.h"
			"${SRCDIR}/common/blobulator/implicit/sweeprenderer.h"
			"${SRCDIR}/common/blobulator/implicit/volumetricsweeprenderer.h"
			"${SRCDIR}/common/blobulator/implicit/syncro.h"
			"${SRCDIR}/common/blobulator/implicit/userfunctions.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//BucketImplementation"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/bucket_implementation/cbucket.h"
			"${SRCDIR}/common/blobulator/bucket_implementation/cbucket_blob_renderer.h"
			"${SRCDIR}/common/blobulator/bucket_implementation/ccorner_info.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//SectionImplementation"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/section_implementation/cbucket.h"
			"${SRCDIR}/common/blobulator/section_implementation/csection.h"
			"${SRCDIR}/common/blobulator/section_implementation/csection_blob_renderer.h"
			"${SRCDIR}/common/blobulator/section_implementation/ccorner_info.h"
			"${SRCDIR}/common/blobulator/section_implementation/cfragment_info.h"
			"${SRCDIR}/common/blobulator/section_implementation/cfragmented_vertex_buffer.h"
			"${SRCDIR}/common/blobulator/section_implementation/cjob_cache.h"
			"${SRCDIR}/common/blobulator/section_implementation/cthread_data.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//JobImplementation"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/job_implementation/job_details.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_cbucket.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_csection.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_csection_blob_renderer.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_ccorner_info.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_cfragment_info.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_cfragmented_vertex_buffer.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_cjob_cache.h"
			"${SRCDIR}/common/blobulator/job_implementation/job_cthread_data.h"
			"${SRCDIR}/common/blobulator/job_implementation/csoftware_cache.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Interface//LightBucketImplementation"
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_details.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csection.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csection_pool.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csection_blob_renderer.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_ccorner_info.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cfragment_info.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cfragmented_vertex_buffer.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cjob_cache.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cthread_data.h"
			"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csoftware_cache.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Physics"
		SOURCES
		#{
			"physics/physparticle.cpp"
			"physics/physparticlecache.cpp"
			"physics/phystiler.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "VertexBuffers"
		SOURCES
		#{
			"vertexbuffers/indextristripvertexbuffer.cpp"
			"vertexbuffers/indextristripvertexbuffer_inl.h"
			"vertexbuffers/indextrivertexbuffer.cpp"
			"vertexbuffers/indextrivertexbuffer_inl.h"
			"vertexbuffers/localbuffer.cpp"
			"vertexbuffers/mtindextrivertexbuffer.cpp"
			"vertexbuffers/mtindextrivertexbuffer_inl.h"
			"vertexbuffers/sortedindextrivertexbuffer.cpp"
			"vertexbuffers/sortedindextrivertexbuffer_inl.h"
			"vertexbuffers/tristripvertexbuffer.cpp"
			"vertexbuffers/tristripvertexbuffer_inl.h"
			"vertexbuffers/vertexbuffer_inl.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Common"
		SOURCES
		#{
			"common/blobrender.cpp"
		#}
	)
END_SRC( BLOBULATOR_SOURCE_FILES "" )

add_object(
	TARGET blobulator
	STATIC
	SOURCES ${BLOBULATOR_SOURCE_FILES}
)

target_force_include(
	blobulator PRIVATE

	"${SRCDIR}/public/tier0/platform.h"
)

target_include_directories(
	blobulator PRIVATE

	"${SRCDIR}/game/client"
)

target_compile_definitions(
	blobulator PRIVATE

	BLOBULATOR_LIB
)

##
## TODO - blobulator.vpc
##

#$Configuration
#{
#	$Compiler
#	{
#		$PreprocessorDefinitions			"$BASE;BLOBULATOR_LIB"
#		$AdditionalIncludeDirectories		"$BASE,${SRCDIR}\game\client"
#		$DisableSpecificWarnings			"$BASE;429" [$PS3]
#		$ForceIncludes				"tier0\platform.h" [$WIN32||$POSIX]
#	}
#}
#
#$Configuration "Release"
#{
#	$Compiler [$WIN32]
#	{
#		// TODO (ilya): I don't think buffer security check is necessary
#		$BufferSecurityCheck				"Yes"
#		// TODO (ilya): Should this be set to SSE instead of SSE2?
#		$EnableEnhancedInstructionSet		"Streaming SIMD Extensions 2 (/arch:SSE2)"
#	}
#
#	$Compiler [$X360]
#	{
#		// TODO (ilya): I don't think buffer security check is necessary
#		//$BufferSecurityCheck				"Yes"
#	}
#}


##
## blobulator_job
##

if( ${IS_PS3} )
set( BLOBULATOR_JOB_SOURCE_FILES )
BEGIN_SRC( BLOBULATOR_JOB_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"util/constants.cpp"
		#}
	)

	if( 0 )
		SRC_GRP(
			SUBGROUP "JobImplementation"
			SOURCES
			#{
				# SPU specific
				"job_implementation/spu/blobulator_job.cpp"
				# Code shared between SPU and PPU
				# All files here should come from the \job_implementation\ folder.
				# And file name prefixed with "job_"
				"job_implementation/job_cthread_data.cpp"
				"job_implementation/job_csection.cpp"
				"job_implementation/job_cjob_cache.cpp"
			#}
		)
	endif()

	if( 1 )
		SRC_GRP(
			SUBGROUP "LightBucketImplementation"
			SOURCES
			#{
				# SPU specific
				"light_bucket_implementation/spu/light_blobulator_job.cpp"
				# Code shared between SPU and PPU
				# All files here should come from the \light_bucket_implementation\ folder.
				# And file name prefixed with "light_"
				"light_bucket_implementation/light_cthread_data.cpp"
				"light_bucket_implementation/light_csection.cpp"
				"light_bucket_implementation/light_cjob_cache.cpp"
			#}
		)
	endif()
END_SRC( BLOBULATOR_SOURCE_FILES "Source Files" )

set( BLOBULATOR_JOB_HEADER_FILES )
BEGIN_SRC( BLOBULATOR_JOB_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/common/blobulator/smartarray.h"
			"${SRCDIR}/common/blobulator/util/constants.h"
		#}
	)

	if( 0 )
		SRC_GRP(
			SUBGROUP "JobImplementation"
			SOURCES
			#{
				"job_implementation/spu/blobulator_job.h"
				"${SRCDIR}/common/blobulator/job_implementation/spu/threadtools.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_cthread_data.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_csection.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_details.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_cjob_cache.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_cfragment_info.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_ccorner_info.h"
				"${SRCDIR}/common/blobulator/job_implementation/job_cbucket.h"
				"${SRCDIR}/common/blobulator/job_implementation/csoftware_cache.h"
			#}
		)
	endif()

	if( 1 )
		SRC_GRP(
			SUBGROUP "LightBucketImplementation"
			SOURCES
			#{
				"job_implementation/spu/blobulator_job.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/spu/light_threadtools.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cthread_data.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csection.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_details.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cjob_cache.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cfragment_info.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_ccorner_info.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_cbucket.h"
				"${SRCDIR}/common/blobulator/light_bucket_implementation/light_csoftware_cache.h"
			#}
		)
	endif()
END_SRC( BLOBULATOR_JOB_HEADER_FILES "Header Files" )

add_object(
	TARGET blobulator_job
	STATIC
	SOURCES ${BLOBULATOR_JOB_SOURCE_FILES} ${BLOBULATOR_JOB_HEADER_FILES}
)

##
## TODO - blobulator_job.vpc
##

#$Configuration
#{
#	$GCCCompiler
#	{
#		// specify this to initialize CRT in the job
#		$SPURSUsage				"Job with CRT init (-mspurs-job-initialize)"
#
#		$PreprocessorDefinitions	"$BASE;USE_LSGUARD"				[!$CERT]
#	}
#
#	$GCCLinker
#	{
#		// for the JobQueue functionality, specify this library; do not use $BASE to avoid accidental code bloat due to using not-strictly-necessary functionality
#		$AdditionalDependencies				"$(SCE_PS3_ROOT)\target\spu\lib\pic\libspurs_jq.a $(SCE_PS3_ROOT)\target\spu\lib\pic\libdma.a $(SCE_PS3_ROOT)\target\spu\lib\pic\libatomic.a"
#		$AdditionalDependencies				"$BASE $(SCE_PS3_ROOT)\target\spu\lib\pic\liblsguard.a"		[!$CERT]
#
#		// specify this to initialize CRT in the job
#		$SPURSUsage				"Job with CRT init (-mspurs-job-initialize)"
#	}
#}
endif()
