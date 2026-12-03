#=============================================================================
#	client_portal2.cmake
#
#	Project Script
#=============================================================================

include( "${CMAKE_CURRENT_LIST_DIR}/client_base.cmake" )
include( "${CMAKE_CURRENT_LIST_DIR}/client_portal_base.cmake" )
if( ( ${IS_WINDOWS} OR ${IS_OSX} OR ${IS_LINUX} ) AND NOT ${NO_STEAM} )
include( "${CMAKE_CURRENT_LIST_DIR}/client_econ_base.cmake" )
endif()

set( GAMEUI_UISYSTEM2_ENABLED 0 )

set( GENERATED_PROTO_DIR "${CLIENT_BASE_DIR}/portal2/generated_proto" )

set( CLIENT_PORTAL2_SOURCE_FILES )
BEGIN_SRC( CLIENT_PORTAL2_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SHARED_BASE_DIR}/predicted_viewmodel.cpp"
			"${SHARED_BASE_DIR}/predicted_viewmodel.h"
			"${SHARED_BASE_DIR}/cam_thirdperson.cpp"
			"${SHARED_BASE_DIR}/cam_thirdperson.h"

			#-"${SHARED_BASE_DIR}/weapon_parse_default.cpp"
			"${SHARED_BASE_DIR}/portal/portal_weapon_parse.cpp"
			#-"${CLIENT_BASE_DIR}/geiger.cpp"
			#-"${CLIENT_BASE_DIR}/hud_animationinfo.cpp"
			#-"${CLIENT_BASE_DIR}/hud_basetimer.cpp"
			#-"${CLIENT_BASE_DIR}/hud_bitmapnumericdisplay.cpp"
			#-"${CLIENT_BASE_DIR}/hl2/hud_filmdemo.cpp"
			#-"${CLIENT_BASE_DIR}/hl2/hud_hdrdemo.cpp"
			#-"${CLIENT_BASE_DIR}/hud_hintdisplay.cpp"
			#-"${CLIENT_BASE_DIR}/hud_numericdisplay.cpp"
			#-"${CLIENT_BASE_DIR}/hud_vehicle.cpp"
			#-"${CLIENT_BASE_DIR}/c_mod_lesson_stubs.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Workshop"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/ugc_request_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_request_manager.h"
			"${SHARED_BASE_DIR}/ugc_utils.cpp"
			"${SHARED_BASE_DIR}/ugc_utils.h"
			"${SHARED_BASE_DIR}/ugc_file_info_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_file_info_manager.h"
			"${SHARED_BASE_DIR}/ugc_workshop_manager.cpp"
			"${SHARED_BASE_DIR}/ugc_workshop_manager.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal"
		SOURCES
		#{
			"${SHARED_BASE_DIR}/portal/portal_gamerules.cpp"
			"${SHARED_BASE_DIR}/portal/portal_gamerules.h"

			"${SHARED_BASE_DIR}/portal/portal_mp_gamerules.cpp"
			"${SHARED_BASE_DIR}/portal/portal_mp_gamerules.h"
		#}
	)

	if( ( ${IS_WINDOWS} OR ${IS_OSX} OR ${IS_LINUX} ) AND NOT ${NO_STEAM} )
		SRC_GRP(
			SUBGROUP "Portal//Economy"
			SOURCES
			#{
				"${CLIENT_BASE_DIR}/portal2/portal2_econ_ui.cpp"
				"${CLIENT_BASE_DIR}/portal2/portal2_playermodelpanel.cpp"
				"${CLIENT_BASE_DIR}/portal2/portal2_playermodelpanel.h"
				"${CLIENT_BASE_DIR}/portal2/portal2_store_preview_item.cpp"
				"${CLIENT_BASE_DIR}/portal2/portal2_store_preview_item.h"
				"${CLIENT_BASE_DIR}/portal2/portal2_item_selection_panel.cpp"
				"${CLIENT_BASE_DIR}/portal2/portal2_item_selection_panel.h"
				"${SHARED_BASE_DIR}/portal2/portal2_item_inventory.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_inventory.h"
				"${SHARED_BASE_DIR}/portal2/portal2_item_schema.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_schema.h"
				"${SHARED_BASE_DIR}/portal2/portal2_item_system.cpp"
				"${SHARED_BASE_DIR}/portal2/portal2_item_system.h"
				"${SHARED_BASE_DIR}/portal2/portal2_item_constants.h"
			#}
		)
	endif()

	if( ${GAMEUI_UISYSTEM2_ENABLED} )
		SRC_GRP(
			SUBGROUP "Portal//gameui"
			SOURCES
			#{
				"${CLIENT_BASE_DIR}/gameui.cpp"
				"${CLIENT_BASE_DIR}/gameui.h"

				"${CLIENT_BASE_DIR}/gameui/basemodpanel.cpp"
				"${CLIENT_BASE_DIR}/gameui/basemodpanel.h"
				"${CLIENT_BASE_DIR}/gameui/engineinterface.h"
				"${CLIENT_BASE_DIR}/gameui/gameconsole.cpp"
				"${CLIENT_BASE_DIR}/gameui/gameconsole.h"
				"${CLIENT_BASE_DIR}/gameui/gameconsoledialog.cpp"
				"${CLIENT_BASE_DIR}/gameui/gameconsoledialog.h"
				"${CLIENT_BASE_DIR}/gameui/gameui_interface.cpp"
				"${CLIENT_BASE_DIR}/gameui/gameui_interface.h"
				"${CLIENT_BASE_DIR}/gameui/rungameengine.h"
				"${CLIENT_BASE_DIR}/gameui/rungameengine.cpp"
				"${CLIENT_BASE_DIR}/gameui/sys_utils.h"
				"${CLIENT_BASE_DIR}/gameui/sys_utils.cpp"
				"${CLIENT_BASE_DIR}/gameui/uiavatarimage.cpp"
				"${CLIENT_BASE_DIR}/gameui/uiavatarimage.h"
				"${CLIENT_BASE_DIR}/gameui/uigamedata.cpp"
				"${CLIENT_BASE_DIR}/gameui/uigamedata.h"
				"${CLIENT_BASE_DIR}/gameui/uigamedata_invite.cpp"
				"${CLIENT_BASE_DIR}/gameui/uigamedata_storage.cpp"
				"${CLIENT_BASE_DIR}/gameui/vguisystemmoduleloader.cpp"
				"${CLIENT_BASE_DIR}/gameui/vguisystemmoduleloader.h"
			#}
			NO_PCH
			#{
				"${CLIENT_BASE_DIR}/gameui/sys_utils.cpp"
			#}
		)

		SRC_GRP(
			SUBGROUP "Portal//gameui//nuggets"
			SOURCES
			#{
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_application.cpp"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_loadingprogress.cpp"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_matchevents.cpp"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_playermanager.cpp"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_semaphore.cpp"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_sessions.cpp"
			#}
		)

		SRC_GRP(
			SUBGROUP "Portal//gameui//nuggets//system"
			SOURCES
			#{
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_nugget.h"
				"${CLIENT_BASE_DIR}/gameui/nuggets/ui_nugget.cpp"
			#}
		)
	endif()

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//Base GameUI//Headers"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/backgroundmenubutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/basepanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/basesavegamedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/bitmapimagepanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/commandcheckbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/contentcontroldialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamebotpage.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamegameplaypage.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergameserverpage.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/customtabexplanationdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarnegatecheckbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarslider.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartextentry.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartogglecheckbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/engineinterface.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsole.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsoledialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_interface.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_util.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/keytogglecheckbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/labeledcommandcombobox.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingtippanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/modinfo.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/mousemessageforwardingpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/multiplayeradvanceddialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionsdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubaudio.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubdifficulty.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubgame.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubkeyboard.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmouse.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmultiplayer.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubportal.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvideo.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvoice.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/panellistpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/playerlistdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/rungameengine.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/scriptobject.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/sys_utils.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/textentrybox.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/urlbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/vcontrolslistpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/vguisystemmoduleloader.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//Base GameUI"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/backgroundmenubutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/basesavegamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/bitmapimagepanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/commandcheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/contentcontroldialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamebotpage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamegameplaypage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergameserverpage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/customtabexplanationdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarnegatecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarslider.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartextentry.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartogglecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsole.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsoledialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_interface.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_util.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/keytogglecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/labeledcommandcombobox.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingtippanel.cpp"
			"$<$<NOT:${IS_POSIX}>:${CLIENT_BASE_DIR}/portal2/gameui/logofile.cpp>"
			"${CLIENT_BASE_DIR}/portal2/gameui/modinfo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/mousemessageforwardingpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/multiplayeradvanceddialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionsdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubaudio.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubdifficulty.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubgame.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubkeyboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmouse.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmultiplayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubportal.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvideo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvoice.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/panellistpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/playerlistdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/rungameengine.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/scriptobject.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/sys_utils.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/textentrybox.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/urlbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/vcontrolslistpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/vguisystemmoduleloader.cpp"
		#}
		NO_PCH
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/backgroundmenubutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/basesavegamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/bitmapimagepanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/commandcheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/contentcontroldialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamebotpage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergamegameplaypage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/createmultiplayergameserverpage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/customtabexplanationdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarnegatecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvarslider.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartextentry.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/cvartogglecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsole.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameconsoledialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_interface.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/gameui_util.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/keytogglecheckbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/labeledcommandcombobox.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/loadingtippanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/logofile.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/modinfo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/mousemessageforwardingpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/multiplayeradvanceddialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionsdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubaudio.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubdifficulty.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubgame.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubkeyboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmouse.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubmultiplayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubportal.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvideo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/optionssubvoice.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/panellistpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/playerlistdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/rungameengine.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/scriptobject.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/sys_utils.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/textentrybox.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/urlbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/vcontrolslistpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/vguisystemmoduleloader.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//External Stuff"
		SOURCES
		#{
			"${SRCDIR}/common/language.cpp"
		#}
		NO_PCH
		#{
			"${SRCDIR}/common/language.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//Portal2 GameUI//Headers"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/basemodframe.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/basemodpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/basemodui.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/gamemodes.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamcloudsync.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uiavatarimage.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uigamedata.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vachievements.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddonassociation.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddons.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vattractscreen.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaudio.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaudiovideo.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcloud.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptions.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptionsbuttons.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptionssticks.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcustomcampaigns.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloadcampaign.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloads.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdropdownmenu.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vendingsplitscreen.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vflyoutmenu.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfooterpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundgames.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundgroupgames.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundpublicgames.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamelobby.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamelobbychat.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgameoptions.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamesettings.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericconfirmation.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericpanellist.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericwaitscreen.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgetlegacydata.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vhybridbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdialoglistbutton.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamechapterselect.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamedifficultyselect.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamekickplayerlist.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamemainmenu.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vkeyboardmouse.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vleaderboard.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vloadingprogress.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmainmenu.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmultiplayer.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vnewgamedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcoopmode.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vchallengemodedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/voptions.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/voptionscloud.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpasswordentry.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpvplobby.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickjoin.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickjoingroups.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsignindialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vslidercontrol.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vspinnercontrol.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vstartcoopgame.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsingleplayer.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsteamcloudconfirmation.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsteamlinkdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vtransitionscreen.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vvideo.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vvoteoptions.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsaveloadgamedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcommunitymapdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickplay.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vplaytestdemosdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vratemapdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmovieplayer.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/transitionpanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vautosavenotice.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfadeoutstartgame.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vadvancedvideo.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vkeybindings.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsoundtest.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakermenu.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakermychambers.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakerexitconfirmation.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakersavedialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakercompiledialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakerpublishprogress.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakeruilistitem.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vplaytestuploadwait.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalleaderboardhud.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalleaderboard.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcoopexitchoice.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalchallengestatspanel.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vextrasdialog.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfadeouttoeconui.h"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vxboxlive.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//Portal2 GameUI//Win32"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddonassociation.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddons.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcloud.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcustomcampaigns.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloadcampaign.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloads.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgetlegacydata.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vkeyboardmouse.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcommunitymapdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickplay.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vplaytestdemosdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vratemapdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsteamcloudconfirmation.cpp"
		#}
		NO_PCH
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddonassociation.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaddons.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcloud.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcustomcampaigns.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloadcampaign.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdownloads.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgetlegacydata.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vkeyboardmouse.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcommunitymapdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickplay.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vplaytestdemosdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vratemapdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsteamcloudconfirmation.cpp"
		#}
	)

	if( ${IS_PS3} )
		SRC_GRP(
			SUBGROUP "Portal//GameUI - Embedded//Steam Overlay"
			SOURCES
			#{
				"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamoverlay/isteamoverlaymgr.h"
				"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamoverlay/soui_steamoverlaymgr.cpp"
				"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamoverlay/souirender_pch.h"
				"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamoverlay/souirender_pchend.h"
			#}
		)
	endif()

	SRC_GRP(
		SUBGROUP "Portal//GameUI - Embedded//Portal2 GameUI"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/basemodframe.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/basemodpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/gamemodes.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/steamcloudsync.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uiavatarimage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uigamedata.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uigamedata_invite.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/uigamedata_storage.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vachievements.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vattractscreen.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaudio.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vaudiovideo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptions.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptionsbuttons.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcontrolleroptionssticks.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdropdownmenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vendingsplitscreen.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vflyoutmenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfooterpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundgames.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundgroupgames.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfoundpublicgames.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamelobby.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamelobbychat.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgameoptions.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgamesettings.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericconfirmation.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericpanellist.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vgenericwaitscreen.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vhybridbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vdialoglistbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamechapterselect.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamedifficultyselect.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamekickplayerlist.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vingamemainmenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vleaderboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vloadingprogress.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmainmenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmenubackground.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmultiplayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vnewgamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcoopmode.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vchallengemodedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/voptions.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/voptionscloud.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpasswordentry.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpvplobby.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickjoin.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vquickjoingroups.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsignindialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vslidercontrol.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vspinnercontrol.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vstartcoopgame.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsingleplayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsteamlinkdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vtransitionscreen.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vvideo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vvoteoptions.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsaveloadgamedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vmovieplayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/transitionpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vautosavenotice.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfadeoutstartgame.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vadvancedvideo.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vkeybindings.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vsoundtest.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemaker.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakermenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakermychambers.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakerexitconfirmation.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakersavedialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakercompiledialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakerpublishprogress.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vpuzzlemakeruilistitem.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vplaytestuploadwait.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalleaderboardhud.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalleaderboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vcoopexitchoice.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vportalchallengestatspanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vextrasdialog.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vfadeouttoeconui.cpp"
			"${CLIENT_BASE_DIR}/portal2/gameui/portal2/vxboxlive.cpp"
		#}
	)


	SRC_GRP(
		SUBGROUP "Portal//Portal 2"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/c_baseprojectedentity.h"
			"${CLIENT_BASE_DIR}/portal2/c_baseprojectedentity.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_baseprojector.h"
			"${CLIENT_BASE_DIR}/portal2/c_baseprojector.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_projected_entity_ambient_sound_proxy.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_projected_entity_ambient_sound_proxy.h"
			"${CLIENT_BASE_DIR}/portal2/c_prop_weightedcube.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_prop_weightedcube.h"
			"${CLIENT_BASE_DIR}/portal2/c_indicator_panel.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_indicator_panel.h"
			"${CLIENT_BASE_DIR}/portal2/c_info_placement_helper.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_info_placement_helper.h"
			"${CLIENT_BASE_DIR}/portal2/c_item_photo.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_npc_hover_turret.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_npc_personality_core.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_pointsurvey.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_portal_playerlocaldata.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_portal_playerlocaldata.h"
			"${CLIENT_BASE_DIR}/portal2/c_portal2_lesson.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_projectedwallentity.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_projectedwallentity.h"
			"${CLIENT_BASE_DIR}/portal2/c_prop_floor_button.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_prop_linked_portal_door.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_catapult.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_catapult.h"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_tractorbeam.h"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_tractorbeam.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_coop_ping_indicator.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_indicator.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_multiplayerbasicinfo.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_taunt_earned.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_taunt_earned.h"
			"${CLIENT_BASE_DIR}/portal2/hud_viewfinder.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_vs_score_panel.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_challenge_stats_panel.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_puzzlemaker_map_out_of_date.cpp"
			"${CLIENT_BASE_DIR}/portal2/hud_puzzlemaker_saving.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_portal_race_checkpoint.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_portal_pointpush.h"
			"${CLIENT_BASE_DIR}/portal2/c_portal_pointpush.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_env_portal_laser.cpp"
			"$<$<NOT:${CERT}>:${CLIENT_BASE_DIR}/portal2/c_perfmonitor.cpp>"
			"${CLIENT_BASE_DIR}/portal2/radialbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/radialbutton.h"
			"${CLIENT_BASE_DIR}/portal2/c_fizzler_multiorigin_sound_player.h"
			"${CLIENT_BASE_DIR}/portal2/c_fizzler_multiorigin_sound_player.cpp"

			"${SHARED_BASE_DIR}/portal/baseprojectedentity_shared.h"
			"${SHARED_BASE_DIR}/portal/baseprojectedentity_shared.cpp"
			"${SHARED_BASE_DIR}/portal/projectedwallentity_shared.cpp"
			"${SHARED_BASE_DIR}/portal/trigger_tractorbeam_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/portal_grabcontroller_shared.h"
			"${SHARED_BASE_DIR}/portal2/portal_grabcontroller_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/player_pickup.h"
			"${SHARED_BASE_DIR}/portal2/player_pickup.cpp"
			"${SHARED_BASE_DIR}/portal2/portal_pointpush_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/trigger_catapult_shared.cpp"

			"${SHARED_BASE_DIR}/portal2/weapon_item_base_shared.h"
			"${SHARED_BASE_DIR}/portal2/weapon_item_base_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/weapon_promo_items_shared.h"
			"${SHARED_BASE_DIR}/portal2/weapon_promo_items_shared.cpp"

			"${CLIENT_BASE_DIR}/portal2/c_prop_rockettripwire.cpp"
			"${CLIENT_BASE_DIR}/portal2/radialmenu.cpp"
			"${CLIENT_BASE_DIR}/portal2/radialmenu.h"
			"${CLIENT_BASE_DIR}/portal2/radialmenu_taunt.cpp"
			"${CLIENT_BASE_DIR}/portal2/radialmenu_taunt.h"
			"${CLIENT_BASE_DIR}/portal2/polygonbutton.cpp"
			"${CLIENT_BASE_DIR}/portal2/polygonbutton.h"
			"${CLIENT_BASE_DIR}/portal2/c_level_placard_display.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_mp_lobby_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_mp_lobby_screen.h"

			"${CLIENT_BASE_DIR}/portal2/c_fizzler_effects.h"
			"${CLIENT_BASE_DIR}/portal2/c_fizzler_effects.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_prop_tractorbeam.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_hitbox_damaged_entity.h"
			"${CLIENT_BASE_DIR}/portal2/c_hitbox_damaged_entity.cpp"

			"${CLIENT_BASE_DIR}/portal2/c_portal_beam_helper.h"
			"${CLIENT_BASE_DIR}/portal2/c_portal_beam_helper.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_portal_mp_stats.h"
			"${CLIENT_BASE_DIR}/portal2/c_portal_mp_stats.cpp"

			"${CLIENT_BASE_DIR}/portal2/c_info_portal_score.cpp"
			"${SHARED_BASE_DIR}/portal2/vs_game_shared.h"

			"${SHARED_BASE_DIR}/portal2/damage_database.h"
			"${SHARED_BASE_DIR}/portal2/damage_database.cpp"
			"${SHARED_BASE_DIR}/portal2/hitbox_damaged_entity_shared.h"
			"${SHARED_BASE_DIR}/portal2/hitbox_damaged_entity_shared.cpp"

			"${SHARED_BASE_DIR}/portal2/material_index_data_ops_proxy.h"
			"${SHARED_BASE_DIR}/portal2/material_index_data_ops_proxy.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Portal 2//leaderboard"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/portal2_leaderboard.h"
			"${CLIENT_BASE_DIR}/portal2/portal2_leaderboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/portal2_leaderboard_manager.h"
			"${CLIENT_BASE_DIR}/portal2/portal2_leaderboard_manager.cpp"

			"${SHARED_BASE_DIR}/portal2/portal2_leaderboard_bucketizer.h"
			"${SHARED_BASE_DIR}/portal2/portal2_leaderboard_bucketizer.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Portal 2//community"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/c_community_coop.h"
			"${CLIENT_BASE_DIR}/portal2/c_community_coop.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Portal 2//vgui"
		SOURCES
		#{
			"${CLIENT_BASE_DIR}/portal2/vgui/portalclientscoreboard.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/portalclientscoreboard.h"
			"${CLIENT_BASE_DIR}/portal2/vgui/surveypanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/surveypanel.h"
			"${CLIENT_BASE_DIR}/portal2/vgui/splinegraphpanel.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/splinegraphpanel.h"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_indicator_panel.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_level_placard.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_base_progress_screen.h"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_base_progress_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_mp_lobby_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_mp_credits_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_sp_progress_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/vgui_mp_progress_screen.cpp"
			"${CLIENT_BASE_DIR}/portal2/vgui/portal_leaderboard_graph_panel.h"
			"${CLIENT_BASE_DIR}/portal2/vgui/portal_leaderboard_graph_panel.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Paint"
		SOURCES
		#{
			# shared
			"${SHARED_BASE_DIR}/portal/paintable_entity.h"
			"${SHARED_BASE_DIR}/portal/prop_paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/player_pickup_paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/paint_color_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_color_manager.cpp"
			"${SHARED_BASE_DIR}/portal/paint_power_user_interface.h"
			"${SHARED_BASE_DIR}/portal/paint_power_user_interface.cpp"
			"${SHARED_BASE_DIR}/portal/paint_power_user.h"
			"${SHARED_BASE_DIR}/portal/paint_power_info.h"
			"${SHARED_BASE_DIR}/portal/paint_power_info.cpp"
			"${SHARED_BASE_DIR}/portal/stick_partner.h"
			"${SHARED_BASE_DIR}/portal/stick_partner.cpp"
			"${SHARED_BASE_DIR}/portal/paint_blobs_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_blobs_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_stream_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_stream_manager.cpp"
			"${SHARED_BASE_DIR}/portal/paint_sprayer_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_sprayer_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_cleanser_manager.h"
			"${SHARED_BASE_DIR}/portal/paint_cleanser_manager.cpp"
			"${SHARED_BASE_DIR}/portal/weapon_paintgun_shared.h"
			"${SHARED_BASE_DIR}/portal/weapon_paintgun_shared.cpp"
			"${SHARED_BASE_DIR}/portal/paint_stream_shared.h"
			"${SHARED_BASE_DIR}/portal/paint_stream_shared.cpp"
			"${SHARED_BASE_DIR}/portal2/paint_saverestore.h"
			"${SHARED_BASE_DIR}/portal2/paint_saverestore.cpp"

			# client
			"${CLIENT_BASE_DIR}/portal2/c_paint_sprayer.h"
			"${CLIENT_BASE_DIR}/portal2/c_paint_sprayer.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_paint_cleanser.h"
			"${CLIENT_BASE_DIR}/portal2/c_trigger_paint_cleanser.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_weapon_paintgun.h"
			"${CLIENT_BASE_DIR}/portal2/c_weapon_paintgun.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_paint_messages.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_paint_input.h"
			"${CLIENT_BASE_DIR}/portal2/c_paint_input.cpp"
		#	"${CLIENT_BASE_DIR}/portal2/paint_hud_paint_icon.cpp"
		#	"${CLIENT_BASE_DIR}/portal2/paint_hud_paint_gun_powers_indicator.cpp"
		#	"${CLIENT_BASE_DIR}/portal2/paint_hud_paint_indicator.cpp"
		#	"${CLIENT_BASE_DIR}/portal2/paint_hud_swap_guns_indicator.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_prop_paint_bomb.h"
			"${CLIENT_BASE_DIR}/portal2/c_prop_paint_bomb.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_paintblob_render.h"
			"${CLIENT_BASE_DIR}/portal2/c_paintblob_render.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_paintblob.h"
			"${CLIENT_BASE_DIR}/portal2/c_paintblob.cpp"
			"${CLIENT_BASE_DIR}/portal2/c_paint_stream.h"
			"${CLIENT_BASE_DIR}/portal2/c_paint_stream.cpp"
			"${CLIENT_BASE_DIR}/portal2/paint_hud_paint_ammo.cpp"

			"$<${IS_PS3}:${SRCDIR}/common/ps3/vjobutils.cpp>"
		#}
	)

	SRC_GRP(
		SUBGROUP "Portal//Paint//Additional Public Header Files"
		SOURCES
		#{
			"${SRCDIR}/public/meshutils/mesh.h"
		#}
	)
