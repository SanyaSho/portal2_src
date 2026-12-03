#-----------------------------------------------------------------------------
#	TIER0_INC_inc.cmake
#
#	Project Script
#-----------------------------------------------------------------------------

##
## Must exclude "${SRCDIR}/public/tier0/memoverride.cpp" when using this!
##

include_guard( GLOBAL )

function( tier0_inc target )
	set( TIER0_INC_SOURCE_FILES )
	BEGIN_SRC( TIER0_INC_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/unitlib/unitlib.cpp"
				"assert_dialog.cpp"
				"$<${IS_WINDOWS}:assert_dialog.rc>"
				"commandline.cpp"
				"cpu.cpp"
				"cputopology.cpp"
				"$<${IS_POSIX}:cpu_posix.cpp>"
				"dbg.cpp"
				"etwprof.cpp"
				"fasttimer.cpp"
				"logging.cpp"
				"mem.cpp"
				"mem_helpers.cpp"
				"memdbg.cpp"
				"$<${IS_WINDOWS}:memprocessheap.cpp>"
				"memvirt.cpp"
				"memstd.cpp"
				"memvalidate.cpp"
				"dynfunction.cpp"
				"minidump.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$AdditionalOptions				"/EHa" [!$X360&&!$PS3]
				#		}
				#	}
				#}
				"tier0_strtools.cpp"
				"miniprofiler.cpp"
				"$<$<OR:${IS_WINDOWS},${IS_X360},${IS_PS3}>:platform.cpp>"
				"$<${IS_POSIX}:platform_posix.cpp>"
				"platform_independent.cpp"
				"platwindow.cpp"
				"$<${IS_X360}:pmc360.cpp>"
				"$<${IS_WINDOWS}:pme.cpp>"
				"$<$<OR:${IS_PS3},${IS_POSIX}>:pme_posix.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_PS3}>:pmelib.cpp>"
				"progressbar.cpp"
				"$<${IS_PS3}:prx.cpp>"
				"$<${IS_PS3}:prxexport.cpp>"
				"security.cpp"
				"stackstats.cpp"
				"stacktools.cpp"
				"systeminformation.cpp"
				"threadtools.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$AdditionalOptions	"/wd4652" [!$PS3]
				#		}
				#	}
				#}
				"tslist.cpp"
				"vatoms.cpp"
				"vprof.cpp"
				"$<${IS_WINDOWS}:win32consoleio.cpp>"

				"$<$<OR:${IS_X360},${IS_PS3}>:xbox/xbox_system.cpp>"
				"$<${IS_LINUX}:${SRCDIR}/tier1/pathmatch.cpp>"
			#}
		)

		SRC_GRP(
			SUBGROUP "dlmalloc"
			SOURCES
			#{
				"$<$<OR:${IS_WINDOWS},${IS_X360},${IS_PS3}>:dlmalloc/malloc.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$AdditionalOptions				"/EHa" [!$X360&&!$PS3]
				#		}
				#	}
				#}
				"dlmalloc/malloc-2.8.3.h"
			#}
		)
	END_SRC( TIER0_INC_SOURCE_FILES "Source Files" )

	set( TIER0_INC_HEADER_FILES )
	BEGIN_SRC( TIER0_INC_HEADER_FILES "Header Files" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/tier0/basetypes.h"
				"${SRCDIR}/public/tier0/commonmacros.h"
				"${SRCDIR}/public/tier0/cache_hints.h"
				"cputopology.h"
				"${SRCDIR}/public/tier0/dbg.h"
				"${SRCDIR}/public/tier0/dbgflag.h"
				"${SRCDIR}/public/tier0/EventMasks.h"
				"${SRCDIR}/public/tier0/EventModes.h"
				"${SRCDIR}/public/tier0/etwprof.h"
				"${SRCDIR}/public/tier0/fasttimer.h"
				"${SRCDIR}/public/tier0/ia32detect.h"
				"${SRCDIR}/public/tier0/icommandline.h"
				"${SRCDIR}/public/tier0/IOCTLCodes.h"
				"${SRCDIR}/public/tier0/K8PerformanceCounters.h"
				"${SRCDIR}/public/tier0/l2cache.h"
				"$<${IS_X360}:${SRCDIR}/public/tier0/pmc360.h>"
				"${SRCDIR}/public/tier0/logging.h"
				"${SRCDIR}/public/tier0/mem.h"
				"mem_helpers.h"
				"mem_impl_type.h"
				"${SRCDIR}/public/tier0/memalloc.h"
				"${SRCDIR}/public/tier0/memdbgoff.h"
				"${SRCDIR}/public/tier0/memdbgon.h"
				"$<${IS_PS3}:${SRCDIR}/public/tier0/memoverride_ps3.h>"
				"memstd.h"
				"${SRCDIR}/public/tier0/memvirt.h"
				"${SRCDIR}/public/tier0/minidump.h"
				"${SRCDIR}/public/tier0/miniprofiler.h"
				"${SRCDIR}/public/tier0/microprofiler.h"
				"${SRCDIR}/public/tier0/P4PerformanceCounters.h"
				"${SRCDIR}/public/tier0/P5P6PerformanceCounters.h"
				"pch_tier0.h"
				"tier0_strtools.h"
				"${SRCDIR}/public/tier0/platform.h"
				"$<${IS_PS3}:${SRCDIR}/public/tier0/platform_override.h>"
				"${SRCDIR}/public/tier0/platwindow.h"
				"${SRCDIR}/public/tier0/PMELib.h"
				"${SRCDIR}/public/tier0/progressbar.h"
				"resource.h"
				"${SRCDIR}/public/tier0/stackstats.h"
				"${SRCDIR}/public/tier0/stacktools.h"
				"${SRCDIR}/public/tier0/systeminformation.h"
				"${SRCDIR}/public/tier0/threadtools.h"
				"${SRCDIR}/public/tier0/threadtools.inl"
				"${SRCDIR}/public/tier0/tslist.h"
				"${SRCDIR}/public/tier0/validator.h"
				"${SRCDIR}/public/tier0/valobject.h"
				"${SRCDIR}/public/tier0/valve_off.h"
				"${SRCDIR}/public/tier0/valve_on.h"
				"${SRCDIR}/public/tier0/vatoms.h"
				"${SRCDIR}/public/tier0/vprof.h"
				"${SRCDIR}/public/tier0/vprof_sn.h"
				"${SRCDIR}/public/tier0/wchartypes.h"
				"$<${IS_WINDOWS}:${SRCDIR}/public/tier0/win32consoleio.h>"
				"${SRCDIR}/public/tier0/xbox_codeline_defines.h"
				"${SRCDIR}/public/tier0/dynfunction.h"
			#}
		)
	END_SRC( TIER0_INC_HEADER_FILES "Header Files" )

	set( TIER0_INC_DESKEY_SOURCE_FILES )
	BEGIN_SRC( TIER0_INC_DESKEY_SOURCE_FILES "DESKey" )
		SRC_GRP(
			SOURCES
			#{
				"DESKey/ALGO.H"
				"DESKey/ALGO32.LIB"
				"DESKey/DK2WIN32.H"
				"DESKey/DK2WIN32.LIB"
			#}
		)
	END_SRC( TIER0_INC_DESKEY_SOURCE_FILES "DESKey" )

	set( TIER0_INC_XBOX_SOURCE_FILES )
	if( ${IS_X360} )
		BEGIN_SRC( TIER0_INC_XBOX_SOURCE_FILES "Xbox" )
			SRC_GRP(
				SUBGROUP "Source Files"
				SOURCES
				#{
 					"xbox/xbox_console.cpp"
					"xbox/xbox_system.cpp"
					"xbox/xbox_win32stubs.cpp"
				#}
			)
			SRC_GRP(
				SUBGROUP "Header Files"
				SOURCES
				#{
					"${SRCDIR}/common/xbox/xbox_console.h"
					"${SRCDIR}/common/xbox/xbox_core.h"
					"${SRCDIR}/common/xbox/xbox_win32stubs.h"
				#}
			)
		END_SRC( TIER0_INC_XBOX_SOURCE_FILES "Xbox" )
	endif()

	set( TIER0_INC_PS3_DEBUGGER_SOURCE_FILES )
	if( ${IS_PS3} )
		BEGIN_SRC( TIER0_INC_PS3_DEBUGGER_SOURCE_FILES "PS3 debugger" )
			SRC_GRP(
				SUBGROUP "Source Files"
				SOURCES
				#{
 					"ps3/ps3_console.cpp"
				#}
			)
			SRC_GRP(
				SUBGROUP "Header Files"
				SOURCES
				#{
					"${SRCDIR}/common/ps3/ps3_console.h"
					"${SRCDIR}/common/ps3/ps3_win32stubs.h"
				#}
			)
		END_SRC( TIER0_INC_PS3_DEBUGGER_SOURCE_FILES "PS3 debugger" )
	endif()

	set( TIER0_INC_MANIFEST_FILES )
	if( ${IS_WINDOWS} )
		BEGIN_SRC( TIER0_INC_MANIFEST_FILES "Manifest Files" )
			SRC_GRP(
				SOURCES
				#{
					"valveetwprovider.man"
					#{
					#	$Configuration
					#	{
					#		$CustomBuildStep
					#		{
					#			$CommandLine	"mc.exe -um $(InputFilename) -z $(InputName)Events"
					#			$Description	"Compiling ETW manifest file"
					#			$Outputs		"$(InputName)Events.h;$(InputName)Events.rc"
					#		}
					#	}
					#}
				#}
			)
		END_SRC( TIER0_INC_MANIFEST_FILES "Manifest Files" )
	endif()

	target_sources(
		${target} PRIVATE
		${TIER0_INC_SOURCE_FILES} ${TIER0_INC_HEADER_FILES} ${TIER0_INC_DESKEY_SOURCE_FILES} ${TIER0_INC_XBOX_SOURCE_FILES} ${TIER0_INC_PS3_DEBUGGER_SOURCE_FILES} ${TIER0_INC_MANIFEST_FILES}
	)
endfunction()
