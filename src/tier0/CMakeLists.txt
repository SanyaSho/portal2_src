#-----------------------------------------------------------------------------
#	tier0
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "tier0_inc.cmake" )

set( TIER0_PS3_SOURCE_FILES )
if( ${IS_PS3} )
	BEGIN_SRC( TIER0_PS3_SOURCE_FILES "PS3 Files" )
		SRC_GRP(
			SOURCES
			#{
				"prxexport.cpp"
			#}
		)
	END_SRC( TIER0_PS3_SOURCE_FILES "PS3 Files" )
endif()

if( ${IS_WINDOWS} OR ${IS_X360} OR ${IS_POSIX} )
set(
	TIER0_EXCLUDE_SOURCE_LIST

	"${SRCDIR}/public/tier0/memoverride.cpp"
	"${SRCDIR}/common/ps3/prx.cpp"
)

if( ${IS_PS3} )
list(
	APPEND TIER0_EXCLUDE_SOURCE_LIST

	"${SRCDIR}/common/ps3/prx.cpp"
)
endif()
else()
set(
	TIER0_EXCLUDE_SOURCE_LIST
)
endif()

set(
	TIER0_EXCLUDE_LIB_LIST

	tier0
	tier1
	vstdlib
	interfaces
)

add_object(
	TARGET tier0
	SHARED
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	EXCLUDE_SOURCE ${TIER0_EXCLUDE_SOURCE_LIST}
	EXCLUDE_LIB ${TIER0_EXCLUDE_LIB_LIST}
	SOURCES ${TIER0_PS3_SOURCE_FILES}
)

target_compile_definitions(
	tier0 PRIVATE

	TIER0_DLL_EXPORT
	CROSS_PLATFORM_VERSION=1
	$<$<OR:${IS_PS3},${IS_POSIX}>:POSIX>
	$<$<AND:${IS_WINDOWS},${NOFPO}>:TIER0_FPO_DISABLED> # NOFPO is set in msvc_base.cmake, this is why we check for ${IS_WINDOWS}

	$<${IS_PS3}:PLATFORM_OVERRIDE_TIER0>
)

target_link_libraries(
	tier0 PRIVATE

	$<${IS_WINDOWS}:ws2_32>
)

tier0_inc( tier0 )

##
## TODO - tier0.vpc
##

