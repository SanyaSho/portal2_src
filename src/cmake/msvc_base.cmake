#=============================================================================
#	msvc_base.cmake
#=============================================================================

# If using CMake, we'll require 2015 toolset or greater
if( MSVC_TOOLSET_VERSION LESS 140 )
	message( FATAL_ERROR "MSVC must use toolset 140 (2015) or greater" )
endif()

set( MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_DEBUG
	/NODEFAULTLIB:libc
	/NODEFAULTLIB:libcp
	/NODEFAULTLIB:libcd
	/NODEFAULTLIB:libcmt
	/NODEFAULTLIB:libcpmt
	/NODEFAULTLIB:libcpmt1
)

set( MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_RELEASE
	/NODEFAULTLIB:libc
	/NODEFAULTLIB:libcp
	/NODEFAULTLIB:libcd
	/NODEFAULTLIB:libcmtd
	/NODEFAULTLIB:libcpmtd
	/NODEFAULTLIB:libcpmtd0
	/NODEFAULTLIB:libcpmtd1
)

set( CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>" )

add_compile_definitions(
	COMPILER_MSVC

	_HAS_ITERATOR_DEBUGGING=0
	_CRT_SECURE_NO_DEPRECATE
	_CRT_NONSTDC_NO_DEPRECATE
	_ALLOW_RUNTIME_LIBRARY_MISMATCH
	_ALLOW_ITERATOR_DEBUG_LEVEL_MISMATCH
	_ALLOW_MSC_VER_MISMATCH
	_SILENCE_CXX17_ITERATOR_BASE_CLASS_DEPRECATION_WARNING
)

# Remove default warning level from CMAKE_CXX_FLAGS (This is stupid I know)
string( REGEX REPLACE "/W[0-4]" "" CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}" )

# Disable C++ exceptions by default
string( REPLACE "/EHsc" "" CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}" )

string( REPLACE "/Zi" "" CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG}" )
string( REPLACE "/Zi" "" CMAKE_C_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG}" )

string( REPLACE "/Ob0" "" CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG}" )
string( REPLACE "/Ob0" "" CMAKE_C_FLAGS_DEBUG "${CMAKE_C_FLAGS_DEBUG}" )

string( REPLACE "/Ob2" "" CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE}" )
string( REPLACE "/Ob2" "" CMAKE_C_FLAGS_RELEASE "${CMAKE_C_FLAGS_RELEASE}" )

# See http://randomascii.wordpress.com/2011/10/04/analyzecommand-line-options/ for details on these options.
# /analyze:only may result in fewer warnings being reported, but the warnings it misses should show up in the regular build.
if( ${ANALYZE} )
add_compile_options(
	/analyze
	/analyze:stacksize100000
)

# Force _PREFAST_ to be defined so dbg.h can use __analysis_assume macro
add_compile_definitions( _PREFAST_ )

if( ${ANALYZE_MACHINE} )
add_compile_options(
	/analyze:only # /analyze:only makes builds faster on buildbot but is terrible for incremental /analyze on developer machines
)
endif()
endif()

# warning C4316: object allocated on the heap may not be aligned 16
add_definitions( "/wd4316" ) #[$AT_LEAST_VS2013]

if( ${ANALYZE} )
# When using /analyze (triggered with -DANALYZE=ON on the cmake command line) we want to forcibly disable lots
# of warnings (also disabled in platform.h but not everybody includes that).
# See platform.h for the list of warnings with explanations.
# Note that /analyze for VS 2010 only works with the 32-bit compiler, but for VS 2012 it works on 64-bit
# as well.
# warning C6296: Ill-defined for-loop.  Loop body only executed once.
add_definitions( "/wd6308 /wd6255 /wd6387 /wd6309 /wd6011 /wd6211 /wd6031 /wd6326 /wd6239 /wd6285 /wd6237 /wd6235 /wd6240 /wd6323 /wd6335 /wd6320 /wd6250 /wd6384 /wd6318 /wd6322 /wd6296" ) #[$ANALYZE]

# Specify -DALLOWSHADOWING=ON to suppress variable shadowing warnings
if( ${ALLOWSHADOWING} )
add_definitions( "/wd6244 /wd6246" ) #[$ANALYZE && $ALLOWSHADOWING]
endif()

add_definitions( "/wd28252 /wd28253" ) #[$ANALYZE]

# warning C28125: The function 'InitializeCriticalSection' must be called from within a try\except block
# warning C28160: Error annotation: Calling VirtualFreeEx without the MEM_RELEASE flag frees memory but not address descriptors (VADs); results in address space leaks.
# warning C6248: Setting a SECURITY_DESCRIPTOR's DACL to NULL will result in an unprotected object.
# warning C6102: Using value from failed function call
add_definitions( "/wd28125 /wd28160 /wd6248 /wd6102" ) #[$ANALYZE && ($VS2012 || $VS2013 || $VS2015)]
endif()

# Disable specific warnings.
# Note parentheses warning level and possibly an 'X' to denote that it's disabled by default (overridden with "/Wall")
# Warning Levels:
#  1 - Severe
#  2 - Significant
#  3 - Production Quality
#  4 - Informational
#	? - No level found. Generally these are "/Wall" and probably level 4 in severity
#  A - /analyze only
add_definitions( "/wd4061" ) #(4X) enumerator 'identifier' in switch of enum 'enumeration' is not explicitly handled by a case label
add_definitions( "/wd4062" ) #(4X) enumerator 'identifier' in switch of enum 'enumeration' is not handled
add_definitions( "/wd4091" ) #(1) keyword': ignored on left of 'type' when no variable is declared
add_definitions( "/wd4097" ) #(1) expected pragma parameter to be 'restore' or 'off'
add_definitions( "/wd4100" ) #(4) 'identifier': unreferenced formal parameter
add_definitions( "/wd4121" ) #(4) 'symbol': alignment of a member was sensitive to packing
add_definitions( "/wd4127" ) #(4) conditional expression is constant
add_definitions( "/wd4189" ) #[$PROFILE || $RETAIL] #(4) 'identifier': local variable is initialized but not referenced. Ignored when there's a high probability of variables only being used by assertions that are disabled
add_definitions( "/wd4191" ) #(3X) 'operator/operation': unsafe conversion from 'type_of_expression' to 'type_required'. Calling this function through the result pointer may cause your program to fail
add_definitions( "/wd4201" ) #(4) nonstandard extension used: nameless struct/union
add_definitions( "/wd4239" ) #(4) nonstandard extension used: 'token': conversion from 'type1' to 'type2'
add_definitions( "/wd4242" ) #(4X) 'identfier': conversion from 'type1' to 'type1', possible loss of data
add_definitions( "/wd4244" ) #[!$STRICT_TYPE_CONVERSION_WARNINGS_ACTIVE] #(2) 'conversion_type': conversion from 'type1' to 'type2', possible loss of data
add_definitions( "/wd4250" ) #(2) 'classname': inherits 'base_classname::member' via dominance
add_definitions( "/wd4254" ) #(4X) 'operator': conversion from 'type1:field_bits' to 'type2:field_bits', possible loss of data
add_definitions( "/wd4255" ) #(4X) 'function': no function prototype given: converting '()' to '(void)'
add_definitions( "/wd4263" ) #(4X) 'function': member function does not override any base class virtual member function
add_definitions( "/wd4264" ) #(1X) 'virtual_function': no override available for virtual member function from base 'classname'; function is hidden
add_definitions( "/wd4265" ) #(3X) 'classname': class has virtual functions, but destructor is not virtual. instances of this class may not be destructed correctly
add_definitions( "/wd4266" ) #(4X) 'virtual_function': no override available for virtual member function from base 'classname'; function is hidden
add_definitions( "/wd4296" ) #(4X) 'operator': expression is always 'boolean_value'
add_definitions( "/wd4302" ) #(2X) 'conversion': truncation from 'type1' to 'type2'
add_definitions( "/wd4311" ) #(1X) 'variable': pointer truncation from 'type1' to 'type2'
add_definitions( "/wd4316" ) #(3) 'identifier': object allocated on the heap may not be aligned 'alignment'
add_definitions( "/wd4324" ) #(4) 'structname': structure was padded due to __declspec(align())
add_definitions( "/wd4350" ) #(1X) behavior change: 'member1' called instead of 'member2'
add_definitions( "/wd4351" ) #(1) new behavior: elements of array 'array' will be default initialized
add_definitions( "/wd4355" ) #(1X) 'this': used in base member initializer list		
add_definitions( "/wd4365" ) #(4X) 'expression': conversion from 'type1' to 'type2', signed/unsigned mismatch
add_definitions( "/wd4371" ) #(3X) 'classname': layout of class may have changed from a previous version of the compiler due to better packing of member 'member'
add_definitions( "/wd4388" ) #(4X) 'comparison': signed/unsigned mismatch
add_definitions( "/wd4435" ) #(4X) 'derived_class': Object layout under /vd2 will change due to virtual base 'base_class'
if( ${ALLOWSHADOWING} )
add_definitions( "/wd4456" ) #[$ALLOWSHADOWING] #(3) declaration of 'identifier' hides previous local declaration
add_definitions( "/wd4457" ) #[$ALLOWSHADOWING] #(3) declaration of 'identifier' hides function parameter
add_definitions( "/wd4458" ) #[$ALLOWSHADOWING] #(3) declaration of 'identifier' hides class member
add_definitions( "/wd4459" ) #[$ALLOWSHADOWING] #(3) declaration of 'identifier' hides global declaration
endif()
add_definitions( "/wd4464" ) #(?X) relative include path contains '..'
add_definitions( "/wd4471" ) #(4X) 'enumeration': a forward declaration of an unscoped enumeration must have an underlying type (int assumed)
add_definitions( "/wd4481" ) #(4) nonstandard extension used: override specifier 'keyword'
add_definitions( "/wd4505" ) #(4) 'function': unreferenced local function has been removed
add_definitions( "/wd4511" ) #(3) 'class': copy constructor was implicitly defined as deleted
add_definitions( "/wd4512" ) #(4) 'class': assignment operator was implicitly defined as deleted
add_definitions( "/wd4514" ) #(4X) 'function': unreferenced inline function has been removed
add_definitions( "/wd4530" ) #(1) C++ exception handler used, but unwind semantics are not enabled. Specify /EHsc
add_definitions( "/wd4544" ) #(1) 'declaration': default template argument ignored on this template declaration
add_definitions( "/wd4547" ) #(1X) 'operator': operator before comma has no effect; expected operator with side-effect
add_definitions( "/wd4548" ) #(1X) expression before comma has no effect; expected expression with side-effect
#add_definitions( "/wd4555" ) #(1X) expression has no effect; expected expression with side-effect
add_definitions( "/wd4571" ) #(4X) Informational: catch(...) semantics changed since Visual C++ 7.1; structured exceptions (SEH) are no longer caught
add_definitions( "/wd4574" ) #(4X) 'Identifier' is defined to be '0': did you mean to use '#if identifier'?
add_definitions( "/wd4577" ) #(?X) 'noexcept' used with no exception handling mode specified; termination on exception is not guaranteed. Specify /EHsc
add_definitions( "/wd4587" ) #(1) 'anonymous_structure': behavior change: constructor is no longer implicitly called
add_definitions( "/wd4611" ) #(4) interaction between 'function' and C++ object destruction is non-portable
add_definitions( "/wd4619" ) #(3X) #pragma warning: there is no warning number 'number'
add_definitions( "/wd4623" ) #(4X) 'derived class': default constructor was implicitly defined as deleted because a base class default constructor is inaccessible or deleted
add_definitions( "/wd4625" ) #(4X) 'derived class': copy constructor was implicitly defined as deleted because a base class copy constructor is inaccessible or deleted
add_definitions( "/wd4626" ) #(4X) 'derived class': assignment operator was implicitly defined as deleted because a base class assignment operator is inaccessible or deleted
add_definitions( "/wd4628" ) #(1X) digraphs not supported with -Ze. Character sequence 'digraph' not interpreted as alternate token for '%s'
add_definitions( "/wd4640" ) #(3X) 'instance': construction of local static object is not thread-safe
add_definitions( "/wd4647" ) #(?X) call to undefined 'constexpr' function results in a non-constant expression
add_definitions( "/wd4668" ) #(4X) 'symbol' is not defined as a preprocessor macro, replacing with '0' for 'directive'
add_definitions( "/wd4702" ) #(4) unreachable code
add_definitions( "/wd4710" ) #(4X) 'function': function not inlined
add_definitions( "/wd4711" ) #(1) function 'function' selected for automatic inline expansion
add_definitions( "/wd4738" ) #(3X) storing 32-bit float result in memory, possible loss of performance
add_definitions( "/wd4748" ) #(?) /GS can not protect parameters and local variables from local buffer overrun because optimizations are disabled in function
add_definitions( "/wd4774" ) #(4X) ‘<function>’ : format string expected in argument <position> is not a string literal
add_definitions( "/wd4777" ) #(4X) ‘<function>’ : format string ‘<format-string>’ requires an argument of type ‘<type>’, but variadic argument <position> has type ‘<type>’
add_definitions( "/wd4786" ) #(?X) long symbol name
add_definitions( "/wd4820" ) #(4X) 'bytes' bytes padding added after construct 'member_name'
add_definitions( "/wd4826" ) #(2X) Conversion from 'type1 ' to 'type_2' is sign-extended. This may cause unexpected runtime behavior.
add_definitions( "/wd4868" ) #(?X) 'file(line_number)' compiler may not enforce left-to-right evaluation order in braced initialization list
add_definitions( "/wd4883" ) #(?X) function size suppresses optimizations
add_definitions( "/wd4917" ) #(1X) 'declarator': a GUID can only be associated with a class, interface or namespace
add_definitions( "/wd4928" ) #(1X) illegal copy-initialization; more than one user-defined conversion has been implicitly applied
add_definitions( "/wd4946" ) #(1X) reinterpret_cast used between related classes: 'class1' and 'class2'
add_definitions( "/wd4986" ) #(?X) 'function': exception specification does not match previous declaration
add_definitions( "/wd4987" ) #(4X) nonstandard extension used: 'throw (...)'
add_definitions( "/wd4996" ) #(3) functions declared deprecated
add_definitions( "/wd5026" ) #[$AT_LEAST_VS2015] #(?X) 'derived class' : move constructor was implicitly defined as deleted because a base class move constructor is inaccessible or deleted
add_definitions( "/wd5027" ) #[$AT_LEAST_VS2015] #(?X) 'derived class' : move assignment operator was implicitly defined as deleted because a base class move constructor is inaccessible or deleted
add_definitions( "/wd5029" ) #[$AT_LEAST_VS2015] #(?X) nonstandard extension used: alignment attributes in C++ apply to variables, data members and tag types only
add_definitions( "/wd5031" ) #[$AT_LEAST_VS2015] #(?X) #pragma warning(pop): likely mismatch, popping warning state pushed in different file
add_definitions( "/wd5032" ) #[$AT_LEAST_VS2015] #(?X) detected #pragma warning(push) with no corresponding #pragma warning(pop)
if( ${ANALYZE} )
add_definitions( "/wd6011" ) #[$ANALYZE] #(A) dereferencing NULL pointer <name>
add_definitions( "/wd6014" ) #[$ANALYZE] #(A) Leaking memory.
add_definitions( "/wd6031" ) #[$ANALYZE] #(A) return value ignored: <function> could return unexpected value
add_definitions( "/wd6211" ) #[$ANALYZE] #(A) Leaking memory <pointer> due to an exception. Consider using a local catch block to clean up memory
add_definitions( "/wd6235" ) #[$ANALYZE] #(A) (<non-zero constant> || <expression>) is always a non-zero constant
add_definitions( "/wd6237" ) #[$ANALYZE] #(A) (<zero> && <expression>) is always zero. <expression> is never evaluated and may have side effects
add_definitions( "/wd6239" ) #[$ANALYZE] #(A) (<non-zero constant> && <expression>) always evaluates to the result of <expression>. Did you intend to use the bitwise-and operator?
add_definitions( "/wd6240" ) #[$ANALYZE] #(A) (<expression> && <non-zero constant>) always evaluates to the result of <expression>. Did you intend to use the bitwise-and operator?
if( ${ALLOWSHADOWING} )
add_definitions( "/wd6244" ) #[$ALLOWSHADOWING && $ANALYZE] #(A) local declaration of <variable> hides previous declaration at <line> of <file>
add_definitions( "/wd6246" ) #[$ALLOWSHADOWING && $ANALYZE] #(A) Local declaration of <variable> hides declaration of same name in outer scope. Additional Information: See previous declaration at <location>.
endif()
add_definitions( "/wd6250" ) #[$ANALYZE] #(A) Calling <function> VirtualFree without the MEM_RELEASE flag may free memory but not address descriptors (VADs); results in address space leaks
add_definitions( "/wd6255" ) #[$ANALYZE] #(A) _alloca indicates failure by raising a stack overflow exception. Consider using _malloca instead
add_definitions( "/wd6285" ) #[$ANALYZE] #(A) (<non-zero constant> || <non-zero constant>) is always a non-zero constant. Did you intend to use the bitwise-and operator?
add_definitions( "/wd6308" ) #[$ANALYZE] #(A) 'realloc' may return null pointer: assigning a null pointer to <variable>, which is passed as an argument to 'realloc', will cause the original memory block to be leaked
add_definitions( "/wd6309" ) #[$ANALYZE] #(A) argument <number> is null: it does not adhere to function specification of <function>
add_definitions( "/wd6318" ) #[$ANALYZE] #(A) Ill-defined __try/__except: use of the constant EXCEPTION_CONTINUE_SEARCH or another constant that evaluates to zero in the exception-filter expression. The code in the exception handler block is not executed
add_definitions( "/wd6320" ) #[$ANALYZE] #(A) exception-filter expression is the constant EXCEPTION_EXECUTE_HANDLER. This may mask exceptions that were not intended to be handled
add_definitions( "/wd6322" ) #[$ANALYZE] #(A) empty _except block
add_definitions( "/wd6323" ) #[$ANALYZE] #(A) use of arithmetic operator on Boolean type(s)
add_definitions( "/wd6326" ) #[$ANALYZE] #(A) potential comparison of a constant with another constant
add_definitions( "/wd6335" ) #[$ANALYZE] #(A) leaking process information handle <handlename>
add_definitions( "/wd6340" ) #[$ANALYZE] #(A) Mismatch on sign: Incorrect type passed as parameter in call to function
add_definitions( "/wd6384" ) #[$ANALYZE] #(A) dividing sizeof a pointer by another value
add_definitions( "/wd6387" ) #[$ANALYZE] #(A) <argument> may be <value>: this does not adhere to the specification for the function <function name>: Lines: x, y
add_definitions( "/wd28159" ) #[$ANALYZE] #(A) Consider using another function instead.
add_definitions( "/wd28182" ) #[$ANALYZE] #(A) Dereferencing NULL pointer.
add_definitions( "/wd28183" ) #[$ANALYZE] #(A) The argument could be one value, and is a copy of the value found in the pointer
add_definitions( "/wd28195" ) #[$ANALYZE] #(A) The function was declared as acquiring memory in a variable and exited without doing so
add_definitions( "/wd28197" ) #[$ANALYZE] #(A) Possibly leaking memory
add_definitions( "/wd28198" ) #[$ANALYZE] #(A) Possibly leaking memory due to an exception.
add_definitions( "/wd28204" ) #[$ANALYZE] #(A) <function> : Only one of this overload and the one at <filename>(<line>) are annotated for <paramname>: both or neither must be annotated.
add_definitions( "/wd28247" ) #[$ANALYZE] #(A)  Model file annotation for function '_vsnprintf': annotation on _Param_(1)/SAL_post, 'RequiresZeroTermination' duplicates header file annotation 'SAL_nullTerminated'. Remove the duplicated annotations from the model file. (Header: c:\program files (x86)\microsoft visual studio 11.0\vc\include\stdio.h(349).)
add_definitions( "/wd28251" ) #[$ANALYZE] #(A) Inconsistent annotation for function: this instance has an error
add_definitions( "/wd28301" ) #[$ANALYZE] #(A) No annotations for first declaration of <function>.<note1> See <filename>(<line>). <note2>
endif()

# These are expanded so that we can pass each option individually to the targets
# So they may choose to exclude them
set(
	MSVC_C_AND_CXX_COMPILE_OPTIONS

	# Set warning level
	/W4

	# Treat warnings as errors... someday
	#/WX

	# Don't Omit Frame Pointers
	"$<${NOFPO}:/Oy->"

	/MP # Multi-processor compilation

	# /Gw is a VS 2013 option that puts global and static variables in individual sections so that the
	# linker can discard unreferenced data. When building @client /dota with linker optimizations this
	# reduces the client.dll size by about 1.14%. When linker optimizations are disabled this has no
	# effect. This option does not show up in the IDE so we need to add it in $AdditionalOptions.
	# http://blogs.msdn.com/b/vcblog/archive/2013/09/11/introducing-gw-compiler-switch.aspx
	/Gw

	/Zc:threadSafeInit-

	#/Zc:__cplusplus # VS2019
	#/Zc:preprocessor # VS2019
	/Zc:inline
	/Zc:forScope

	# We'll be permissive for now
	#/permissive-

	/GR # Enable Run-Time Type Information
	/GF # Enable String Pooling
	/fp:fast # Floating Point Model
	/GS # Buffer Security Check

	$<$<CONFIG:Release>:/Oi> # Enable Intrinsic Functions
	$<$<CONFIG:Release>:/Ot> # Favor Fast Code
	$<$<CONFIG:Release>:/Gy> # Enable Function-Level Linking

	/FC # Full path to source

	# Inline Function Expansion
	$<$<CONFIG:Release>:/Ob2>
	$<$<CONFIG:Debug>:/Ob0>
)

add_link_options(
	$<$<CONFIG:Debug>:/DEBUG:FASTLINK>
	$<$<CONFIG:Release>:/DEBUG:FULL>
)

list(
	APPEND ADDITIONAL_COMPILE_OPTIONS_EXE
	$<$<CONFIG:Debug>:/ZI>
	$<$<CONFIG:Release>:/Zi>
	"${MSVC_C_AND_CXX_COMPILE_OPTIONS}"
)

list(
	APPEND ADDITIONAL_COMPILE_OPTIONS_DLL
	$<$<CONFIG:Debug>:/ZI>
	$<$<CONFIG:Release>:/Zi>
	"${MSVC_C_AND_CXX_COMPILE_OPTIONS}"
)

list(
	APPEND ADDITIONAL_COMPILE_OPTIONS_LIB
	$<$<CONFIG:Debug>:/ZI>
	$<$<CONFIG:Release>:/Z7>
	"${MSVC_C_AND_CXX_COMPILE_OPTIONS}"
)

list(
	APPEND ADDITIONAL_LINK_OPTIONS_EXE
	$<$<CONFIG:Debug>:${MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_DEBUG}>
	$<$<CONFIG:Release>:${MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_RELEASE}>
	$<$<CONFIG:Release>:/OPT:REF>
	$<$<CONFIG:Release>:/OPT:ICF>
	/MANIFEST
)

list(
	APPEND ADDITIONAL_SOURCES_EXE
	${SRCDIR}/public/windows_default.manifest
)

list(
	APPEND ADDITIONAL_LINK_OPTIONS_DLL
	$<$<CONFIG:Debug>:${MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_DEBUG}>
	$<$<CONFIG:Release>:${MSVC_LINK_OPTION_IGNORE_DEFAULTLIBS_RELEASE}>
	$<$<CONFIG:Release>:/OPT:REF>
	$<$<CONFIG:Release>:/OPT:ICF>
	/SAFESEH:NO
	/MANIFEST:NO
)

list(
	APPEND ADDITIONAL_LINK_LIBRARIES_DLL
	legacy_stdio_definitions
)
