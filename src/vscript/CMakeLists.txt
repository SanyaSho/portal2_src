#-----------------------------------------------------------------------------
#	vscript
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( VSCRIPT_ENABLE_GM 0 )
set( VSCRIPT_ENABLE_LUA 1 )
set( VSCRIPT_ENABLE_SQUIRREL 1 )

if( ${IS_X360} OR ${IS_PS3} )
set( VSCRIPT_ENABLE_LUA 0 )
endif()

if( ${VSCRIPT_ENABLE_GM} )
set( VSCRIPT_GM_SOURCE_FILES )
BEGIN_SRC( VSCRIPT_GM_SOURCE_FILES "GameMonkey" )
	SRC_GRP(
		SUBGROUP "gm//Source Files"
		SOURCES
		#{
			"languages/gm/src/gm/gmArraySimple.cpp"
			"languages/gm/src/gm/gmByteCode.cpp"
			"languages/gm/src/gm/gmByteCodeGen.cpp"
			"languages/gm/src/gm/gmCodeGen.cpp"
			"languages/gm/src/gm/gmCodeGenHooks.cpp"
			"languages/gm/src/gm/gmCodeTree.cpp"
			"languages/gm/src/gm/gmCrc.cpp"
			"languages/gm/src/gm/gmDebug.cpp"
			"languages/gm/src/gm/gmFunctionObject.cpp"
			"languages/gm/src/gm/gmHash.cpp"
			"languages/gm/src/gm/gmIncGC.cpp"
			"languages/gm/src/gm/gmLibHooks.cpp"
			"languages/gm/src/gm/gmListDouble.cpp"
			"languages/gm/src/gm/gmLog.cpp"
			"languages/gm/src/gm/gmMachine.cpp"
			"languages/gm/src/gm/gmMachineLib.cpp"
			"languages/gm/src/gm/gmMem.cpp"
			"languages/gm/src/gm/gmMemChain.cpp"
			"languages/gm/src/gm/gmMemFixed.cpp"
			"languages/gm/src/gm/gmMemFixedSet.cpp"
			"languages/gm/src/gm/gmOperators.cpp"
			"languages/gm/src/gm/gmParser.cpp"
			"languages/gm/src/gm/gmScanner.cpp"
			"languages/gm/src/gm/gmStream.cpp"
			"languages/gm/src/gm/gmStreamBuffer.cpp"
			"languages/gm/src/gm/gmStringObject.cpp"
			"languages/gm/src/gm/gmTableObject.cpp"
			"languages/gm/src/gm/gmThread.cpp"
			"languages/gm/src/gm/gmUserObject.cpp"
			"languages/gm/src/gm/gmUtil.cpp"
			"languages/gm/src/gm/gmVariable.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "gm//Header Files"
		SOURCES
		#{
			"languages/gm/src/platform/win32msvc/gmConfig_p.h"
			"languages/gm/src/gm/gmArraySimple.h"
			"languages/gm/src/gm/gmByteCode.h"
			"languages/gm/src/gm/gmByteCodeGen.h"
			"languages/gm/src/gm/gmCodeGen.h"
			"languages/gm/src/gm/gmCodeGenHooks.h"
			"languages/gm/src/gm/gmCodeTree.h"
			"languages/gm/src/gm/gmConfig.h"
			"languages/gm/src/gm/gmCrc.h"
			"languages/gm/src/gm/gmDebug.h"
			"languages/gm/src/gm/gmFunctionObject.h"
			"languages/gm/src/gm/gmHash.h"
			"languages/gm/src/gm/gmIncGC.h"
			"languages/gm/src/gm/gmIterator.h"
			"languages/gm/src/gm/gmLibHooks.h"
			"languages/gm/src/gm/gmListDouble.h"
			"languages/gm/src/gm/gmLog.h"
			"languages/gm/src/gm/gmMachine.h"
			"languages/gm/src/gm/gmMachineLib.h"
			"languages/gm/src/gm/gmMem.h"
			"languages/gm/src/gm/gmMemChain.h"
			"languages/gm/src/gm/gmMemFixed.h"
			"languages/gm/src/gm/gmMemFixedSet.h"
			"languages/gm/src/gm/gmOperators.h"
			"languages/gm/src/gm/gmParser.cpp.h"
			"languages/gm/src/gm/gmScanner.h"
			"languages/gm/src/gm/gmStream.h"
			"languages/gm/src/gm/gmStreamBuffer.h"
			"languages/gm/src/gm/gmStringObject.h"
			"languages/gm/src/gm/gmTableObject.h"
			"languages/gm/src/gm/gmThread.h"
			"languages/gm/src/gm/gmUserObject.h"
			"languages/gm/src/gm/gmUtil.h"
			"languages/gm/src/gm/gmVariable.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "binds//Source Files"
		SOURCES
		#{
			"languages/gm/src/binds/gmArrayLib.cpp"
			"languages/gm/src/binds/gmCall.cpp"
			"languages/gm/src/binds/gmGCRoot.cpp"
			"languages/gm/src/binds/gmGCRootUtil.cpp"
			"languages/gm/src/binds/gmHelpers.cpp"
			"languages/gm/src/binds/gmMathLib.cpp"
			"languages/gm/src/binds/gmStringLib.cpp"
			"languages/gm/src/binds/gmSystemLib.cpp"
			"languages/gm/src/binds/gmVector3Lib.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "binds//Header Files"
		SOURCES
		#{
			"languages/gm/src/binds/gmArrayLib.h"
			"languages/gm/src/binds/gmCall.h"
			"languages/gm/src/binds/gmGCRoot.h"
			"languages/gm/src/binds/gmGCRootUtil.h"
			"languages/gm/src/binds/gmHelpers.h"
			"languages/gm/src/binds/gmMathLib.h"
			"languages/gm/src/binds/gmStringLib.h"
			"languages/gm/src/binds/gmSystemLib.h"
			"languages/gm/src/binds/gmVector3Lib.h"
		#}
	)