END_SRC( CLIENT_PORTAL2_SOURCE_FILES "Source Files" )

set(
	CLIENT_PORTAL2_EXCLUDE_SOURCES

	"${SHARED_BASE_DIR}/weapon_parse_default.cpp"
	"${CLIENT_BASE_DIR}/geiger.cpp"
	"${CLIENT_BASE_DIR}/hud_animationinfo.cpp"
	"${CLIENT_BASE_DIR}/hud_basetimer.cpp"
	"${CLIENT_BASE_DIR}/hud_bitmapnumericdisplay.cpp"
	"${CLIENT_BASE_DIR}/hl2/hud_filmdemo.cpp"
	"${CLIENT_BASE_DIR}/hl2/hud_hdrdemo.cpp"
	"${CLIENT_BASE_DIR}/hud_hintdisplay.cpp"
	"${CLIENT_BASE_DIR}/hud_numericdisplay.cpp"
	"${CLIENT_BASE_DIR}/hud_vehicle.cpp"
	"${CLIENT_BASE_DIR}/c_mod_lesson_stubs.cpp"
)

add_object(
	TARGET client_portal2
	MODULE
	PROPERTY_FOLDER "Game (Portal 2)"
	INSTALL_OUTNAME "client"
	INSTALL_DEST "${GAMEDIR}/portal2/bin/${PLATFORM_SUBDIR}"
	SOURCES ${CLIENT_PORTAL2_SOURCE_FILES}
)

