#-----------------------------------------------------------------------------
#	launcher_main
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( OUTBINNAME "portal2" )

set( LAUNCHER_MAIN_SOURCE_FILES )
BEGIN_SRC( LAUNCHER_MAIN_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/ps3_pathinfo.h"
			"main.cpp"
			"$<${IS_PS3}:errorrenderloop.cpp>"
			"$<${IS_PS3}:errorrenderloop.h>"
			"$<${IS_PS3}:errorshader.vp>"
			"$<${IS_PS3}:errorshader.fp>"
			"$<${IS_PS3}:ps3_pathinfo.cpp>"
		#}
	)
END_SRC( LAUNCHER_MAIN_SOURCE_FILES "Source Files" )

set( LAUNCHER_MAIN_RESOURCE_FILES )
BEGIN_SRC( LAUNCHER_MAIN_RESOURCE_FILES "Resources" )
	SRC_GRP(
		SOURCES
		#{
			"launcher_main.rc"
			"${SRCDIR}/launcher/res/launcher.ico"
		#}
	)
END_SRC( LAUNCHER_MAIN_RESOURCE_FILES "Resources" )

if( NOT ${IS_PS3} )
set(
	LAUNCHER_MAIN_EXCLUDE_SOURCE

	"${SRCDIR}/public/tier0/memoverride.cpp"
)
else()
set(
	LAUNCHER_MAIN_EXCLUDE_SOURCE

	""
)
endif()

set(
	LAUNCHER_MAIN_EXCLUDE_LIB

	tier0
	tier1
	vstdlib
)

add_object(
	TARGET launcher_main
	EXECUTABLE WIN32 LARGEADDRESSAWARE
	INSTALL_OUTNAME "${OUTBINNAME}"
	INSTALL_DEST "${GAMEDIR}"
	EXCLUDE_SOURCE ${LAUNCHER_MAIN_EXCLUDE_SOURCE}
	EXCLUDE_LIB ${LAUNCHER_MAIN_EXCLUDE_LIB}
	SOURCES ${LAUNCHER_MAIN_SOURCE_FILES} ${LAUNCHER_MAIN_RESOURCE_FILES}
)

target_compile_definitions(
	launcher_main PRIVATE

	$<${RATINGSBUILD}:RATINGSBUILD>
)

##
## TODO - launcher_main.vpc
##