END_SRC( VSCRIPT_GM_SOURCE_FILES "GameMonkey" )

add_library( vscript_gm OBJECT "languages/gm/vgm/vgm.cpp" ${VSCRIPT_GM_SOURCE_FILES} )
if( NOT ${IS_LINUX} AND NOT ${IS_OSX} )
	set_target_properties( vscript_gm PROPERTIES FOLDER "Shared Libs" )
endif()
target_include_directories( vscript_gm PRIVATE "languages/gm/src/gm" "languages/gm/src/binds" "languages/gm/src/platform/win32msvc" )
target_compile_definitions( vscript_gm PRIVATE PROTECTED_THINGS_DISABLE VSCRIPT_DLL_EXPORT )
endif()


if( ${VSCRIPT_ENABLE_LUA} )
set( VSCRIPT_LUA_SOURCE_FILES )
BEGIN_SRC( VSCRIPT_LUA_SOURCE_FILES "Lua" )
	SRC_GRP(
		SUBGROUP "lua-5.1.4//Source Files"
		SOURCES
		#{
			"languages/lua/lua-5.1.4/src/lapi.c"
			"languages/lua/lua-5.1.4/src/lauxlib.c"
			"languages/lua/lua-5.1.4/src/lbaselib.c"
			"languages/lua/lua-5.1.4/src/lcode.c"
			"languages/lua/lua-5.1.4/src/ldblib.c"
			"languages/lua/lua-5.1.4/src/ldebug.c"
			"languages/lua/lua-5.1.4/src/ldo.c"
			"languages/lua/lua-5.1.4/src/ldump.c"
			"languages/lua/lua-5.1.4/src/lfunc.c"
			"languages/lua/lua-5.1.4/src/lgc.c"
			"languages/lua/lua-5.1.4/src/linit.c"
			"languages/lua/lua-5.1.4/src/liolib.c"
			"languages/lua/lua-5.1.4/src/llex.c"
			"languages/lua/lua-5.1.4/src/lmathlib.c"
			"languages/lua/lua-5.1.4/src/lmem.c"
			"languages/lua/lua-5.1.4/src/loadlib.c"
			"languages/lua/lua-5.1.4/src/lobject.c"
			"languages/lua/lua-5.1.4/src/lopcodes.c"
			"languages/lua/lua-5.1.4/src/loslib.c"
			"languages/lua/lua-5.1.4/src/lparser.c"
			"languages/lua/lua-5.1.4/src/lstate.c"
			"languages/lua/lua-5.1.4/src/lstring.c"
			"languages/lua/lua-5.1.4/src/lstrlib.c"
			"languages/lua/lua-5.1.4/src/ltable.c"
			"languages/lua/lua-5.1.4/src/ltablib.c"
			"languages/lua/lua-5.1.4/src/ltm.c"
			"languages/lua/lua-5.1.4/src/lundump.c"
			"languages/lua/lua-5.1.4/src/lvm.c"
			"languages/lua/lua-5.1.4/src/lzio.c"
			"languages/lua/lua-5.1.4/src/print.c"
			#{
			#	$Configuration
			#	{
			#		$Compiler [!$PS3]
			#		{
			#			$WarningLevel						"Level 3 (/W3)"
			#			$Detect64bitPortabilityIssues		"No"
			#			$CompileAs 							"Default"
			#		}
			#	}
			#}
		#}
	)
	SRC_GRP(
		SUBGROUP "lua-5.1.4//Header Files"
		SOURCES
		#{
			"languages/lua/lua-5.1.4/src/lapi.h"
			"languages/lua/lua-5.1.4/src/lauxlib.h"
			"languages/lua/lua-5.1.4/src/lcode.h"
			"languages/lua/lua-5.1.4/src/ldebug.h"
			"languages/lua/lua-5.1.4/src/ldo.h"
			"languages/lua/lua-5.1.4/src/lfunc.h"
			"languages/lua/lua-5.1.4/src/lgc.h"
			"languages/lua/lua-5.1.4/src/llex.h"
			"languages/lua/lua-5.1.4/src/llimits.h"
			"languages/lua/lua-5.1.4/src/lmem.h"
			"languages/lua/lua-5.1.4/src/lobject.h"
			"languages/lua/lua-5.1.4/src/lopcodes.h"
			"languages/lua/lua-5.1.4/src/lparser.h"
			"languages/lua/lua-5.1.4/src/lstate.h"
			"languages/lua/lua-5.1.4/src/lstring.h"
			"languages/lua/lua-5.1.4/src/ltable.h"
			"languages/lua/lua-5.1.4/src/ltm.h"
			"languages/lua/lua-5.1.4/src/lua.h"
			"languages/lua/lua-5.1.4/src/luaconf.h"
			"languages/lua/lua-5.1.4/src/lualib.h"
			"languages/lua/lua-5.1.4/src/lundump.h"
			"languages/lua/lua-5.1.4/src/lvm.h"
			"languages/lua/lua-5.1.4/src/lzio.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Support"
		SOURCES
		#{
			"languages/lua/vlua/vec3.cpp"
			"languages/lua/vlua/vec3.h"
		#}
	)
