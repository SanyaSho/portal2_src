#-----------------------------------------------------------------------------
#	engine
#
#	Project Script
#-----------------------------------------------------------------------------

# Must be above the guard because we use this file to link 2 separate targets
if( ${IS_OSX} OR ( ${IS_LINUX} AND NOT ${IS_DEDICATED} ) )
	# Search for the system CURL
	find_package( CURL REQUIRED )
endif()

include_guard( GLOBAL )

function( include_engine target ESRCDIR )
	set(
		ENGINE_DEFINES

		#$EXTRADEFINES
		USE_CONVARS
		VOICE_OVER_IP
		BUMPMAP
		__USEA3D
		_ADD_EAX_
		ENGINE_DLL
		VERSION_SAFE_STEAM_API_INTERFACES
		PROTECTED_THINGS_ENABLE
		USE_BREAKPAD_HANDLER
		PORTAL2

		#$EXTRADEFINES
		$<$<AND:$<NOT:${IS_POSIX}>,$<NOT:${IS_PS3}>>:fopen=dont_use_fopen>

		$<${IS_DEDICATED}:DEDICATED>
		$<${IS_DEDICATED}:SWDS>
		$<${IS_DEDICATED}:NO_BINK>

		$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:PORTAL2_PUZZLEMAKER>
	)

	set(
		ENGINE_INCLUDES

		$<${IS_PS3}:${SRCDIR}/ps3sdk/mp3declib>
		$<${IS_PS3}:${PS3CELPDIR}>
		$<${IS_PS3}:${SRCDIR}/ps3sdk/mp3declib/DirectSpuLinkLibrary/Ppu>

		${ESRCDIR}
		${ESRCDIR}/audio
		${ESRCDIR}/audio/private
		${ESRCDIR}/audio/private/snd_op_sys
		${ESRCDIR}/audio/public

		$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/include>

		$<$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>:${CURL_INCLUDES}> # SanyaSho: Use system CURL
	)


	set( ENGINE_CLIENT_SOURCE_FILES )
	BEGIN_SRC( ENGINE_CLIENT_SOURCE_FILES "Client" )
		SRC_GRP(
			SOURCES
			#{
				"$<$<NOT:${IS_PS3}>:${ESRCDIR}/client_pch.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Create Precompiled Header (/Yc)"
				#			$Create/UsePCHThroughFile		"client_pch.h"
				#			$PrecompiledHeaderFile			"$(IntDir)/client_pch.pch"
				#		}
				#	}
				#}

				"$<$<OR:${IS_X360},${IS_PS3}>:${ESRCDIR}/movieplayer_matchframework.cpp>"
				"${ESRCDIR}/cl_rcon.cpp"
				"${ESRCDIR}/rpt_engine.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_steamauth.cpp>"
				"${ESRCDIR}/clientframe.cpp"
				"${ESRCDIR}/decal_clip.cpp"
				"${ESRCDIR}/demofile.cpp"
				"${ESRCDIR}/demobuffer.cpp"
				"${ESRCDIR}/devshotgenerator.cpp"
				"${ESRCDIR}/occlusionsystem.cpp"
				"${ESRCDIR}/tmessage.cpp"
				"${ESRCDIR}/r_efx.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/view.cpp>"
				"$<$<OR:${IS_X360},${IS_PS3},${IS_LINUX}>:${SRCDIR}/avi/bink.cpp>"

				"${ESRCDIR}/baseclient.cpp"
				"${ESRCDIR}/baseclientstate.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cbenchmark.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cdll_engine_int.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_main.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demo.cpp>"
				"$<${IS_DEDICATED}:${ESRCDIR}/cl_null.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoaction.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoaction_types.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoactioneditors.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoactionmanager.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoeditorpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demosmootherpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demouipanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_foguipanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_txviewpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_entityreport.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_ents_parse.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_localnetworkbackdoor.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_parse_event.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_pluginhelpers.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_pred.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_splitscreen.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_texturelistpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/client.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/colorcorrectionpanel.cpp>"
				"${ESRCDIR}/console.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"	[!$PS3]
				#			$Create/UsePCHThroughFile		"client_pch.h"					[!$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/client_pch.pch"		[!$PS3]
				#		}
				#	}
				#}
				"$<$<NOT:${IS_PS3}>:${ESRCDIR}/render_pch.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Create Precompiled Header (/Yc)"
				#			$Create/UsePCHThroughFile		"render_pch.h" [!$POSIX]
				#			$Create/UsePCHThroughFile		${ESRCDIR}/render_pch.h [$POSIX]
				#			$PrecompiledHeaderFile			"$(IntDir)/render_pch.pch"
				#		}
				#	}
				#}

				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/buildcubemaps.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/buildmodelforworld.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/debug_leafvis.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/debugoverlay.cpp>"
				"${ESRCDIR}/decals.cpp"
				"${ESRCDIR}/disp.cpp"
				"${ESRCDIR}/disp_interface.cpp"
				"${ESRCDIR}/disp_mapload.cpp"
				"${ESRCDIR}/gl_draw.cpp"
				"${ESRCDIR}/gl_rsurf.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/brushbatchrender.cpp>"
				"${ESRCDIR}/gl_shader.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_drawlights.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_lightmap.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_matsysiface.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rlight.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rmain.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rmisc.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_screen.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_warp.cpp>"
				"${ESRCDIR}/l_studio.cpp"
				"${ESRCDIR}/matsys_interface.cpp"
				"${ESRCDIR}/modelloader.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/overlay.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/r_areaportal.cpp>"
				"${ESRCDIR}/r_decal.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/r_linefile.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/shadowmgr.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"	[!$PS3]
				#			$Create/UsePCHThroughFile		"render_pch.h"					[!$POSIX && !$PS3]
				#			$Create/UsePCHThroughFile		${ESRCDIR}/render_pch.h			[$POSIX && !$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/render_pch.pch"		[!$PS3]
				#		}
				#	}
				#}
			#}
		)
	END_SRC( ENGINE_CLIENT_SOURCE_FILES "Client" )

	# client_pch.pch
	if( NOT ${IS_PS3} OR NOT ${IS_DEDICATED} )
		create_pch( INPUT_SOURCE_FILE "${ESRCDIR}/client_pch.cpp" INPUT_HEADER_FILE "client_pch.h" OUTPUT_PCH_FILE "$(IntDir)/client_pch.pch" )
		use_pch(
			INPUT_HEADER_FILE "client_pch.h"
			INPUT_PCH_FILE "$(IntDir)/client_pch.pch"

			FILES
			#{
				"${ESRCDIR}/baseclient.cpp"
				"${ESRCDIR}/baseclientstate.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cbenchmark.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cdll_engine_int.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_main.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demo.cpp>"
				"$<${IS_DEDICATED}:${ESRCDIR}/cl_null.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoaction.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoaction_types.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoactioneditors.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoactionmanager.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demoeditorpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demosmootherpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_demouipanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_foguipanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_txviewpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_entityreport.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_ents_parse.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_localnetworkbackdoor.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_parse_event.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_pluginhelpers.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_pred.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_splitscreen.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_texturelistpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/client.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/colorcorrectionpanel.cpp>"
				"${ESRCDIR}/console.cpp"

				# From "VGUI Panels"
				"${ESRCDIR}/perfuipanel.cpp"
				"${ESRCDIR}/vgui_basepanel.cpp"
				"${ESRCDIR}/vgui_baseui_interface.cpp"
				"${ESRCDIR}/vgui_budgetpanel.cpp"
				"${ESRCDIR}/vgui_debugsystempanel.cpp"
				"${ESRCDIR}/vgui_drawtreepanel.cpp"
				"${ESRCDIR}/vgui_helpers.cpp"
				"${ESRCDIR}/vgui_texturebudgetpanel.cpp"
				"${ESRCDIR}/vgui_vprofgraphpanel.cpp"
				"${ESRCDIR}/vgui_vprofpanel.cpp"
			#}
		)
	endif()

	if( NOT ${IS_PS3} )
		# render_pch.pch
		create_pch( INPUT_SOURCE_FILE "${ESRCDIR}/render_pch.cpp" INPUT_HEADER_FILE "render_pch.h" OUTPUT_PCH_FILE "$(IntDir)/render_pch.pch" )
		use_pch(
			INPUT_HEADER_FILE "render_pch.h"
			INPUT_PCH_FILE "$(IntDir)/render_pch.pch"

			FILES
			#{
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/buildcubemaps.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/buildmodelforworld.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/debug_leafvis.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/debugoverlay.cpp>"
				"${ESRCDIR}/decals.cpp"
				"${ESRCDIR}/disp.cpp"
				"${ESRCDIR}/disp_interface.cpp"
				"${ESRCDIR}/disp_mapload.cpp"
				"${ESRCDIR}/gl_draw.cpp"
				"${ESRCDIR}/gl_rsurf.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/brushbatchrender.cpp>"
				"${ESRCDIR}/gl_shader.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_drawlights.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_lightmap.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_matsysiface.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rlight.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rmain.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_rmisc.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_screen.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/gl_warp.cpp>"
				"${ESRCDIR}/l_studio.cpp"
				"${ESRCDIR}/matsys_interface.cpp"
				"${ESRCDIR}/modelloader.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/overlay.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/r_areaportal.cpp>"
				"${ESRCDIR}/r_decal.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/r_linefile.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/shadowmgr.cpp>"
			#}
		)
	endif()

	set( ENGINE_SERVER_SOURCE_FILES )
	BEGIN_SRC( ENGINE_SERVER_SOURCE_FILES "Server" )
		SRC_GRP(
			SOURCES
			#{
				"$<$<NOT:${IS_PS3}>:${ESRCDIR}/server_pch.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Create Precompiled Header (/Yc)"
				#			$Create/UsePCHThroughFile		server_pch.h [!$POSIX]
				#			$Create/UsePCHThroughFile		${ESRCDIR}/server_pch.h [$POSIX]
				#			$PrecompiledHeaderFile			"$(IntDir)/server_pch.pch"
				#		}
				#	}
				#}

				"${ESRCDIR}/sv_ipratelimit.cpp"
				"${ESRCDIR}/sv_rcon.cpp"
				"${ESRCDIR}/sv_steamauth.cpp"
				"${ESRCDIR}/sv_uploaddata.cpp"
				"${ESRCDIR}/sv_uploadgamestats.cpp"

				"${ESRCDIR}/sv_main.cpp"
				"${ESRCDIR}/sv_client.cpp"
				"${ESRCDIR}/sv_ents_write.cpp"
				"${ESRCDIR}/sv_filter.cpp"
				"${ESRCDIR}/sv_framesnapshot.cpp"
				"${ESRCDIR}/sv_log.cpp"
				"${ESRCDIR}/sv_master.cpp"
				"${ESRCDIR}/sv_packedentities.cpp"
				"${ESRCDIR}/sv_plugin.cpp"
				"${ESRCDIR}/sv_precache.cpp"
				"${ESRCDIR}/sv_redirect.cpp"
				"${ESRCDIR}/sv_remoteaccess.cpp"
				"${ESRCDIR}/vengineserver_impl.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"		[!$PS3]
				#			$Create/UsePCHThroughFile		server_pch.h						[!$POSIX && !$PS3]
				#			$Create/UsePCHThroughFile		${ESRCDIR}/server_pch.h				[$POSIX && !$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/server_pch.pch"			[!$PS3]
				#		}
				#	}
				#}
			#}
		)
	END_SRC( ENGINE_SERVER_SOURCE_FILES "Server" )

	if( NOT ${IS_PS3} )
		# server_pch.pch
		create_pch( INPUT_SOURCE_FILE "${ESRCDIR}/server_pch.cpp" INPUT_HEADER_FILE "server_pch.h" OUTPUT_PCH_FILE "$(IntDir)/server_pch.pch" )
		use_pch(
			INPUT_HEADER_FILE "server_pch.h"
			INPUT_PCH_FILE "$(IntDir)/server_pch.pch"

			FILES
			#{
				"${ESRCDIR}/sv_main.cpp"
				"${ESRCDIR}/sv_client.cpp"
				"${ESRCDIR}/sv_ents_write.cpp"
				"${ESRCDIR}/sv_filter.cpp"
				"${ESRCDIR}/sv_framesnapshot.cpp"
				"${ESRCDIR}/sv_log.cpp"
				"${ESRCDIR}/sv_master.cpp"
				"${ESRCDIR}/sv_packedentities.cpp"
				"${ESRCDIR}/sv_plugin.cpp"
				"${ESRCDIR}/sv_precache.cpp"
				"${ESRCDIR}/sv_redirect.cpp"
				"${ESRCDIR}/sv_remoteaccess.cpp"
				"${ESRCDIR}/vengineserver_impl.cpp"
			#}
		)
	endif()

	set( ENGINE_SOURCE_FILES )
	BEGIN_SRC( ENGINE_SOURCE_FILES "Source Files" )
		SRC_GRP(
			SOURCES
			#{
				"${ESRCDIR}/baseautocompletefilelist.cpp"
				"${ESRCDIR}/baseserver.cpp"
				"${ESRCDIR}/bitbuf_errorhandler.cpp"
				"${ESRCDIR}/blackbox.cpp"		
				"${SRCDIR}/public/blockingudpsocket.cpp"
				"${SRCDIR}/public/bsptreedata.cpp"
				"${SRCDIR}/public/builddisp.cpp"
				"${ESRCDIR}/buildnum.cpp"
				"${ESRCDIR}/changeframelist.cpp"
				"${ESRCDIR}/checksum_engine.cpp"
				"${ESRCDIR}/clockdriftmgr.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/cl_bounded_cvars.cpp>"
				"${ESRCDIR}/cmd.cpp"
				"${ESRCDIR}/cmodel.cpp"
				"${ESRCDIR}/cmodel_bsp.cpp"
				"${ESRCDIR}/cmodel_disp.cpp"
				"${SRCDIR}/public/collisionutils.cpp"
				"${ESRCDIR}/common.cpp"
				"${SRCDIR}/public/crtmemdebug.cpp"
				"${ESRCDIR}/cvar.cpp"
				"${SRCDIR}/public/disp_common.cpp"
				"${ESRCDIR}/disp_defs.cpp"
				"${ESRCDIR}/disp_helpers.cpp"
				"${SRCDIR}/public/disp_powerinfo.cpp"
				"${SRCDIR}/public/dispcoll_common.cpp"
				"${ESRCDIR}/downloadlistgenerator.cpp"
				"${ESRCDIR}/downloadthread.cpp"
				"${ESRCDIR}/dt.cpp"
				"${ESRCDIR}/dt_common_eng.cpp"
				"${ESRCDIR}/dt_encode.cpp"
				"${ESRCDIR}/dt_instrumentation.cpp"
				"${ESRCDIR}/dt_instrumentation_server.cpp"
				"${ESRCDIR}/dt_localtransfer.cpp"
				"${SRCDIR}/public/dt_recv.cpp"
				"${ESRCDIR}/dt_recv_decoder.cpp"
				"${ESRCDIR}/dt_recv_eng.cpp"
				"${SRCDIR}/public/dt_send.cpp"
				"${ESRCDIR}/dt_send_eng.cpp"
				"${ESRCDIR}/dt_stack.cpp"
				"${ESRCDIR}/dt_test.cpp"
				"${SRCDIR}/public/dt_utlvector_common.cpp"
				"${SRCDIR}/public/dt_utlvector_recv.cpp"
				"${SRCDIR}/public/dt_utlvector_send.cpp"
				"${ESRCDIR}/enginesingleuserfilter.cpp"
				"${ESRCDIR}/enginestats.cpp"
				"${ESRCDIR}/enginethreads.cpp"
				"${ESRCDIR}/enginetrace.cpp"
				"${ESRCDIR}/filesystem_engine.cpp"
				"${SRCDIR}/public/filesystem_helpers.cpp"
				"${SRCDIR}/public/filesystem_init.cpp"
				"${ESRCDIR}/filetransfermgr.cpp"
				"${ESRCDIR}/gameeventmanager.cpp"
				"${ESRCDIR}/gameeventmanagerold.cpp"
				"${ESRCDIR}/gameeventtransmitter.cpp"
				"${ESRCDIR}/gametrace_engine.cpp"
				"${ESRCDIR}/hltvclient.cpp"
				"${ESRCDIR}/hltvclientstate.cpp"
				"${ESRCDIR}/hltvdemo.cpp"
				"${ESRCDIR}/hltvserver.cpp"
				"${ESRCDIR}/hltvtest.cpp"
				"${ESRCDIR}/host.cpp"
				"${ESRCDIR}/host_cmd.cpp"
				"${ESRCDIR}/host_listmaps.cpp"
				"${ESRCDIR}/host_phonehome.cpp"
				"${ESRCDIR}/host_state.cpp"
				"${ESRCDIR}/imagepacker.cpp"
				"${ESRCDIR}/initmathlib.cpp"
				"${SRCDIR}/common/language.cpp"
				"${ESRCDIR}/localnetworkbackdoor.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/loadscreenupdate.cpp>"
				"${SRCDIR}/public/lumpfiles.cpp"
				"${ESRCDIR}/mapreslistgenerator.cpp"
				"${ESRCDIR}/materialproxyfactory.cpp"
				"${ESRCDIR}/mem_fgets.cpp"
				"${ESRCDIR}/mod_vis.cpp"
				"${ESRCDIR}/modelinfo.cpp"
				"${ESRCDIR}/netconsole.cpp"
				"${ESRCDIR}/net_chan.cpp"
				"${ESRCDIR}/net_support.cpp"
				"${ESRCDIR}/net_synctags.cpp"
				"${ESRCDIR}/net_ws.cpp"
				"${ESRCDIR}/net_ws_queued_packet_sender.cpp"
				"${ESRCDIR}/net_steamsocketmgr.cpp"
				"${SRCDIR}/common/netmessages.cpp"
				"${SRCDIR}/common/steamid.cpp"
				"${ESRCDIR}/networkstringtable.cpp"
				"${ESRCDIR}/networkstringtableitem.cpp"
				"${ESRCDIR}/networkstringtableserver.cpp"
				"${SRCDIR}/public/networkvar.cpp"
				"${ESRCDIR}/packed_entity.cpp"
				"${ESRCDIR}/pure_server.cpp"
				"${ESRCDIR}/pr_edict.cpp"
				"${ESRCDIR}/precache.cpp"
				"${ESRCDIR}/quakedef.cpp"
				"${ESRCDIR}/randomstream.cpp"
				"${SRCDIR}/common/randoverride.cpp"
				"${SRCDIR}/public/registry.cpp"
				"${ESRCDIR}/replay.cpp"
				"${ESRCDIR}/replayclient.cpp"
				"${ESRCDIR}/replayhistorymanager.cpp"
				"${ESRCDIR}/replaydemo.cpp"
				"${ESRCDIR}/replayserver.cpp"
				"${SRCDIR}/public/sentence.cpp"
				"${ESRCDIR}/singleplayersharedmemory.cpp"
				"${ESRCDIR}/sound_shared.cpp"
				"${ESRCDIR}/spatialpartition.cpp"
				"${ESRCDIR}/staticpropmgr.cpp"
				"${SRCDIR}/public/studio.cpp"
				"${ESRCDIR}/sv_master_legacy.cpp"
				"${ESRCDIR}/sys_dll.cpp"
				"${ESRCDIR}/sys_dll2.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$AdditionalOptions		"/EHa"			 [!$X360 && !$PS3]
				#			$EnableC++Exceptions	"Yes (/EHsc)"	 [!$X360 && !$PS3]
				#		}
				#	}
				#}
				"${ESRCDIR}/sys_engine.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/sys_mainwind.cpp>"
				"$<${IS_LINUX}:${ESRCDIR}/sys_linuxwind.cpp>"
				"${ESRCDIR}/testscriptmgr.cpp"
				"${ESRCDIR}/traceinit.cpp"
				"${SRCDIR}/public/vallocator.cpp"
				"${ESRCDIR}/voiceserver_impl.cpp"
				"${ESRCDIR}/vprof_engine.cpp"
				"${ESRCDIR}/vprof_record.cpp"
				"${ESRCDIR}/world.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${SRCDIR}/public/xzip.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${SRCDIR}/public/xunzip.cpp>"
				"${ESRCDIR}/zone.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/bugreporter.cpp>"
				"${ESRCDIR}/cheatcodes.cpp"
				"${ESRCDIR}/download.cpp"
				"${SRCDIR}/public/editor_sendcommand.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/host_saverestore.cpp>"
				"${ESRCDIR}/keys.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/lightcache.cpp>"
				"${ESRCDIR}/networkstringtableclient.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/saverestore_filesystem_passthrough.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/saverestore_filesystem.cpp>"
				"$<${IS_PS3}:${SRCDIR}/common/ps3/saverestore_ps3_api_ui.h>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2.h>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_delete.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_initialize.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_interface.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_load.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_save.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_save_steam.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/ps3/ps3_saveutil_v2_thread.cpp>"
				"${SRCDIR}/public/scratchpad3d.cpp"
				"${ESRCDIR}/servermsghandler.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/sys_getmodes.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/vgui_askconnectpanel.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/vgui_watermark.cpp>"
				"${ESRCDIR}/xboxsystem.cpp"
				"${SRCDIR}/common/sourceappinfo.cpp"
				"${SRCDIR}/engine/paint.cpp"
				"${SRCDIR}/public/phonemeconverter.cpp"
			#}
		)
	END_SRC( ENGINE_SOURCE_FILES "Source Files" )

	set( ENGINE_AUDIO_SOURCE_FILES )
	BEGIN_SRC( ENGINE_AUDIO_SOURCE_FILES "Audio" )
		SRC_GRP(
			SOURCES
			#{
				"${ESRCDIR}/snd_io.cpp"
				"${ESRCDIR}/enginesoundserver.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/enginesoundclient.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/engsoundservice.cpp>"
				"${ESRCDIR}/audio/private/voice_wavefile.cpp"
				"$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:${ESRCDIR}/audio/private/mpafile.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:${ESRCDIR}/audio/private/mpaheader.cpp>"
				"$<${IS_POSIX}:${ESRCDIR}/audio/private/snd_posix.cpp>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/windows_audio.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$AdditionalIncludeDirectories	"."
				#		}
				#	}
				#}

				"$<$<NOT:$<OR:${IS_PS3},${IS_DEDICATED}>>:${ESRCDIR}/audio/audio_pch.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Create Precompiled Header (/Yc)"
				#			$Create/UsePCHThroughFile		"audio_pch.h"
				#			$PrecompiledHeaderFile			"$(IntDir)/audio_pch.pch"
				#			$AdditionalIncludeDirectories	"$BASE;${SRCDIR}/engine/audio/public;${SRCDIR}/engine/audio/private;${SRCDIR}/audio/private/snd_op_sys"
				#		}
				#	}
				#}

				# precompiled header section: common audio files
				"${ESRCDIR}/audio/private/vox.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dev_common.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dma.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_mixgroups.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dsp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_mix.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_system.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_entry_match_system.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_block_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_convar.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_dashboard.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_delta.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_distant_dsp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_entry_time.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_entity_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_falloff.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_filters.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_map_name.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_math.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixlayer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_occlusion.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_opvar.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_output.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_platform.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_player_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_pos_vec8.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_source_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_spatialize.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_start_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_stop_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_sys_time.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_tracks.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_util.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_sentence_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_data.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_mixer_adpcm.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_source.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_temp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_win.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/voice_gain.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"	[!$PS3]
				#			$Create/UsePCHThroughFile		"audio_pch.h"					[!$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/audio_pch.pch"		[!$PS3]
				#		}
				#	}
				#}

				# WIN32 only audio files
				"$<$<OR:${IS_WINDOWS},${IS_PS3},${IS_OSX},${IS_LINUX}>:${ESRCDIR}/audio/private/voice.cpp>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/snd_dev_direct.cpp>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/snd_dev_wave.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:${ESRCDIR}/audio/private/snd_mp3_source.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:${ESRCDIR}/audio/private/snd_wave_mixer_mp3.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:${ESRCDIR}/audio/private/vbrheader.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_PS3}>:${ESRCDIR}/audio/private/voice_mixer_controls.cpp>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/voice_record_dsound.cpp>"
				"$<$<OR:${IS_WINDOWS},${IS_PS3},${IS_OSX},${IS_LINUX}>:${ESRCDIR}/audio/private/voice_sound_engine_interface.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"	[!$PS3]
				#			$Create/UsePCHThroughFile		"audio_pch.h"					[!$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/audio_pch.pch"		[!$PS3]
				#		}
				#	}
				#}

				# X360 only audio files
				"$<${IS_X360}:${ESRCDIR}/audio/private/snd_dev_xaudio.cpp>"
				"$<${IS_X360}:${ESRCDIR}/audio/private/snd_wave_mixer_xma.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"
				#			$Create/UsePCHThroughFile		"audio_pch.h"
				#			$PrecompiledHeaderFile			"$(IntDir)/audio_pch.pch"
				#		}
				#	}
				#}

				# PS3 only audio files
				"$<${IS_PS3}:${ESRCDIR}/audio/private/snd_dev_ps3audio.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/audio/private/snd_ps3_mp3dec.cpp>"
				"$<${IS_PS3}:${ESRCDIR}/audio/private/snd_wave_mixer_ps3_mp3.cpp>"
				"$<${IS_PS3}:${SRCDIR}/public/vjobs/mp3dec_shared.cpp>"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			
				#		}
				#	}
				#}

				"${ESRCDIR}/audio/private/snd_stubs.cpp"
				"$<$<AND:$<OR:${IS_LINUX},$<AND:${IS_WINDOWS},${USE_GL}>>,$<NOT:${IS_DEDICATED}>>:${ESRCDIR}/audio/private/snd_dev_sdl.cpp>"
				"$<$<AND:$<OR:${IS_LINUX},$<AND:${IS_WINDOWS},${USE_GL}>>,$<NOT:${IS_DEDICATED}>>:${ESRCDIR}/audio/private/snd_dev_sdl.h>"
				"$<${IS_OSX}:${ESRCDIR}/audio/private/snd_dev_openal.cpp>"
				"$<${IS_OSX}:${ESRCDIR}/audio/private/snd_dev_openal.h>"
				"$<${IS_OSX}:${ESRCDIR}/audio/private/snd_dev_mac_audioqueue.cpp>"
				"$<${IS_OSX}:${ESRCDIR}/audio/private/snd_dev_mac_audioqueue.h>"
				"$<$<OR:${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:${ESRCDIR}/audio/private/voice_mixer_controls_openal.cpp>"
				"$<$<OR:${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:${ESRCDIR}/audio/private/voice_record_openal.cpp>"
				"$<${IS_OSX}:${ESRCDIR}/audio/private/voice_record_mac_audioqueue.cpp>"
			#}
		)

		SRC_GRP(
			SUBGROUP "Header Files"
			SOURCES
			#{
				"${ESRCDIR}/audio/private/audio_pch.h"
				"${ESRCDIR}/audio/public/ivoicecodec.h"
				"${ESRCDIR}/audio/public/ivoicerecord.h"
				"${ESRCDIR}/audio/public/snd_audio_source.h"
				"${ESRCDIR}/audio/public/snd_device.h"
				"${ESRCDIR}/audio/public/snd_io.h"
				"${ESRCDIR}/audio/public/sound.h"
				"${ESRCDIR}/audio/public/soundservice.h"
				"${ESRCDIR}/audio/public/voice.h"
				"${ESRCDIR}/audio/public/vox.h"
				"$<${IS_PS3}:${ESRCDIR}/audio/public/vjobs/mp3dec_shared.h>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/mpafile.h>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/mpaheader.h>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/vbrheader.h>"
				"${ESRCDIR}/audio/private/circularbuffer.h"
				"${ESRCDIR}/audio/private/eax.h"
				"${ESRCDIR}/audio/private/snd_channels.h"
				"${ESRCDIR}/audio/private/snd_convars.h"
				"${ESRCDIR}/audio/private/snd_dev_common.h"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/snd_dev_direct.h>"
				"$<${IS_WINDOWS}:${ESRCDIR}/audio/private/snd_dev_wave.h>"
				"$<${IS_X360}:${ESRCDIR}/audio/private/snd_dev_xaudio.h>"
				"$<${IS_PS3}:${ESRCDIR}/audio/private/snd_dev_ps3audio.h>"
				"$<${IS_PS3}:${ESRCDIR}/audio/private/snd_ps3_mp3dec.h>"
				"${ESRCDIR}/audio/private/snd_dma.h"
				"${ESRCDIR}/audio/private/snd_env_fx.h"
				"${ESRCDIR}/audio/private/snd_fixedint.h"
				"${ESRCDIR}/audio/private/snd_mix_buf.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_entry_match_system.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_block_entry.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_convar.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_dashboard.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_delta.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_distant_dsp.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_entry_time.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_entity_info.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_falloff.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_filters.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_iterate_merge_speakers.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_map_name.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_math.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixer.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixlayer.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_occlusion.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_opvar.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_output.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_platform.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_player_info.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_source_info.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_pos_vec8.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_spatialize.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_start_entry.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_stop_entry.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_sys_time.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_tracks.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_op_util.h"
				"${ESRCDIR}/audio/private/snd_op_sys/sos_system.h"
				"${ESRCDIR}/audio/private/snd_sfx.h"
				"${ESRCDIR}/audio/private/snd_stubs.h"
				"${ESRCDIR}/audio/private/snd_wave_mixer.h"
				"${ESRCDIR}/audio/private/snd_wave_mixer_adpcm.h"
				"${ESRCDIR}/audio/private/snd_wave_mixer_xma.h"
				"${ESRCDIR}/audio/private/snd_wave_mixer_ps3_mp3.h"
				"${ESRCDIR}/audio/private/snd_wave_mixer_private.h"
				"${ESRCDIR}/audio/private/snd_wave_source.h"
				"${ESRCDIR}/audio/private/snd_wave_temp.h"
				"${ESRCDIR}/audio/private/sound_private.h"
				"${ESRCDIR}/audio/private/voice_gain.h"
				"${ESRCDIR}/audio/private/voice_mixer_controls.h"
				"${ESRCDIR}/audio/private/voice_sound_engine_interface.h"
				"${ESRCDIR}/audio/private/voice_wavefile.h"
				"${ESRCDIR}/audio/private/vox_private.h"
			#}
		)
	END_SRC( ENGINE_AUDIO_SOURCE_FILES "Audio" )

	if( NOT ${IS_PS3} OR NOT ${IS_DEDICATED} )
		# audio_pch.pch
		create_pch( INPUT_SOURCE_FILE "${ESRCDIR}/audio/audio_pch.cpp" INPUT_HEADER_FILE "audio_pch.h" OUTPUT_PCH_FILE "$(IntDir)/audio/audio_pch.pch" )
		use_pch(
			INPUT_HEADER_FILE "audio_pch.h"
			INPUT_PCH_FILE "$(IntDir)/audio/audio_pch.pch"

			FILES
			#{
				"${ESRCDIR}/audio/private/vox.cpp"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dev_common.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dma.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_mixgroups.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_dsp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_mix.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_system.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_entry_match_system.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_block_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_convar.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_dashboard.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_delta.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_distant_dsp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_entry_time.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_entity_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_falloff.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_filters.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_map_name.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_math.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_mixlayer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_occlusion.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_opvar.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_output.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_platform.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_player_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_pos_vec8.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_source_info.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_spatialize.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_start_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_stop_entry.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_sys_time.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_tracks.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_op_sys/sos_op_util.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_sentence_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_data.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_mixer.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_mixer_adpcm.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_source.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_wave_temp.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/snd_win.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/audio/private/voice_gain.cpp>"
			#}
		)
	endif()

	set( ENGINE_VGUI_PANELS_SOURCE_FILES )
	BEGIN_SRC( ENGINE_VGUI_PANELS_SOURCE_FILES "VGUI Panels" )
		SRC_GRP(
			SOURCES
			#{
				# public file, no pch
				"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
				"${SRCDIR}/common/vgui/vgui_basebudgetpanel.cpp"
				"${SRCDIR}/common/vgui/vgui_budgetbargraphpanel.cpp"
				"${SRCDIR}/common/vgui/vgui_budgethistorypanel.cpp"
				"${SRCDIR}/common/vgui/vgui_budgetpanelshared.cpp"

				"${ESRCDIR}/perfuipanel.cpp"
				"${ESRCDIR}/vgui_basepanel.cpp"
				"${ESRCDIR}/vgui_baseui_interface.cpp"
				"${ESRCDIR}/vgui_budgetpanel.cpp"
				"${ESRCDIR}/vgui_debugsystempanel.cpp"
				"${ESRCDIR}/vgui_drawtreepanel.cpp"
				"${ESRCDIR}/vgui_helpers.cpp"
				"${ESRCDIR}/vgui_texturebudgetpanel.cpp"
				"${ESRCDIR}/vgui_vprofgraphpanel.cpp"
				"${ESRCDIR}/vgui_vprofpanel.cpp"
				#{
				#	$Configuration
				#	{
				#		$Compiler
				#		{
				#			$Create/UsePrecompiledHeader	"Use Precompiled Header (/Yu)"	[!$PS3]
				#			$Create/UsePCHThroughFile		"client_pch.h"					[!$PS3]
				#			$PrecompiledHeaderFile			"$(IntDir)/client_pch.pch"		[!$PS3]
				#		}
				#	}
				#}

				"${ESRCDIR}/vgui_budgetpanel.h"
				"${SRCDIR}/common/vgui/vgui_budgetpanelshared.h"
				"${ESRCDIR}/vgui_texturebudgetpanel.h"
				"${ESRCDIR}/vgui_vprofgraphpanel.h"
				"${ESRCDIR}/vgui_vprofpanel.h"

				"${SRCDIR}/common/vgui/vgui_basebudgetpanel.h"
				"${ESRCDIR}/vgui_baseui_interface.h"
				"${SRCDIR}/common/vgui/vgui_budgetbargraphpanel.h"
				"${SRCDIR}/common/vgui/vgui_budgethistorypanel.h"
			#}
		)
	END_SRC( ENGINE_VGUI_PANELS_SOURCE_FILES "VGUI Panels" )

	set( ENGINE_TOOLS_FRAMEWORK_SOURCE_FILES )
	BEGIN_SRC( ENGINE_TOOLS_FRAMEWORK_SOURCE_FILES "Tools Framework" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/toolframework/iclientenginetools.h"
				"${SRCDIR}/public/toolframework/ienginetool.h"
				"${SRCDIR}/public/toolframework/iserverenginetools.h"
				"${SRCDIR}/public/toolframework/itooldictionary.h"
				"${SRCDIR}/public/toolframework/itoolentity.h"
				"${SRCDIR}/public/toolframework/itoolframework.h"
				"${SRCDIR}/public/toolframework/itoolsystem.h"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/enginetool.cpp>"
				"$<$<NOT:${IS_DEDICATED}>:${ESRCDIR}/toolframework.cpp>"
			#}
		)
	END_SRC( ENGINE_TOOLS_FRAMEWORK_SOURCE_FILES "Tools Framework" )

	set( ENGINE_HEADER_FILES )
	BEGIN_SRC( ENGINE_HEADER_FILES "Header Files" )
		SRC_GRP(
			SOURCES
			#{
				"$<$<OR:${IS_X360},${IS_PS3},${IS_LINUX}>:${SRCDIR}/BinkSDK/bink.h>"
				"${ESRCDIR}/baseclient.h"
				"${ESRCDIR}/baseclientstate.h"
				"${ESRCDIR}/baseserver.h"
				"${ESRCDIR}/bitbuf_errorhandler.h"
				"${ESRCDIR}/blackbox.h"		
				"${SRCDIR}/public/engine/iblackbox.h"		
				"${SRCDIR}/public/bsptreedata.h"
				"${ESRCDIR}/cbenchmark.h"
				"${ESRCDIR}/cdll_engine_int.h"
				"${ESRCDIR}/changeframelist.h"
				"${ESRCDIR}/cheatcodes.h"
				"${ESRCDIR}/checksum_engine.h"
				"${ESRCDIR}/cl_demo.h"
				"${ESRCDIR}/cl_entityreport.h"
				"${ESRCDIR}/cl_ents_parse.h"
				"${ESRCDIR}/cl_localnetworkbackdoor.h"
				"${ESRCDIR}/cl_main.h"
				"${ESRCDIR}/cl_parse_event.h"
				"${ESRCDIR}/cl_pluginhelpers.h"
				"${ESRCDIR}/cl_pred.h"
				"${ESRCDIR}/cl_splitscreen.h"
				"${ESRCDIR}/cl_rcon.h"
				"${ESRCDIR}/cl_steamauth.h"
				"${ESRCDIR}/cl_texturelistpanel.h"
				"${ESRCDIR}/client.h"
				"${SRCDIR}/public/client_render_handle.h"
				"${ESRCDIR}/clientframe.h"
				"${ESRCDIR}/clockdriftmgr.h"
				"${ESRCDIR}/cmd.h"
				"${ESRCDIR}/cmodel_engine.h"
				"${ESRCDIR}/cmodel_private.h"
				"${SRCDIR}/public/collisionutils.h"
				"${ESRCDIR}/common.h"
				"${SRCDIR}/public/mathlib/compressed_light_cube.h"
				"${ESRCDIR}/conprint.h"
				"${ESRCDIR}/console.h"
				"${ESRCDIR}/cvar.h"
				"${ESRCDIR}/debug_leafvis.h"
				"${ESRCDIR}/debugoverlay.h"
				"${ESRCDIR}/decal.h"
				"${ESRCDIR}/decal_clip.h"
				"${ESRCDIR}/decal_private.h"
				"${ESRCDIR}/demo.h"
				"${ESRCDIR}/demofile.h"
				"${ESRCDIR}/demobuffer.h"
				"${ESRCDIR}/devshotgenerator.h"
				"${ESRCDIR}/disp.h"
				"${SRCDIR}/public/disp_common.h"
				"${ESRCDIR}/disp_defs.h"
				"${ESRCDIR}/disp_helpers.h"
				"${SRCDIR}/public/disp_powerinfo.h"
				"${SRCDIR}/public/disp_tesselate.h"
				"${SRCDIR}/public/dispcoll_common.h"
				"${ESRCDIR}/dbginput.h"
				"${ESRCDIR}/dispnode.h"
				"${ESRCDIR}/download.h"
				"${ESRCDIR}/download_internal.h"
				"${ESRCDIR}/downloadlistgenerator.h"
				"${ESRCDIR}/draw.h"
				"${ESRCDIR}/dt.h"
				"${SRCDIR}/public/dt_common.h"
				"${ESRCDIR}/dt_encode.h"
				"${ESRCDIR}/dt_instrumentation.h"
				"${ESRCDIR}/dt_instrumentation_server.h"
				"${ESRCDIR}/dt_localtransfer.h"
				"${SRCDIR}/public/dt_recv.h"
				"${ESRCDIR}/dt_recv_decoder.h"
				"${ESRCDIR}/dt_recv_eng.h"
				"${SRCDIR}/public/dt_send.h"
				"${ESRCDIR}/dt_send_eng.h"
				"${ESRCDIR}/dt_stack.h"
				"${ESRCDIR}/dt_test.h"
				"${SRCDIR}/public/dt_utlvector_common.h"
				"${SRCDIR}/public/engine_hlds_api.h"
				"${ESRCDIR}/enginesingleuserfilter.h"
				"${ESRCDIR}/enginesoundinternal.h"
				"${ESRCDIR}/enginestats.h"
				"${ESRCDIR}/enginetrace.h"
				"${ESRCDIR}/ents_shared.h"
				"${SRCDIR}/public/filesystem.h"
				"${ESRCDIR}/filesystem_engine.h"
				"${ESRCDIR}/filetransfermgr.h"
				"${ESRCDIR}/ipuserfilter.h"
				"${SRCDIR}/public/tier1/fmtstr.h"
				"${ESRCDIR}/framesnapshot.h"
				"${ESRCDIR}/gameeventmanager.h"
				"${ESRCDIR}/gameeventtransmitter.h"
				"${ESRCDIR}/getintersectingsurfaces_struct.h"
				"${ESRCDIR}/gl_cvars.h"
				"${ESRCDIR}/gl_drawlights.h"
				"${ESRCDIR}/gl_lightmap.h"
				"${ESRCDIR}/gl_matsysiface.h"
				"${ESRCDIR}/gl_model.h"
				"${ESRCDIR}/gl_model_private.h"
				"${ESRCDIR}/gl_rmain.h"
				"${ESRCDIR}/gl_rsurf.h"
				"${ESRCDIR}/brushbatchrender.h"
				"${ESRCDIR}/gl_shader.h"
				"${ESRCDIR}/gl_water.h"
				"${ESRCDIR}/hltvclient.h"
				"${ESRCDIR}/hltvclientstate.h"
				"${ESRCDIR}/hltvdemo.h"
				"${ESRCDIR}/hltvserver.h"
				"${ESRCDIR}/hltvtest.h"
				"${ESRCDIR}/host.h"
				"${ESRCDIR}/host_cmd.h"
				"${ESRCDIR}/host_jmp.h"
				"${ESRCDIR}/host_saverestore.h"
				"${ESRCDIR}/csaverestore.h"
				"${ESRCDIR}/host_state.h"
				"${SRCDIR}/public/iclient.h"
				"${SRCDIR}/public/icliententity.h"
				"${ESRCDIR}/icolorcorrectiontools.h"
				"${SRCDIR}/public/materialsystem/idebugtextureinfo.h"
				"${SRCDIR}/public/idedicatedexports.h"
				"${ESRCDIR}/idispinfo.h"
				"${SRCDIR}/public/engine/ienginesound.h"
				"${ESRCDIR}/ienginetoolinternal.h"
				"${SRCDIR}/public/engine/ienginetrace.h"
				"${SRCDIR}/public/ihltvdirector.h"
				"${ESRCDIR}/imagepacker.h"
				"${SRCDIR}/public/inetchannel.h"
				"${SRCDIR}/public/inetmsghandler.h"
				"${SRCDIR}/public/inetwork.h"
				"${SRCDIR}/public/iscratchpad3d.h"
				"${SRCDIR}/public/iserver.h"
				"${SRCDIR}/public/iserverentity.h"
				"${SRCDIR}/public/engine/iserverplugin.h"
				"${SRCDIR}/public/engine/ishadowmgr.h"
				"${SRCDIR}/public/ispatialpartition.h"
				"${ESRCDIR}/ispatialpartitioninternal.h"
				"${SRCDIR}/public/steam/isteamutils.h"
				"${SRCDIR}/public/istudiorender.h"
				"${SRCDIR}/public/ivoicetweak.h"
				"${ESRCDIR}/keys.h"
				"${SRCDIR}/public/tier0/l2cache.h"
				"${ESRCDIR}/l_studio.h"
				"${ESRCDIR}/lightcache.h"
				"${ESRCDIR}/loadscreenupdate.h"
				"${ESRCDIR}/localnetworkbackdoor.h"
				"${ESRCDIR}/logofile_shared.h"
				"${ESRCDIR}/lowpassstream.h"
				"${ESRCDIR}/mapreslistgenerator.h"
				"${ESRCDIR}/master.h"
				"${ESRCDIR}/materialbuckets.h"
				"${ESRCDIR}/materialproxyfactory.h"
				"${ESRCDIR}/mem.h"
				"${ESRCDIR}/mem_fgets.h"
				"${ESRCDIR}/mod_vis.h"
				"${ESRCDIR}/modelloader.h"
				"${SRCDIR}/public/modes.h"
				"${ESRCDIR}/net.h"
				"${ESRCDIR}/netconsole.h"
				"${ESRCDIR}/net_chan.h"
				"${ESRCDIR}/net_support.h"
				"${SRCDIR}/public/engine/inetsupport.h"
				"${ESRCDIR}/net_synctags.h"
				"${ESRCDIR}/networkstringtable.h"
				"${SRCDIR}/public/networkstringtabledefs.h"
				"${ESRCDIR}/networkstringtableitem.h"
				"${ESRCDIR}/networkstringtableserver.h"
				"${SRCDIR}/public/nmatrix.h"
				"${SRCDIR}/public/nvector.h"
				"${SRCDIR}/public/optimize.h"
				"${ESRCDIR}/overlay.h"
				"${ESRCDIR}/packed_entity.h"
				"${ESRCDIR}/pr_edict.h"
				"${ESRCDIR}/precache.h"
				"${ESRCDIR}/profile.h"
				"${ESRCDIR}/profiling.h"
				"${ESRCDIR}/progs.h"
				"${ESRCDIR}/quakedef.h"
				"${ESRCDIR}/r_areaportal.h"
				"${ESRCDIR}/r_decal.h"
				"${ESRCDIR}/r_efxextern.h"
				"${ESRCDIR}/r_local.h"
				"${ESRCDIR}/randomnormals.h"
				"${ESRCDIR}/render.h"
				"${ESRCDIR}/replay.h"
				"${ESRCDIR}/replayclient.h"
				"${ESRCDIR}/replayhistorymanager.h"
				"${ESRCDIR}/replaydemo.h"
				"${ESRCDIR}/replayserver.h"
				"${SRCDIR}/public/savegame_version.h"
				"${ESRCDIR}/saverestore_filesystem.h"
				"${ESRCDIR}/saverestore_filesystem_passthrough.h"
				"${ESRCDIR}/sbar.h"
				"${SRCDIR}/public/scratchpad3d.h"
				"${ESRCDIR}/screen.h"
				"${ESRCDIR}/server.h"
				"${ESRCDIR}/shadowmgr.h"
				"${ESRCDIR}/singleplayersharedmemory.h"
				"${ESRCDIR}/audio/private/snd_mp3_source.h"
				"${ESRCDIR}/audio/private/snd_wave_data.h"
				"${SRCDIR}/public/engine/sndinfo.h"
				"${SRCDIR}/public/soundinfo.h"
				"${ESRCDIR}/staticpropmgr.h"
				"${SRCDIR}/public/steam/steam_api.h"
				"${SRCDIR}/public/steam/steam_gameserver.h"
				"${SRCDIR}/public/steam/steamtypes.h"
				"${ESRCDIR}/studio_internal.h"
				"${ESRCDIR}/surfacehandle.h"
				"${SRCDIR}/public/surfinfo.h"
				"${ESRCDIR}/sv_client.h"
				"${ESRCDIR}/sv_filter.h"
				"${ESRCDIR}/sv_ipratelimit.h"
				"${ESRCDIR}/sv_log.h"
				"${ESRCDIR}/sv_logofile.h"
				"${ESRCDIR}/sv_main.h"
				"${ESRCDIR}/sv_packedentities.h"
				"${ESRCDIR}/sv_plugin.h"
				"${ESRCDIR}/sv_precache.h"
				"${ESRCDIR}/sv_rcon.h"
				"${ESRCDIR}/sv_remoteaccess.h"
				"${ESRCDIR}/sv_steamauth.h"
				"${ESRCDIR}/sv_uploaddata.h"
				"${ESRCDIR}/sv_uploadgamestats.h"
				"${ESRCDIR}/sv_user.h"
				"${ESRCDIR}/sys.h"
				"${ESRCDIR}/sys_dll.h"
				"${ESRCDIR}/sysexternal.h"
				"${ESRCDIR}/testscriptmgr.h"
				"${SRCDIR}/public/texture_group_names.h"
				"${ESRCDIR}/tmessage.h"
				"${SRCDIR}/public/trace.h"
				"${ESRCDIR}/traceinit.h"
				"${SRCDIR}/public/tier1/utlfixedmemory.h"
				"${SRCDIR}/public/tier1/utlsymbol.h"
				"${ESRCDIR}/vengineserver_impl.h"
				"${ESRCDIR}/vgui_basepanel.h"
				"${ESRCDIR}/vgui_debugsystempanel.h"
				"${ESRCDIR}/vgui_drawtreepanel.h"
				"${ESRCDIR}/vgui_helpers.h"
				"${ESRCDIR}/view.h"
				"${ESRCDIR}/vprof_engine.h"
				"${ESRCDIR}/vprof_record.h"
				"${ESRCDIR}/world.h"
				"${ESRCDIR}/zone.h"
				"${ESRCDIR}/baseautocompletefilelist.h"
				"${ESRCDIR}/dt_common_eng.h"
				"${ESRCDIR}/enginebugreporter.h"
				"${ESRCDIR}/engineperftools.h"
				"${ESRCDIR}/host_phonehome.h"
				"${SRCDIR}/public/mathlib/icekey.h"
				"${ESRCDIR}/iocclusionsystem.h"
				"${ESRCDIR}/ithread.h"
				"${ESRCDIR}/modelinfo.h"
				"${SRCDIR}/public/mathlib/polyhedron.h"
				"${ESRCDIR}/sys_mainwind.h"
				"${ESRCDIR}/cl_demoaction.h"
				"${ESRCDIR}/cl_demoaction_types.h"
				"${ESRCDIR}/cl_demoactioneditors.h"
				"${ESRCDIR}/cl_demoactionmanager.h"
				"${ESRCDIR}/cl_demoeditorpanel.h"
				"${ESRCDIR}/cl_demosmootherpanel.h"
				"${ESRCDIR}/cl_demosmoothing.h"
				"${ESRCDIR}/cl_demouipanel.h"
				"${ESRCDIR}/cl_foguipanel.h"
				"${ESRCDIR}/cl_txviewpanel.h"
				"${SRCDIR}/engine/paint.h"
			#}
		)
	END_SRC( ENGINE_HEADER_FILES "Header Files" )

	BEGIN_SRC( ENGINE_HEADER_FILES "Common Headers" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/common/bugreporter/bugreporter.h"
				"${SRCDIR}/common/cserserverprotocol_engine.h"
				"${SRCDIR}/common/gameui/igameui.h"
				"${SRCDIR}/common/ivguimodule.h"
				"${SRCDIR}/common/ivprofexport.h"
				"${SRCDIR}/common/qlimits.h"
				"${SRCDIR}/common/steam.h"
				"${SRCDIR}/common/steamcommon.h"
				"${SRCDIR}/common/steamuseridvalidation.h"
				"${SRCDIR}/common/engine_launcher_api.h"
				"${SRCDIR}/common/findsteamservers.h"
				"${SRCDIR}/common/igameserverdata.h"
				"${SRCDIR}/common/netmessages.h"
				"${SRCDIR}/common/protocol.h"
				"${SRCDIR}/common/steamwriteminidump.h"
				"${SRCDIR}/common/userid.h"
				"${SRCDIR}/common/proto_oob.h"
				"${SRCDIR}/common/gameui/igameconsole.h"
				"${SRCDIR}/common/configmanager.h"
			#}
		)
	END_SRC( ENGINE_HEADER_FILES "Common Headers" )

	BEGIN_SRC( ENGINE_HEADER_FILES "Public Headers" )
		SRC_GRP(
			SOURCES
			#{
				"${SRCDIR}/public/vgui_controls/analogbar.h"
				"${SRCDIR}/public/vgui_controls/animationcontroller.h"
				"${SRCDIR}/public/mathlib/anorms.h"
				"${SRCDIR}/public/basehandle.h"
				"${SRCDIR}/public/tier0/basetypes.h"
				"${SRCDIR}/public/tier1/bitbuf.h"
				"${SRCDIR}/public/bitvec.h"
				"${SRCDIR}/public/blockingudpsocket.h"
				"${SRCDIR}/public/bspfile.h"
				"${SRCDIR}/public/bspflags.h"
				"${SRCDIR}/public/builddisp.h"
				"${SRCDIR}/public/vgui_controls/buildgroup.h"
				"${SRCDIR}/public/mathlib/bumpvects.h"
				"${SRCDIR}/public/vgui_controls/button.h"
				"${SRCDIR}/public/cdll_int.h"
				"${SRCDIR}/public/tier1/characterset.h"
				"${SRCDIR}/public/vgui_controls/checkbutton.h"
				"${SRCDIR}/public/tier1/checksum_crc.h"
				"${SRCDIR}/public/tier1/checksum_md5.h"
				"${SRCDIR}/public/client_class.h"
				"${SRCDIR}/public/client_textmessage.h"
				"${SRCDIR}/public/clientstats.h"
				"${SRCDIR}/public/cmodel.h"
				"${SRCDIR}/public/color.h"
				"${SRCDIR}/public/vgui_controls/combobox.h"
				"${SRCDIR}/public/tier0/commonmacros.h"
				"${SRCDIR}/public/mathlib/compressed_vector.h"
				"${SRCDIR}/public/con_nprint.h"
				"${SRCDIR}/public/const.h"
				"${SRCDIR}/public/vgui_controls/controls.h"
				"${SRCDIR}/public/tier1/convar.h"
				"${SRCDIR}/public/coordsize.h"
				"${SRCDIR}/public/crtmemdebug.h"
				"${SRCDIR}/public/vgui/cursor.h"
				"${SRCDIR}/public/vgui/dar.h"
				"${SRCDIR}/public/datamap.h"
				"${SRCDIR}/public/tier0/dbg.h"
				"${SRCDIR}/dx9sdk/include/dinput.h"
				"${SRCDIR}/public/disp_vertindex.h"
				"${SRCDIR}/public/dlight.h"
				"${SRCDIR}/public/dt_utlvector_recv.h"
				"${SRCDIR}/public/dt_utlvector_send.h"
				"${SRCDIR}/public/edict.h"
				"${SRCDIR}/public/vgui_controls/editablepanel.h"
				"${SRCDIR}/public/editor_sendcommand.h"
				"${SRCDIR}/public/eiface.h"
				"${SRCDIR}/public/event_flags.h"
				"${ESRCDIR}/event_system.h"
				"${SRCDIR}/public/tier0/fasttimer.h"
				"${SRCDIR}/public/vgui_controls/fileopendialog.h"
				"${SRCDIR}/public/filesystem_helpers.h"
				"${SRCDIR}/public/vgui_controls/focusnavgroup.h"
				"${SRCDIR}/public/vgui_controls/frame.h"
				"${SRCDIR}/public/gamebspfile.h"
				"${SRCDIR}/public/gametrace.h"
				"${SRCDIR}/game/gameui/gameui_interface.h"
				"${SRCDIR}/public/globalvars_base.h"
				"${SRCDIR}/public/appframework/iappsystem.h"
				"${SRCDIR}/public/ibsppack.h"
				"${SRCDIR}/public/icliententitylist.h"
				"${SRCDIR}/public/engine/iclientleafsystem.h"
				"${SRCDIR}/public/iclientnetworkable.h"
				"${SRCDIR}/public/vgui/iclientpanel.h"
				"${SRCDIR}/public/iclientrenderable.h"
				"${SRCDIR}/public/iclientthinkable.h"
				"${SRCDIR}/public/iclientunknown.h"
				"${SRCDIR}/public/engine/icollideable.h"
				"${SRCDIR}/public/tier0/icommandline.h"
				"${SRCDIR}/public/icvar.h"
				"${SRCDIR}/public/iefx.h"
				"${ESRCDIR}/iengine.h"
				"${SRCDIR}/public/ienginevgui.h"
				"${ESRCDIR}/igame.h"
				"${SRCDIR}/public/igameevents.h"
				"${SRCDIR}/public/igameuifuncs.h"
				"${SRCDIR}/public/ihandleentity.h"
				"${SRCDIR}/public/ihltv.h"
				"${SRCDIR}/public/vgui/ihtml.h"
				"${SRCDIR}/public/vgui/iimage.h"
				"${SRCDIR}/public/vgui/iinput.h"
				"${SRCDIR}/public/vstdlib/ikeyvaluessystem.h"
				"${SRCDIR}/public/vgui/ilocalize.h"
				"${SRCDIR}/public/vgui_controls/image.h"
				"${SRCDIR}/public/vgui_controls/imagelist.h"
				"${SRCDIR}/public/materialsystem/imaterial.h"
				"${SRCDIR}/public/materialsystem/imaterialproxy.h"
				"${SRCDIR}/public/materialsystem/imaterialproxyfactory.h"
				"${SRCDIR}/public/materialsystem/imaterialsystem.h"
				"${SRCDIR}/public/materialsystem/imaterialsystemhardwareconfig.h"
				"${SRCDIR}/public/materialsystem/imaterialvar.h"
				"${SRCDIR}/public/vguimatsurface/imatsystemsurface.h"
				"${SRCDIR}/public/materialsystem/imesh.h"
				"${SRCDIR}/public/inetchannelinfo.h"
				"${SRCDIR}/public/inetmessage.h"
				"${SRCDIR}/public/tier1/interface.h"
				"${SRCDIR}/public/vgui/ipanel.h"
				"${SRCDIR}/public/iprediction.h"
				"${SRCDIR}/public/irecipientfilter.h"
				"${SRCDIR}/public/iregistry.h"
				"${SRCDIR}/public/ireplay.h"
				"${SRCDIR}/public/ireplaydirector.h"
				"${SRCDIR}/public/engine/ireplayhistorymanager.h"
				"${SRCDIR}/public/isaverestore.h"
				"${SRCDIR}/public/vgui/ischeme.h"
				"${SRCDIR}/public/iservernetworkable.h"
				"${SRCDIR}/public/iserverunknown.h"
				"${SRCDIR}/public/engine/istaticpropmgr.h"
				"${SRCDIR}/public/steam/isteamclient.h"
				"${SRCDIR}/public/steam/isteamgameserver.h"
				"${SRCDIR}/public/steam/isteamuser.h"
				"${SRCDIR}/public/steam/isteamuserstats.h"
				"${SRCDIR}/public/steam/isteamfriends.h"
				"${SRCDIR}/public/steam/isteammatchmaking.h"
				"${SRCDIR}/public/steam/isteamnetworking.h"
				"${SRCDIR}/public/steam/isteamremotestorage.h"
				"${SRCDIR}/public/steam/matchmakingtypes.h"
				"${SRCDIR}/public/vgui/isurface.h"
				"${SRCDIR}/public/vgui/isystem.h"
				"${SRCDIR}/public/materialsystem/itexture.h"
				"${SRCDIR}/public/vaudio/ivaudio.h"
				"${SRCDIR}/public/engine/ivdebugoverlay.h"
				"${SRCDIR}/public/vgui/ivgui.h"
				"${ESRCDIR}/ivideomode.h"
				"${SRCDIR}/public/engine/ivmodelinfo.h"
				"${SRCDIR}/public/engine/ivmodelrender.h"
				"${SRCDIR}/public/ivoiceserver.h"
				"${SRCDIR}/public/ivrenderview.h"
				"${SRCDIR}/public/ivtex.h"
				"$<${IS_X360}:${SRCDIR}/public/ixboxsystem.h>"
				"${SRCDIR}/public/jpeglib/jconfig.h"
				"${SRCDIR}/public/jpeglib/jmorecfg.h"
				"${SRCDIR}/public/jpeglib/jpeglib.h"
				"${SRCDIR}/public/vgui/keycode.h"
				"${SRCDIR}/public/tier1/keyvalues.h"
				"${SRCDIR}/public/vgui_controls/label.h"
				"${SRCDIR}/public/vgui_controls/listpanel.h"
				"${SRCDIR}/public/lumpfiles.h"
				"${SRCDIR}/public/materialsystem/materialsystem_config.h"
				"${SRCDIR}/public/mathlib/mathlib.h"
				"${SRCDIR}/public/measure_section.h"
				"${SRCDIR}/public/tier0/mem.h"
				"${SRCDIR}/public/tier0/memalloc.h"
				"${SRCDIR}/public/tier0/memdbgoff.h"
				"${SRCDIR}/public/tier0/memdbgon.h"
				"${SRCDIR}/public/tier1/mempool.h"
				"${SRCDIR}/public/tier1/memstack.h"
				"${SRCDIR}/public/vgui_controls/menu.h"
				"${SRCDIR}/public/vgui_controls/menubutton.h"
				"${SRCDIR}/public/vgui_controls/menuitem.h"
				"${SRCDIR}/public/vgui_controls/messagemap.h"
				"${SRCDIR}/public/model_types.h"
				"${SRCDIR}/public/vgui/mousecode.h"
				"${SRCDIR}/public/mouthinfo.h"
				"${SRCDIR}/public/tier1/netadr.h"
				"${ESRCDIR}/networkstringtableclient.h"
				"${SRCDIR}/public/networkvar.h"
				"${SRCDIR}/public/overlaytext.h"
				"${SRCDIR}/public/vgui_controls/panel.h"
				"${SRCDIR}/public/vgui_controls/panelanimationvar.h"
				"${SRCDIR}/public/vgui_controls/phandle.h"
				"${SRCDIR}/public/phyfile.h"
				"${SRCDIR}/public/tier0/platform.h"
				"${SRCDIR}/public/playerstate.h"
				"${SRCDIR}/public/vgui_controls/progressbar.h"
				"${SRCDIR}/public/vgui_controls/propertydialog.h"
				"${SRCDIR}/public/vgui_controls/propertypage.h"
				"${SRCDIR}/public/vgui_controls/propertysheet.h"
				"${SRCDIR}/public/r_efx.h"
				"${SRCDIR}/public/vstdlib/random.h"
				"${SRCDIR}/public/saverestoretypes.h"
				"${SRCDIR}/public/vgui_controls/scrollbar.h"
				"${SRCDIR}/public/sentence.h"
				"${SRCDIR}/public/server_class.h"
				"${SRCDIR}/public/shake.h"
				"${SRCDIR}/public/vgui_controls/slider.h"
				"${SRCDIR}/public/tier1/smartptr.h"
				"${SRCDIR}/public/smooth_average.h"
				"${SRCDIR}/public/soundchars.h"
				"${SRCDIR}/public/soundflags.h"
				"${SRCDIR}/public/stdstring.h"
				"${SRCDIR}/public/steam/steamclientpublic.h"
				"${SRCDIR}/public/string_t.h"
				"${SRCDIR}/public/tier1/strtools.h"
				"${SRCDIR}/public/studio.h"
				"${SRCDIR}/public/vgui_controls/textentry.h"
				"${SRCDIR}/public/vgui_controls/textimage.h"
				"${SRCDIR}/public/vgui_controls/togglebutton.h"
				"${SRCDIR}/public/vgui_controls/tooltip.h"
				"${SRCDIR}/public/vgui_controls/treeview.h"
				"${SRCDIR}/public/vgui_controls/treeviewlistcontrol.h"
				"${SRCDIR}/public/unicode/unicode.h"
				"${SRCDIR}/public/tier1/utlbidirectionalset.h"
				"${SRCDIR}/public/tier1/utlbuffer.h"
				"${SRCDIR}/public/utlcachedfiledata.h"
				"${SRCDIR}/public/tier1/utldict.h"
				"${SRCDIR}/public/tier1/utlhash.h"
				"${SRCDIR}/public/tier1/utllinkedlist.h"
				"${SRCDIR}/public/tier1/utlmemory.h"
				"${SRCDIR}/public/tier1/utlmultilist.h"
				"${SRCDIR}/public/tier1/utlrbtree.h"
				"${SRCDIR}/public/tier1/utlsortvector.h"
				"${SRCDIR}/public/tier1/utlvector.h"
				"${SRCDIR}/public/vallocator.h"
				"${SRCDIR}/public/vcollide.h"
				"${SRCDIR}/public/vcollide_parse.h"
				"${SRCDIR}/public/mathlib/vector.h"
				"${SRCDIR}/public/mathlib/vector2d.h"
				"${SRCDIR}/public/mathlib/vector4d.h"
				"${SRCDIR}/public/vgui/vgui.h"
				"${SRCDIR}/public/view_shared.h"
				"${SRCDIR}/public/mathlib/vmatrix.h"
				"${ESRCDIR}/vmodes.h"
				"${SRCDIR}/public/vphysics_interface.h"
				"${SRCDIR}/public/mathlib/vplane.h"
				"${SRCDIR}/public/tier0/vprof.h"
				"${SRCDIR}/public/vstdlib/vstdlib.h"
				"${SRCDIR}/public/vtf/vtf.h"
				"${SRCDIR}/public/worldsize.h"
				"${SRCDIR}/public/zip/xzip.h"
				"${SRCDIR}/public/zip_uncompressed.h"
				"${SRCDIR}/public/xwvfile.h"
			#}
		)
	END_SRC( ENGINE_HEADER_FILES "Public Headers" )

	target_sources(
		${target} PRIVATE

		${ENGINE_CLIENT_SOURCE_FILES}
		${ENGINE_SERVER_SOURCE_FILES}
		${ENGINE_SOURCE_FILES}
		${ENGINE_AUDIO_SOURCE_FILES}
		$<$<NOT:${IS_DEDICATED}>:${ENGINE_VGUI_PANELS_SOURCE_FILES}>
		${ENGINE_TOOLS_FRAMEWORK_SOURCE_FILES}
		${ENGINE_HEADER_FILES}
	)

	# TODO
	#target_precompile_headers(
	#	${target}
	#	PRIVATE "${ESRCDIR}/client_pch.h"
	#	PRIVATE "${ESRCDIR}/render_pch.h"
	#	PRIVATE "${ESRCDIR}/server_pch.h"
	#	PRIVATE "${ESRCDIR}/audio/private/audio_pch.h"
	#)

	target_include_directories(
		${target} PRIVATE

		${ENGINE_INCLUDES}
	)

	target_compile_definitions(
		${target} PRIVATE

		${ENGINE_DEFINES}
	)

	target_link_directories(
		${target} PRIVATE

		$<${IS_LINUX}:/usr/lib32;/usr/lib>
	)

	target_link_libraries(
		${target} PRIVATE

		$<${IS_PS3}:net_stub;netctl_stub;audio_stub;voice_stub;mic_stub;spurs_jq_stub;sysutil_userinfo_stub;sysutil_savedata_stub;msmp3dec_ppu;../ps3sdk/mp3declib/DirectSpuLinkLibrary/Ppu/Mp3DecLibPpu.a>

		$<${IS_WINDOWS}:dinput8;winmm;wsock32;ws2_32;wininet;vfw32;Rpcrt4;Iphlpapi>

		#$<${IS_OSX}:${CARBON_LIBRARY};${APPKIT_LIBRARY};${OPENAL_LIBRARY};${COREAUDIO_LIBRARY};${AUDIOTOOLBOX_LIBRARY};${SYSTEMCONFIGURATION_LIBRARY};${QUICKTIME_LIBRARY};${AUDIOUNIT_LIBRARY}>
		$<${IS_OSX}:${CARBON_LIBRARY};${APPKIT_LIBRARY};${OPENAL_LIBRARY};${COREAUDIO_LIBRARY};${AUDIOTOOLBOX_LIBRARY};${SYSTEMCONFIGURATION_LIBRARY};${AUDIOUNIT_LIBRARY}>
		$<${IS_OSX}:iconv>

		$<$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>:rt;openal>

		# Debug Libs - DON'T PUT RELEASE LIBS HERE!
		$<$<AND:$<CONFIG:Debug>,${IS_X360}>:xonlined;xaudiod2;Xhvd2;xmpd;xmcored;xmahald;xpartyd>

		# Release Libs - DON'T PUT DEBUG LIBS HERE!
		$<$<AND:$<CONFIG:Release>,${IS_X360}>:xonline;xaudio2;Xhv2;xmp;xmcore;xmahal;xparty>

		#steam_api

		appframework
		bitmap
		dmxloader
		mathlib
		$<$<NOT:${IS_DEDICATED}>:matsys_controls>
		tier2
		tier3
		$<$<OR:${IS_WINDOWS},${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:videocfg>
		vtf
		$<$<NOT:${IS_DEDICATED}>:vgui_controls>
		bzip2
		$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:jpeglib>

		$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/lib/dsound.lib>
		$<${IS_WINDOWS}:${SRCDIR}/dx9sdk/lib/dxguid.lib>
		$<${IS_WINDOWS}:binkw32>
		$<${IS_X360}:binkxenon>
		$<${IS_PS3}:binkps3>
		$<${IS_LINUX}:binklnx>

		$<$<OR:${IS_OSX},$<AND:${IS_LINUX},$<NOT:${IS_DEDICATED}>>>:${CURL_LIBRARIES}> # SanyaSho: Use system CURL
	)

	target_use_steamapi( ${target} )
	if( ${USE_SDL} )
		target_use_sdl2( ${target} )
	endif()

endfunction()