#$Macro DEMOSUFFIX "_demo\"				[$DEMO]
#$MacroEmptyString DEMOSUFFIX "empty"	[!$DEMO]
#
#$Macro	"PS3MEMOVERRIDE" "--wrap=abort --wrap=malloc --wrap=calloc --wrap=memalign --wrap=realloc --wrap=reallocalign --wrap=malloc_usable_size --wrap=malloc_stats --wrap=free"
#
#$CustomBuildStep "fp"  
#{
#	$CommandLine    "$(SCE_PS3_ROOT)\host-win32\Cg\bin\sce-cgc -quiet -profile sce_fp_rsx -o &quot;$(InputName).fpo&quot; &quot;$(InputPath)&quot;&#x0D;&#x0A;$(SCE_PS3_ROOT)\host-win32\ppu\bin\ppu-lv2-objcopy -I binary -O elf64-powerpc-celloslv2 -B powerpc &quot;$(InputName).fpo&quot; &quot;$(IntDir)\$(InputName).fp.ppu.o&quot;"
#	$Description	"Fragment Program $(InputFileName) produces $(InputName).fpo produces $(InputName).fp.ppu.o"
#	$Outputs		"$(InputName).fpo;$(IntDir)\$(InputName).fp.ppu.o"
#}
#
#$CustomBuildStep "vp"  
#{
#	$CommandLine    "$(SCE_PS3_ROOT)\host-win32\Cg\bin\sce-cgc -quiet -profile sce_vp_rsx -o &quot;$(InputName).vpo&quot; &quot;$(InputPath)&quot;&#x0D;&#x0A;$(SCE_PS3_ROOT)\host-win32\ppu\bin\ppu-lv2-objcopy -I binary -O elf64-powerpc-celloslv2 -B powerpc &quot;$(InputName).vpo&quot; &quot;$(IntDir)\$(InputName).vp.ppu.o&quot;"
#	$Description	"Vertex Program $(InputFileName) produces $(InputName).vpo produces $(InputName).vp.ppu.o"
#	$Outputs		"$(InputName).vpo;$(IntDir)\$(InputName).vp.ppu.o"
#}
#
#$Configuration
#{
#	$Compiler
#	{
#		$ForceIncludes				" "
#	}
#
#	$Compiler [$PS3 && !$CERT]
#	{
#		$AdditionalIncludeDirectories	"$BASE;&quot;$(SN_PS3_PATH)/ppu/include&quot;"
#	}
#
#	$Linker [$WIN32]
#	{
#		$EnableLargeAddresses		"Support Addresses Larger Than 2 Gigabytes (/LARGEADDRESSAWARE)"
#		$FixedBaseAddress			"Generate a relocation section (/FIXED:NO)"
#	}
#	
#	$SNCLinker [$PS3]
#	{
#		// General
#		$AdditionalDependencies		"$BASE  libsysutil_game_stub.a libsysutil_stub.a"
#
#		// Command Line
#		$AdditionalOptions			"$BASE $PS3MEMOVERRIDE"
#	}
#
#	$Compiler [$PS3]
#	{
#		$PreprocessorDefinitions		"$BASE;PS3MEMOVERRIDEWRAP;PS3MAINELF"
#		$AdditionalIncludeDirectories	"$BASE;$SRCDIR\common;$SRCDIR\public"
#	}
#
#	$Xbox360ImageConversion	[$X360]
#	{
#		// General
#		$ProjectDefaults		"$SRCDIR\common\xlast_$VPCGAME$DEMOSUFFIX\$VPCGAME.xml"
#	}
#
#	$ConsoleDeployment [$X360]
#	{
#		$DeploymentRoot			"xe:\$VPCGAME$DEMOSUFFIX"
#	}
#
#	$PreBuildEvent [$WINDOWS]
#	{
#		$CommandLine		"if EXIST $OUTBINDIR\hl2.exe for /f $QUOTEdelims=$QUOTE %%A in ('attrib $QUOTE$OUTBINDIR\hl2.exe$QUOTE') do set valveTmpIsReadOnly=$QUOTE%%A$QUOTE" "\n" \
#							"set valveTmpIsReadOnlyLetter=%valveTmpIsReadOnly:~6,1%" "\n" \
#							"if $QUOTE%valveTmpIsReadOnlyLetter%$QUOTE==$QUOTER$QUOTE del /q $QUOTE$(TargetDir)$QUOTE$(TargetFileName)" "\n" \
#							"$CRCCHECK"
#	}
#
#	$PostBuildEvent	[$X360]
#	{
#		// inherit and add
#		$CommandLine				"$BASE" \
#									"call $SRCDIR\vpc_scripts\valve_xbcp_wrapper.cmd $(TargetDir)$(TargetName).xex xE:\$VPCGAME$DEMOSUFFIX\default.xex" "\n"
#	}
#
#	$PostBuildEvent	[$WIN32]
#	{
#		// override with specific behavior
#		$CommandLine				"copy $(TargetPath) $OUTBINDIR\$OUTBINNAME.exe" "\n"					\
#									"if ERRORLEVEL 1 goto BuildEventFailed" "\n" \
#									"if exist $(TargetDir)$(TargetName).map copy $(TargetDir)$(TargetName).map $OUTBINDIR\$OUTBINNAME.map" "\n" \
#									"goto BuildEventOK" "\n" \
#									":BuildEventFailed" "\n" \
#									"echo *** ERROR! PostBuildStep FAILED for $(ProjectName)! EXE or DLL is probably running. ***" "\n" \
#									"del /q $(TargetPath)" "\n" \
#									"exit 1" "\n" \
#									":BuildEventOK" "\n"
#		$Description		"Publishing to $OUTBINDIR"
#		$ExcludedFromBuild	"No"
#	}
#
#	$Linker [$PS3]
#	{
#		$AdditionalDependencies			"$BASE &quot;$(SN_PS3_PATH)/ppu/lib/sn/libsn.a&quot; &quot;$(SN_PS3_PATH)/ppu/lib/sn/libsntuner.a&quot;"
#	}
#}