#$Configuration
#{
#	$General [$X360]
#	{
#		// X360 version publishes to some other directory then copies here so we need to tell VPC to track this
#		// or else it won't know what depends on this project.
#		$AdditionalOutputFiles			"$LIBPUBLIC\$(TargetName).lib"
#	}
#	
#	$Compiler
#	{
#		$PreprocessorDefinitions		"$BASE;TIER0_DLL_EXPORT;CROSS_PLATFORM_VERSION=1"[$WIN32||$WIN64||$X360]
#		$PreprocessorDefinitions		"$BASE;TIER0_DLL_EXPORT;CROSS_PLATFORM_VERSION=1;POSIX" [$PS3||$POSIX]
#		$PreprocessorDefinitions		"$BASE;TIER0_FPO_DISABLED"				[$NOFPO]
#	}
#	$Compiler [$PS3]
#	{
#		$AdditionalIncludeDirectories	"$BASE;&quot;$(SN_PS3_PATH)/ppu/include&quot;"
#		$PreprocessorDefinitions		"$BASE;PLATFORM_OVERRIDE_TIER0"
#	}
#	$SNCCompiler [$PS3]
#	{
#		$ForceIncludes				"platform_override.h"
#	}
#
#	$Linker [$X360]
#	{
#		// 360 publishes the import library via a post build step
#		$ImportLibrary					"$(TargetDir)\$(TargetName).lib"
#
#		// 360 will auto generate a def file for this import library
#		$ModuleDefinitionFile			" "
#		$AdditionalOptions				"$BASE /AUTODEF:xbox\xbox.def"
#	}
#
#	$Linker [!$X360]
#	{
#		// Everyone but 360 build right to the location.
#		$ImportLibrary					"$LIBPUBLIC\$_IMPLIB_PREFIX$OUTBINNAME$_IMPLIB_EXT"
#	}
#
#	$Linker [$PS3]
#	{
#		$AdditionalDependencies			"$BASE &quot;$(SN_PS3_PATH)/ppu/lib/sn/libsn.a&quot; &quot;$(SN_PS3_PATH)/ppu/lib/sn/libsntuner.a&quot;"
#	}
#	
#	$Linker
#	{
#		$AdditionalDependencies			"$BASE ws2_32.lib"							[$WIN32||$WIN64]
#	}
#
#	$PreLinkEvent [$X360]
#	{
#		// Run a pre-link event to clean the .def file from the last link
#		$CommandLine					"if exist xbox\xbox.def del xbox\xbox.def" "\n" \
#										"$BASE"
#	}
#
#	$PreLinkEvent [$PS3]
#	{
#		$CommandLine					"$BASE"
#		$Description					"NOTE - If PRX linking fails, make sure your tier0_staticlib is building in same solution configuration (debug/release) as tier0 prx."
#	}
#
#	$PostBuildEvent [$X360]
#	{
#		// Publish the import lib
#		$CommandLine					"if exist $(TargetDir)$(TargetName).lib copy $(TargetDir)$(TargetName).lib $LIBPUBLIC\$(TargetName).lib" "\n" \
#										"$BASE"
#	}
#	
#	$PostBuildEvent [$PS3]
#	{
#		// Publish the import lib
#		$CommandLine		"if exist $(TargetName)_stub.a move $(TargetName)_stub.a $LIBPUBLIC\$(TargetName).lib" "\n" \
#							"if exist $(TargetName)_verlog.txt del $(TargetName)_verlog.txt" "\n" \
#							"$BASE" "\n"
#	}
#
#	$General [$POSIX]
#	{
#		$GameOutputFile                                 "$OUTBINDIR/$_IMPLIB_PREFIX$OUTBINNAME$_DLL_EXT"
#	}
#
#	$General [$PS3]
#	{
#		$AdditionalProjectDependencies		"$BASE;tier0_staticlib"
#	}
#
#}
#
#$Configuration "Release"
#{
#	$PreBuildEvent [$PS3]
#	{
#		// Clear potentially stale verlog files
#		$CommandLine		"ppu-lv2-prx-exportpickup -o Release_PS3/prxexport.inl Release_tier0staticlib_PS3/prx.obj Release_tier0staticlib_PS3/threadtools.obj Release_tier0staticlib_PS3/vprof.obj Release_tier0staticlib_PS3/dbg.obj Release_tier0staticlib_PS3/logging.obj" "\n" \
#							"if exist tier0_rel_verlog.txt del tier0_rel_verlog.txt" "\n" \
#							"$BASE" "\n"
#	}
#
#	$Linker [$PS3]
#	{
#		$AdditionalDependencies			"$BASE &quot;Release_tier0staticlib_PS3/tier0_staticlib_ps3.lib&quot;"
#	}
#}
#
#$Configuration "Debug"
#{
#	$PreBuildEvent [$PS3]
#	{
#		// Clear potentially stale verlog files
#		$CommandLine		"ppu-lv2-prx-exportpickup -o Debug_PS3/prxexport.inl Debug_tier0staticlib_PS3/prx.obj Debug_tier0staticlib_PS3/threadtools.obj Debug_tier0staticlib_PS3/vprof.obj Debug_tier0staticlib_PS3/dbg.obj Debug_tier0staticlib_PS3/logging.obj" "\n" \
#							"if exist tier0_dbg_verlog.txt del tier0_dbg_verlog.txt" "\n" \
#							"$BASE" "\n"
#	}
#
#	$Linker [$PS3]
#	{
#		$AdditionalDependencies			"$BASE &quot;Debug_tier0staticlib_PS3/tier0_staticlib_ps3.lib&quot;"
#	}
#}