END_SRC( VSCRIPT_LUA_SOURCE_FILES "Lua" )

add_library( vscript_lua OBJECT "languages/lua/vlua/vlua.cpp" ${VSCRIPT_LUA_SOURCE_FILES} )
if( NOT ${IS_LINUX} AND NOT ${IS_OSX} )
	set_target_properties( vscript_lua PROPERTIES FOLDER "Shared Libs" )
endif()
target_include_directories( vscript_lua PRIVATE "languages/lua/lua-5.1.4/src" )
target_compile_definitions( vscript_lua PRIVATE PROTECTED_THINGS_DISABLE VSCRIPT_DLL_EXPORT )
endif()


if( ${VSCRIPT_ENABLE_SQUIRREL} )
set( VSCRIPT_SQUIRREL_SOURCE_FILES )
BEGIN_SRC( VSCRIPT_SQUIRREL_SOURCE_FILES "Squirrel" )
	SRC_GRP(
		SUBGROUP "Header Files"
		SOURCES
		#{
			"languages/squirrel/include/sqdbgserver.h"
			"languages/squirrel/include/sqrdbg.h"
			"languages/squirrel/include/sqstdaux.h"
			"languages/squirrel/include/sqstdblob.h"
			"languages/squirrel/include/sqstdio.h"
			"languages/squirrel/include/sqstdmath.h"
			"languages/squirrel/include/sqstdstring.h"
			"languages/squirrel/include/sqstdsystem.h"
			"languages/squirrel/include/squirrel.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "squirrel//Source Files"
		SOURCES
		#{
			"languages/squirrel/squirrel/sqapi.cpp"
			"languages/squirrel/squirrel/sqbaselib.cpp"
			"languages/squirrel/squirrel/sqclass.cpp"
			"languages/squirrel/squirrel/sqcompiler.cpp"
			"languages/squirrel/squirrel/sqdebug.cpp"
			"languages/squirrel/squirrel/sqfuncstate.cpp"
			"languages/squirrel/squirrel/sqlexer.cpp"
			"languages/squirrel/squirrel/sqmem.cpp"
			"languages/squirrel/squirrel/sqobject.cpp"
			"languages/squirrel/squirrel/sqstate.cpp"
			"languages/squirrel/squirrel/sqtable.cpp"
			"languages/squirrel/squirrel/sqvm.cpp"
			"languages/squirrel/sqdbg/sqrdbg.cpp"
			"languages/squirrel/sqdbg/sqdbgserver.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "squirrel//Header Files"
		SOURCES
		#{
			"languages/squirrel/squirrel/sqarray.h"
			"languages/squirrel/squirrel/sqclass.h"
			"languages/squirrel/squirrel/sqclosure.h"
			"languages/squirrel/squirrel/sqcompiler.h"
			"languages/squirrel/squirrel/sqfuncproto.h"
			"languages/squirrel/squirrel/sqfuncstate.h"
			"languages/squirrel/squirrel/sqlexer.h"
			"languages/squirrel/squirrel/sqobject.h"
			"languages/squirrel/squirrel/sqopcodes.h"
			"languages/squirrel/squirrel/sqpcheader.h"
			"languages/squirrel/squirrel/sqstate.h"
			"languages/squirrel/squirrel/sqstring.h"
			"languages/squirrel/squirrel/sqtable.h"
			"languages/squirrel/squirrel/squserdata.h"
			"languages/squirrel/squirrel/squtils.h"
			"languages/squirrel/squirrel/sqvm.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "sqstdlib//Source Files"
		SOURCES
		#{
			"languages/squirrel/sqstdlib/sqstdaux.cpp"
			"languages/squirrel/sqstdlib/sqstdblob.cpp"
			"languages/squirrel/sqstdlib/sqstdmath.cpp"
			"languages/squirrel/sqstdlib/sqstdrex.cpp"
			"languages/squirrel/sqstdlib/sqstdstream.cpp"
			"languages/squirrel/sqstdlib/sqstdstring.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "sqplus//Source Files"
		SOURCES
		#{
			"$<$<NOT:$<OR:${IS_PS3},${IS_POSIX}>>:languages/squirrel/sqplus/SquirrelBindingsUtilsWin32.cpp>" #[!$PS3&&!$POSIX]

			"languages/squirrel/sqplus/SqPlus.cpp"
			"languages/squirrel/sqplus/SquirrelBindingsUtils.cpp"
			"languages/squirrel/sqplus/SquirrelObject.cpp"
			"languages/squirrel/sqplus/SquirrelVM.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "sqplus//Header Files"
		SOURCES
		#{
			"languages/squirrel/sqplus/sqplus.h"
			"languages/squirrel/sqplus/SqPlusConst.h"
			"languages/squirrel/sqplus/sqplusWin32.h"
			"languages/squirrel/sqplus/SquirrelBindingsUtils.h"
			"languages/squirrel/sqplus/SquirrelBindingsUtilsWin32.h"
			"languages/squirrel/sqplus/SquirrelObject.h"
			"languages/squirrel/sqplus/SquirrelVM.h"
		#}
	)
