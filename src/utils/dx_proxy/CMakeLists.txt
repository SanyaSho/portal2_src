#-----------------------------------------------------------------------------
#	dx_proxy
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

include( "dx_proxy_base.cmake" )

set( DUMMY_SOURCE_FILES )

# DirectX10 from April 2007 SDK
add_object( TARGET dx_proxy_dx10_v00_pc MODULE PROPERTY_FOLDER "Utils//Shaders//Shared Libs" INSTALL_DEST "${SRCDIR}/dx10sdk/utilities/dx10_40" INSTALL_OUTNAME "dx_proxy" SOURCES ${DUMMY_SOURCE_FILES} )
make_dx_proxy( dx_proxy_dx10_v00_pc "DX10_V00_PC" )

# DirectX9 - oldest legacy version
add_object( TARGET dx_proxy_dx9_v00_pc MODULE PROPERTY_FOLDER "Utils//Shaders//Shared Libs" INSTALL_DEST "${SRCDIR}/dx9sdk/utilities" INSTALL_OUTNAME "dx_proxy" SOURCES ${DUMMY_SOURCE_FILES} )
make_dx_proxy( dx_proxy_dx9_v00_pc "DX9_V00_PC" )

# DirectX9 ver 33 from April 2007 SDK
add_object( TARGET dx_proxy_dx9_v30_pc MODULE PROPERTY_FOLDER "Utils//Shaders//Shared Libs" INSTALL_DEST "${SRCDIR}/dx10sdk/utilities/dx9_30" INSTALL_OUTNAME "dx_proxy" SOURCES ${DUMMY_SOURCE_FILES} )
make_dx_proxy( dx_proxy_dx9_v30_pc "DX9_V30_PC" )

# DirectX9 XBox 360 XDK
add_object( TARGET dx_proxy_dx9_v00_x360 MODULE PROPERTY_FOLDER "Utils//Shaders//Shared Libs" INSTALL_DEST "${SRCDIR}/x360xdk/bin/win32" INSTALL_OUTNAME "dx_proxy" SOURCES ${DUMMY_SOURCE_FILES} )
make_dx_proxy( dx_proxy_dx9_v00_x360 "DX9_V00_X360" )
target_include_directories( dx_proxy_dx9_v00_x360 PRIVATE "${XEDKDIR}/include/win32" )
target_link_directories( dx_proxy_dx9_v00_x360 PRIVATE "${XEDKDIR}/lib/win32/vs2010" )
target_link_libraries( dx_proxy_dx9_v00_x360 PRIVATE "$<$<CONFIG:Debug>:d3d9d;d3dx9d;xgraphicsd>" "$<$<CONFIG:Release>:d3d9;d3dx9;xgraphics>" )
target_compile_definitions( dx_proxy_dx9_v00_x360 PRIVATE "$<$<CONFIG:Debug>:_HAS_ITERATOR_DEBUGGING=1>" ) # _HAS_ITERATOR_DEBUGGING=0 was in source_dll_win32_debug.vpc, but we need it to be 1
													   # to work with DirectX debug libs. This builds fine for me, and AaronS agrees overriding
													   # the value here is a better pattern than manually copying everything from all included
													   # vpc scripts. However, neither of us would be surprised if this breaks.
													   # -Ted Rivera

# DirectX9 ver 33 from April 2007 SDK
#add_object( TARGET dx_proxy_ps3 MODULE PROPERTY_FOLDER "Utils//Shaders//Shared Libs" INSTALL_DEST "${SRCDIR}/ps3sdk/utilities" INSTALL_OUTNAME "dx_proxy" SOURCES ${DX_PS3} )
#make_dx_proxy( dx_proxy_ps3 "DX9_V30_PC" )
#target_include_directories( dx_proxy_ps3 PRIVATE "${SRCDIR}/ps3sdk/cell/host-win32/cg/include" "${SRCDIR}/ps3sdk/cell/host-common/include" )
#target_link_libraries( dx_proxy_ps3 PRIVATE "${SRCDIR}/ps3sdk/cell/host-win32/cg/lib/libcgc.lib" "${SRCDIR}/dx10sdk/Lib/x86/dxguid.lib" "${SRCDIR}/ps3sdk/cell/host-win32/cg/lib/SCEShaderPerf.lib" )