target_include_directories(
	client_portal2 PRIVATE

	"${CLIENT_BASE_DIR}/hl2"
	"${CLIENT_BASE_DIR}/hl2/elements"
	"${SHARED_BASE_DIR}/hl2"
	"${SHARED_BASE_DIR}/episodic"
	"${SHARED_BASE_DIR}/multiplayer"
	"${SHARED_BASE_DIR}/portal"
	"${CLIENT_BASE_DIR}/portal"
	"${CLIENT_BASE_DIR}/portal2"
	"${SRCDIR}/public/meshutils"
	"${CLIENT_BASE_DIR}/portal2/gameui"
	"${SHARED_BASE_DIR}/portal2"
)

target_compile_definitions(
	client_portal2 PRIVATE

	PORTAL2
	PORTAL
	GAMEUI_EMBEDDED
	GAMEUI_EXPORTS
	VERSION_SAFE_STEAM_API_INTERFACES

	$<$<AND:${IS_WINDOWS},${CEG}>:USE_CEG>

	# The PuzzleMaker is loaded as a DLL during development (on WIN32), but for public builds it is linked as a static LIB:
	# Always link as a static library in this branch
	# $<${IS_WINDOWS}:PUZZLEMAKER_DLL_IMPORT>
	$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:PORTAL2_PUZZLEMAKER>
)

target_link_libraries(
	client_portal2 PRIVATE

	$<${IS_WINDOWS}:Imm32>

	$<${IS_PS3}:spurs_stub;spurs_jq_stub;sysutil_stub;sysutil_game_stub;netctl_stub>

	meshutils
	$<${GAMEUI_UISYSTEM2_ENABLED}:game_controls>
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:jpeglib>
	$<$<OR:${IS_WINDOWS},${IS_POSIX}>:vpklib>
	blobulator
	$<$<AND:${IS_WINDOWS},${CEG}>:fileextd>

	# The PuzzleMaker is loaded as a DLL during development (on WIN32), but for public builds it is linked as a static LIB:
	# $<${IS_WINDOWS}:puzzlemaker_dll>
	$<$<OR:${IS_WINDOWS},${IS_OSX},${IS_LINUX}>:puzzlemaker_lib>
)

target_use_portal_base(
	client_portal2
	CLIENT_PORTAL2_EXCLUDE_SOURCES
)

target_use_econ_base(
	client_portal2
	${GENERATED_PROTO_DIR}
)