END_SRC( VSCRIPT_SQUIRREL_SOURCE_FILES "Squirrel" )

add_library( vscript_squirrel OBJECT "languages/squirrel/vsquirrel/vsquirrel.cpp" ${VSCRIPT_SQUIRREL_SOURCE_FILES} )
if( NOT ${IS_LINUX} AND NOT ${IS_OSX} )
	set_target_properties( vscript_squirrel PROPERTIES FOLDER "Shared Libs" )
endif()
add_nut_files(
	TARGET vscript_squirrel
	OUT_DIR "${CMAKE_CURRENT_LIST_DIR}/languages/squirrel/vsquirrel"
	NUTS "${CMAKE_CURRENT_LIST_DIR}/languages/squirrel/vsquirrel/init.nut"
)
target_include_directories( vscript_squirrel PRIVATE "languages/squirrel/include" "languages/squirrel/sqplus" "languages/squirrel3/include" )
target_compile_definitions( vscript_squirrel PRIVATE PROTECTED_THINGS_DISABLE VSCRIPT_DLL_EXPORT )
if( NOT ${IS_PS3} )
target_compile_options( vscript_squirrel PRIVATE $<${IS_WINDOWS}:/W3> $<${IS_POSIX}:-Wall> )
# "SQPlus" need exceptions. If commit to squirrel, look into removing that
target_use_exceptions( vscript_squirrel )
endif()
endif()


set( VSCRIPT_SOURCE_FILES )
BEGIN_SRC( VSCRIPT_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"vscript.cpp"
			# vscript_gm
			# vscript_lua
			# vscript_squirrel
		#}
	)

	SRC_GRP(
		SUBGROUP "Script Files"
		SOURCES
		#{
			"languages/squirrel/vsquirrel/init.nut"
		#}
	)
END_SRC( VSCRIPT_SOURCE_FILES "Source Files" )

set( VSCRIPT_HEADER_FILES )
BEGIN_SRC( VSCRIPT_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"languages/gm/vgm/vgm.h"
			"languages/squirrel/vsquirrel/vsquirrel.h"
			"languages/lua/vlua/vlua.h"
		#}
	)
END_SRC( VSCRIPT_HEADER_FILES "Header Files" )

BEGIN_SRC( VSCRIPT_HEADER_FILES "Interface" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/vscript/ivscript.h"
			"${SRCDIR}/public/vscript/vscript_templates.h"
		#}
	)
END_SRC( VSCRIPT_HEADER_FILES "Interface" )

add_object(
	TARGET vscript
	MODULE
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${VSCRIPT_SOURCE_FILES} ${VSCRIPT_HEADER_FILES}
)

target_sources( vscript PRIVATE $<${VSCRIPT_ENABLE_GM}:$<TARGET_OBJECTS:vscript_gm>> $<${VSCRIPT_ENABLE_LUA}:$<TARGET_OBJECTS:vscript_lua>> $<${VSCRIPT_ENABLE_SQUIRREL}:$<TARGET_OBJECTS:vscript_squirrel>> )

target_include_directories(
	vscript PRIVATE

	"${SRCDIR}/game/shared"
)

target_compile_definitions(
	vscript PRIVATE

	VSCRIPT_DLL_EXPORT
	LUA_MOD_CASE_INSENSITIVE
	$<$<OR:${IS_WINDOWS},${IS_X360}>:MSVC>
)

if( $<CONFIG:Release> AND NOT ${IS_PS3} AND NOT ${PROFILE} )
set_property( TARGET vscript PROPERTY INTERPROCEDURAL_OPTIMIZATION TRUE )
endif()

if( ${IS_OSX} OR ${IS_POSIX} )
target_include_directories(
	vscript PRIVATE

	"languages/squirrel/include"
	"languages/squirrel/sqplus"
	"languages/lua/lua-5.1.4/src"
)
endif()

target_link_libraries(
	vscript PRIVATE

	$<${IS_OSX}:iconv>

	mathlib
)

##
## TODO - vscript.vpc
##

#	$Compiler [$PS3]
#	{
#		$PreprocessorDefinitions		"$BASE;VSCRIPT_DLL_EXPORT;LUA_MOD_CASE_INSENSITIVE" 
#		$C++ExceptionsandRTTIUsage		"Using Exceptions and RTTI"
#	}
