#-----------------------------------------------------------------------------
#	hammer_dll
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( HAMMER_DLL_SOURCE_FILES )
BEGIN_SRC( HAMMER_DLL_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"whatsnew.txt"

			#-"${SRCDIR}/public/tier0/memoverride.cpp"
			#"${SRCDIR}/public/tier0/memoverride.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$PreprocessorDefinitions			"$BASE;NO_MEMOVERRIDE_NEW_DELETE;_ALLOW_RUNTIME_LIBRARY_MISMATCH;_ALLOW_ITERATOR_DEBUG_LEVEL_MISMATCH;_ALLOW_MSC_VER_MISMATCH;%(PreprocessorDefinitions)"
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}

			"stdafx.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Create Precompiled Header (/Yc)"
			#		}
			#	}
			#}

			"${SRCDIR}/public/builddisp.cpp"
			"BuildNum.cpp"
			"Camera.cpp"
			"${SRCDIR}/Public/ChunkFile.cpp"
			"${SRCDIR}/Public/CollisionUtils.cpp"
			"${SRCDIR}/common/ConfigManager.cpp"
			"${SRCDIR}/common/SourceAppInfo.cpp"
			"${SRCDIR}/public/disp_common.cpp"
			"${SRCDIR}/public/disp_powerinfo.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"hammer_mathlib.cpp"
			"${SRCDIR}/public/KeyFrame/keyframe.cpp"
			"${SRCDIR}/Public/rope_physics.cpp"
			"SaveInfo.cpp"
			"${SRCDIR}/Public/simple_physics.cpp"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
			"ViewerSettings.cpp"
			"ViewerSettings.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}

			"ActiveItemList.h"
			"${SRCDIR}/public/tier0/afxmem_override.cpp"
			"AnchorMgr.cpp"
			"AnchorMgr.h"
			"Axes2.cpp"
			"Axes2.h"
			"BlockArray.h"
			"BoundBox.cpp"
			"BoundBox.h"
			"Brushops.cpp"
			"BrushOps.h"
			"bsplighting.cpp"
			"bsplighting.h"
			"bsplightingthread.cpp"
			"bsplightingthread.h"
			"${SRCDIR}/public/builddisp.h"
			"Camera.h"
			"ChildFrm.cpp"
			"ChildFrm.h"
			"${SRCDIR}/Public/ChunkFile.h"
			"clipcode.cpp"
			"clipcode.h"
			"Clock.cpp"
			"cmdhandlers.h"
			"cmdsyncmesh.cpp"
			"cmdsyncmesh.h"
			"${SRCDIR}/Public/CollisionUtils.h"
			"ControlBarIDs.h"
			"CreateArch.cpp"
			"CullTreeNode.cpp"
			"CullTreeNode.h"
			"CustomMessages.h"
			"DetailObjects.cpp"
			"DetailObjects.h"
			"${SRCDIR}/public/disp_common.h"
			"DispManager.cpp"
			"DispManager.h"
			"DispMapImageFilter.cpp"
			"DispMapImageFilter.h"
			"DispPaint.cpp"
			"DispPaint.h"
			"DispSew.cpp"
			"DispSew.h"
			"DispShore.cpp"
			"DispShore.h"
			"DispSubdiv.cpp"
			"DispSubdiv.h"
			"DynamicDialogWnd.cpp"
			"DynamicDialogWnd.h"
			"EditGameClass.cpp"
			"EditGameClass.h"
			"EditGameConfigs.cpp"
			"EditGameConfigs.h"
			"EditGroups.h"
			"EntityConnection.cpp"
			"EntityConnection.h"
			"Error3d.h"
			"events.cpp"
			"FaceEdit_DispPage.h"
			"FaceEdit_MaterialPage.h"
			"FaceEditSheet.h"
			"FileChangeWatcher.h"
			"FileChangeWatcher.cpp"
			"FilterControl.h"
			"FilteredComboBox.cpp"
			"gameconfig.cpp"
			"gameconfig.h"
			"gamepalette.cpp"
			"gamepalette.h"
			"Gizmo.cpp"
			"Gizmo.h"
			"GlobalFunctions.h"
			"gridnav.cpp"
			"gridnav.h"
			"hammer.cpp"
			"hammer.h"
			"Hammer.rc"
			"hammer_mathlib.h"
			"HammerScene.cpp"
			"HammerScene.h"
			"HammerVGui.cpp"
			"HammerVGui.h"
			"HelperFactory.cpp"
			"History.cpp"
			"History.h"
			"ibsplighting.h"
			"IconComboBox.cpp"
			"IconComboBox.h"
			"${SRCDIR}/public/interpolatortypes.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}
			"${SRCDIR}/public/ivraddll.h"
			"Keyboard.cpp"
			"Keyboard.h"
			"${SRCDIR}/public/KeyFrame/keyframe.h"
			"ListBoxEx.cpp"
			"ListBoxEx.h"
			"LoadSave_MAP.cpp"
			"LoadSave_RMF.cpp"
			"lpreview_thread.cpp"
			"lprvwindow.cpp"
			"MainFrm.cpp"
			"MainFrm.h"
			"MakePrefabLibrary.cpp"
			"Manifest.cpp"
			"Manifest.h"
			"ManifestDialog.cpp"
			"ManifestDialog.h"
			"MapDefs.h"
			"Mapdoc.cpp"
			"MapErrorsDlg.h"
			"MapInfoDlg.h"
			"MapPath.cpp"
			"MapPath.h"
			"MapView.cpp"
			"MapView.h"
			"MapView2D.cpp"
			"MapView2D.h"
			"mapview2dbase.cpp"
			"mapview2dbase.h"
			"MapView3D.cpp"
			"mapview3d.h"
			"mapviewlogical.cpp"
			"mapviewlogical.h"
			"materialproxyfactory_wc.cpp"
			"materialproxyfactory_wc.h"
			"MDIClientWnd.cpp"
			"MDIClientWnd.h"
			"MessageWnd.cpp"
			"MessageWnd.h"
			"misc.cpp"
			"ModelBrowser.cpp"
			"ModelBrowser.h"
			"particlebrowser.cpp"
			"particlebrowser.h"
			"ModelFactory.h"
			"MyCheckListBox.h"
			"NewDocType.h"
			"NewKeyValue.h"
			"NewVisGroupDlg.h"
			"Noise.cpp"
			"ObjectBar.cpp"
			"ObjectBar.h"
			"ObjectPage.h"
			"ObjectProperties.h"
			"OP_Entity.h"
			"OP_Flags.h"
			"OP_Groups.h"
			"OP_Input.h"
			"OP_Model.h"
			"OP_Output.h"
			"optbuild.h"
			"OPTConfigs.h"
			"OPTGeneral.h"
			"OptionProperties.h"
			"Options.cpp"
			"Options.h"
			"OPTTextures.h"
			"OPTView2D.h"
			"OPTView3D.h"
			"osver.cpp"
			"PakDoc.h"
			"PakFrame.h"
			"PakViewDirec.h"
			"PakViewFiles.h"
			"PopupMenus.h"
			"Prefab3D.cpp"
			"Prefab3d.h"
			"Prefabs.cpp"
			"Prefabs.h"
			"progdlg.h"
			"Render.cpp"
			"Render2D.cpp"
			"Render2D.h"
			"Render3DMS.cpp"
			"Render3DMS.h"
			"RenderUtils.cpp"
			"RenderUtils.h"
			"resource.h"
			"RichEditCtrlEx.cpp"
			"RichEditCtrlEx.h"
			"RunCommands.cpp"
			"RunCommands.h"
			"RunMap.cpp"
			"RunMap.h"
			"SaveInfo.h"
			"ScenePreviewDlg.cpp"
			"ScenePreviewDlg.h"
			"SearchBox.h"
			"Selection.cpp"
			"Shell.h"
			"SoundBrowser.cpp"
			"SoundBrowser.h"
			"soundsystem.cpp"
			"soundsystem.h"
			"Splash.cpp"
			"Splash.h"
			"Sprite.cpp"
			"SSolid.cpp"
			"SSolid.h"
			"StatusBarIDs.h"
			"stdafx.h"
			"${SRCDIR}/utils/common/scriplib.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}
			"tablet.cpp"
			"tablet.h"
			"${SRCDIR}/common/vmfentitysupport.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}
			"${SRCDIR}/common/vmfmeshdatasupport.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}

			"StockSolids.cpp"
			"StockSolids.h"
			"StudioModel.cpp"
			"StudioModel.h"
			"TargetNameCombo.cpp"
			"TargetNameCombo.h"
			"TextureBar.h"
			"TextureBox.cpp"
			"TextureBox.h"
			"texturebrowser.h"
			"TextureConverter.cpp"
			"TextureConverter.h"
			"TextureWindow.cpp"
			"TextureWindow.h"
			"TitleWnd.cpp"
			"TitleWnd.h"
			"TreeList.cpp"
			"TreeList.h"
			"Tooldefs.h"
			"VGuiWnd.cpp"
			"VGuiWnd.h"
			"ViewerSettings.h"
			"VisGroup.cpp"
			"VisGroup.h"
			"wndTex.h"
		#}
		CREATE_PCH
		#{
			"stdafx.cpp"
			"stdafx.h"
			"$(IntDir)/stdafx.pch"
		#}
		NO_PCH
		#{
			"${SRCDIR}/public/builddisp.cpp"
			"BuildNum.cpp"
			"Camera.cpp"
			"${SRCDIR}/Public/ChunkFile.cpp"
			"${SRCDIR}/Public/CollisionUtils.cpp"
			"${SRCDIR}/common/ConfigManager.cpp"
			"${SRCDIR}/common/SourceAppInfo.cpp"
			"${SRCDIR}/public/disp_common.cpp"
			"${SRCDIR}/public/disp_powerinfo.cpp"
			"${SRCDIR}/public/filesystem_helpers.cpp"
			"${SRCDIR}/public/filesystem_init.cpp"
			"hammer_mathlib.cpp"
			"${SRCDIR}/public/KeyFrame/keyframe.cpp"
			"${SRCDIR}/Public/rope_physics.cpp"
			"SaveInfo.cpp"
			"${SRCDIR}/Public/simple_physics.cpp"
			"${SRCDIR}/public/studio.cpp"
			"${SRCDIR}/public/vgui_controls/vgui_controls.cpp"
			"ViewerSettings.cpp"

			"${SRCDIR}/public/interpolatortypes.cpp"

			"${SRCDIR}/utils/common/scriplib.cpp"

			"${SRCDIR}/common/vmfentitysupport.cpp"

			"${SRCDIR}/common/vmfmeshdatasupport.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Map classes"
		SOURCES
		#{
			"MapAlignedBox.cpp"
			"MapAlignedBox.h"
			"MapAnimator.cpp"
			"MapAnimator.h"
			"MapAtom.h"
			"MapAxisHandle.cpp"
			"MapAxisHandle.h"
			"Mapclass.cpp"
			"mapclass.h"
			"mapcylinder.cpp"
			"mapcylinder.h"
			"MapDecal.cpp"
			"MapDecal.h"
			"MapDisp.cpp"
			"MapDisp.h"
			"mapdoc.h"
			"MapEntity.cpp"
			"MapEntity.h"
			"MapFace.cpp"
			"MapFace.h"
			"MapFrustum.cpp"
			"MapFrustum.h"
			"MapGroup.cpp"
			"MapGroup.h"
			"MapHelper.cpp"
			"MapInstance.cpp"
			"MapInstance.h"
			"MapKeyFrame.cpp"
			"MapKeyFrame.h"
			"MapLight.cpp"
			"MapLight.h"
			"MapLightCone.cpp"
			"MapLightCone.h"
			"MapLine.cpp"
			"MapLine.h"
			"MapLineOccluder.cpp"
			"MapLineOccluder.h"
			"MapOccluder.cpp"
			"MapOccluder.h"
			"MapOverlay.cpp"
			"MapOverlay.h"
			"mapoverlaytrans.cpp"
			"mapoverlaytrans.h"
			"mapplayerhullhandle.cpp"
			"mapplayerhullhandle.h"
			"MapPoint.cpp"
			"MapPoint.h"
			"MapPointHandle.cpp"
			"MapPointHandle.h"
			"MapQuadBounds.cpp"
			"MapQuadBounds.h"
			"MapSideList.cpp"
			"MapSideList.h"
			"MapSolid.cpp"
			"MapSolid.h"
			"MapSphere.cpp"
			"MapSphere.h"
			"MapSprite.cpp"
			"MapStudioModel.cpp"
			"MapStudioModel.h"
			"mapsweptplayerhull.cpp"
			"mapsweptplayerhull.h"
			"MapViewer.cpp"
			"MapViewer.h"
			"MapWorld.cpp"
			"MapWorld.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Foundry"
		SOURCES
		#{
			"foundrytool.cpp"
			"foundrytool.h"
			"${SRCDIR}/public/registry.cpp"
			#{
			#	$Configuration
			#	{
			#		$Compiler
			#		{
			#			$Create/UsePrecompiledHeader		"Not Using Precompiled Headers"
			#		}
			#	}
			#}
		#}
		NO_PCH
		#{
			"${SRCDIR}/public/registry.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Tools"
		SOURCES
		#{
			"Box3D.cpp"
			"Box3D.h"
			"Tool3D.cpp"
			"Tool3D.h"
			"ToolAxisHandle.cpp"
			"ToolAxisHandle.h"
			"ToolBase.cpp"
			"ToolBlock.cpp"
			"ToolBlock.h"
			"ToolCamera.cpp"
			"ToolCamera.h"
			"ToolClipper.cpp"
			"ToolClipper.h"
			"ToolCordon.cpp"
			"ToolCordon.h"
			"ToolDecal.cpp"
			"ToolDecal.h"
			"ToolDisplace.cpp"
			"ToolDisplace.h"
			"ToolEntity.cpp"
			"ToolEntity.h"
			"ToolInterface.h"
			"ToolMagnify.cpp"
			"ToolMagnify.h"
			"ToolManager.cpp"
			"ToolManager.h"
			"ToolMaterial.cpp"
			"ToolMaterial.h"
			"ToolMorph.cpp"
			"ToolMorph.h"
			"ToolOverlay.cpp"
			"ToolOverlay.h"
			"ToolPickAngles.cpp"
			"ToolPickAngles.h"
			"ToolPickEntity.cpp"
			"ToolPickEntity.h"
			"ToolPickFace.cpp"
			"ToolPickFace.h"
			"ToolPointHandle.cpp"
			"ToolPointHandle.h"
			"ToolSelection.cpp"
			"ToolSelection.h"
			"ToolSphere.cpp"
			"ToolSphere.h"
			"toolsprinkle.cpp"
			"toolsprinkle.h"
			"toolswepthull.cpp"
			"toolswepthull.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Texture | materials system"
		SOURCES
		#{
			"DummyTexture.cpp"
			"DummyTexture.h"
			"IEditorTexture.h"
			"Material.cpp"
			"Material.h"
			"Texture.cpp"
			"Texture.h"
			"TextureSystem.cpp"
			"WADTexture.cpp"
			"WADTexture.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Shell"
		SOURCES
		#{
			"Shell.cpp"
			"ShellMessageWnd.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Controls"
		SOURCES
		#{
			"AutoSelCombo.cpp"
			"AutoSelCombo.h"
			"AngleBox.cpp"
			"AngleBox.h"
			"cordonlist.cpp"
			"cordonlist.h"
			"grouplist.cpp"
			"grouplist.h"
		#}
	)

	SRC_GRP(
		SUBGROUP "Dialogs"
		SOURCES
		#{
			"ArchDlg.cpp"
			"ArchDlg.h"
			"dialogwithcheckbox.cpp"
			"dialogwithcheckbox.h"
			"DispDlg.cpp"
			"DispDlg.h"
			"dlglistmanage.cpp"
			"dlglistmanage.h"
			"EditGroups.cpp"
			"EditPathDlg.cpp"
			"EditPathDlg.h"
			"EditPathNodeDlg.cpp"
			"EditPathNodeDlg.h"
			"EditPrefabDlg.cpp"
			"EditPrefabDlg.h"
			"EntityHelpDlg.cpp"
			"EntityHelpDlg.h"
			"EntityReportDlg.cpp"
			"EntityReportDlg.h"
			"entitysprinkledlg.cpp"
			"entitysprinkledlg.h"
			"FaceEdit_DispPage.cpp"
			"FaceEdit_MaterialPage.cpp"
			"FaceEditSheet.cpp"
			"FilterControl.cpp"
			"GotoBrushDlg.cpp"
			"GotoBrushDlg.h"
			"hammerbar.cpp"
			"MapAnimationDlg.cpp"
			"MapAnimationDlg.h"
			"MapCheckDlg.cpp"
			"MapCheckDlg.h"
			"MapDiffDlg.cpp"
			"MapDiffDlg.h"
			"MapErrorsDlg.cpp"
			"MapInfoDlg.cpp"
			"materialdlg.cpp"
			"materialdlg.h"
			"NewDocType.cpp"
			"NewKeyValue.cpp"
			"NewVisGroupDlg.cpp"
			"ObjectProperties.cpp"
			"ObjectPage.cpp"
			"OP_Entity.cpp"
			"OP_Flags.cpp"
			"OP_Groups.cpp"
			"OP_Input.cpp"
			"OP_Model.cpp"
			"OP_Output.cpp"
			"OPTBuild.cpp"
			"OPTConfigs.cpp"
			"OPTGeneral.cpp"
			"OptionProperties.cpp"
			"OPTTextures.cpp"
			"OPTView2D.cpp"
			"OPTView3D.cpp"
			"PasteSpecialDlg.cpp"
			"PasteSpecialDlg.h"
			"PrefabsDlg.cpp"
			"PrefabsDlg.h"
			"ProgDlg.cpp"
			"ReplaceTexDlg.cpp"
			"ReplaceTexDlg.h"
			"RunMapCfgDlg.cpp"
			"RunMapCfgDlg.h"
			"RunMapExpertDlg.cpp"
			"RunMapExpertDlg.h"
			"ScaleVerticesDlg.cpp"
			"ScaleVerticesDlg.h"
			"SculptOptions.cpp"
			"SculptOptions.h"
			"SearchReplaceDlg.cpp"
			"SearchReplaceDlg.h"
			"SelectEntityDlg.cpp"
			"SelectEntityDlg.h"
			"SelectModeDlgBar.cpp"
			"StrDlg.cpp"
			"StrDlg.h"
			"syncfiledialog.cpp"
			"syncfiledialog.h"
			"TextureBar.cpp"
			"texturebrowser.cpp"
			"TorusDlg.cpp"
			"torusdlg.h"
			"TransformDlg.cpp"
			"TransformDlg.h"
			"versioncontroldialog.cpp"
			"versioncontroldialog.h"
			"FadeDlg.cpp"
		#}
	)
END_SRC( HAMMER_DLL_SOURCE_FILES "Source Files" )

BEGIN_SRC( HAMMER_DLL_SOURCE_FILES "Resource Files" )
	SRC_GRP(
		SOURCES
		#{
			"res/afx_idi_.ico"
			"res/bitmap1.bmp"
			"res/bmp00001.bmp"
			"res/bmp00002.bmp"
			"res/camera.ico"
			"res/crosshair.cur"
			"res/crosshair.ico"
			"res/cube.bmp"
			"res/cubechec.bmp"
			"res/cur00001.cur"
			"res/cur00002.cur"
			"res/cursor1.cur"
			"res/cursor2.cur"
			"res/cursor3.cur"
			"res/dispedit.bmp"
			"res/entity.cur"
			"res/eyedropper.cur"
			"res/eyedropper.ico"
			"facepaint.cur"
			"res/Forge.ico"
			"res/ForgeDoc.ico"
			"res/forgemap.bmp"
			"res/gizmoaxis.bmp"
			"res/gizmorotate.bmp"
			"res/gizmoscale.bmp"
			"res/gizmotranslate.bmp"
			"res/handclos.cur"
			"res/handcurs.cur"
			"res/ico00001.ico"
			"res/ico00002.ico"
			"res/ico00003.ico"
			"res/ico00004.ico"
			"res/icon1.ico"
			"res/idr_manifest.ico"
			"res/input.ico"
			"res/input_grey.ico"
			"res/inputbad.ico"
			"res/inputbad_grey.ico"
			"res/magnify.cur"
			"res/manifest.bmp"
			"res/manifest2.bmp"
			"res/mapdoc_n.bmp"
			"res/mapedit.bmp"
			"res/mapedit256.bmp"
			"res/mapeditt.bmp"
			"res/mapopera.bmp"
			"res/newsplash.BMP"
			"res/newtoolbar.bmp"
			"res/ouput.ico"
			"res/output_grey.ico"
			"res/outputbad.ico"
			"res/outputbad_grey.ico"
			"res/paktypes.bmp"
			"res/seltools.bmp"
			"res/set_u.bmp"
			"res/smartclick.cur"
			"res/splash7b.BMP"
			"res/texturew.ico"
			"res/Toolbar.bmp"
			"res/toolbar1.bmp"
			"res/treeroot.bmp"
			"res/undoredo.bmp"
			"res/wcsplash.bmp"
		#}
	)
END_SRC( HAMMER_DLL_SOURCE_FILES "Resource Files" )

set( HAMMER_DLL_HEADER_FILES )
BEGIN_SRC( HAMMER_DLL_HEADER_FILES "Common Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/Public/arraystack.h"
			"${SRCDIR}/Public/tier0/basetypes.h"
			"${SRCDIR}/public/bone_setup.h"
			"${SRCDIR}/Public/BSPFILE.H"
			"${SRCDIR}/Public/bspflags.h"
			"BuildNum.h"
			"${SRCDIR}/Public/mathlib/bumpvects.h"
			"${SRCDIR}/Public/cmodel.h"
			"${SRCDIR}/common/ConfigManager.h"
			"${SRCDIR}/Public/const.h"
			"dispview.h"
			"${SRCDIR}/Public/FileSystem.h"
			"FilteredComboBox.h"
			"hammerbar.h"
			"HelperFactory.h"
			"ibsplightingthread.h"
			"${SRCDIR}/public/IHammer.h"
			"${SRCDIR}/public/tier1/interface.h"
			"${SRCDIR}/utils/common/instancing_helper.h"
			"lpreview_thread.h"
			"lprvwindow.h"
			"MapHelper.h"
			"MapSprite.h"
			"${SRCDIR}/Public/mathlib/MATHLIB.H"
			"${SRCDIR}/Public/NTree.h"
			"osver.h"
			"Render.h"
			"Selection.h"
			"SelectModeDlgBar.h"
			"ShellMessageWnd.h"
			"SmoothingGroupMgr.h"
			"Sprite.h"
			"${SRCDIR}/Public/studio.h"
			"subdiv.h"
			"TextureSystem.h"
			"${SRCDIR}/public/tier2/tokenreader.h"
			"${SRCDIR}/public/tier1/utlbuffer.h"
			"${SRCDIR}/public/tier1/utllinkedlist.h"
			"${SRCDIR}/public/tier1/utlmemory.h"
			"${SRCDIR}/public/tier1/utlrbtree.h"
			"${SRCDIR}/public/tier1/utlvector.h"
			"${SRCDIR}/Public/mathlib/vector.h"
			"${SRCDIR}/Public/mathlib/vector2d.h"
			"${SRCDIR}/Public/mathlib/vector4d.h"
			"${SRCDIR}/Public/mathlib/vmatrix.h"
			"${SRCDIR}/Public/mathlib/vplane.h"
			"${SRCDIR}/Public/wadtypes.h"
			"${SRCDIR}/Public/worldsize.h"
		#}
	)
END_SRC( HAMMER_DLL_HEADER_FILES "Common Header Files" )

add_object(
	TARGET hammer_dll
	MODULE
	PROPERTY_FOLDER "Hammer//Shared Libs"
	INSTALL_DEST "${GAMEDIR}/bin/${PLATFORM_SUBDIR}"
	SOURCES ${HAMMER_DLL_SOURCE_FILES} ${HAMMER_DLL_HEADER_FILES}
)

target_use_exceptions_async( hammer_dll )

target_include_directories(
	hammer_dll PRIVATE

	"."
	"${SRCDIR}/common/shaderdll"
	"${SRCDIR}/common/iostream"
	"${SRCDIR}/dx9sdk/include"
	"${SRCDIR}/engine"
	"${SRCDIR}/game/shared"
	"${SRCDIR}/utils/common"
	"${SRCDIR}/public/wintab/include"
)

target_compile_definitions(
	hammer_dll PRIVATE

	# TODO - This should apply only to "${SRCDIR}/public/tier0/memoverride.cpp"
	NO_MEMOVERRIDE_NEW_DELETE;_ALLOW_RUNTIME_LIBRARY_MISMATCH;_ALLOW_ITERATOR_DEBUG_LEVEL_MISMATCH;_ALLOW_MSC_VER_MISMATCH

	VALVE
	PROTECTED_THINGS_DISABLE
	VERSION_SAFE_STEAM_API_INTERFACES
	NO_WARN_MBCS_MFC_DEPRECATION
)

target_link_directories(
	hammer_dll PRIVATE

	"${SRCDIR}/public/wintab/lib/i386"
)

target_link_libraries(
	hammer_dll PRIVATE

	winmm
	rpcrt4
	psapi
	wntab32x

	bitmap
	bonesetup
	choreoobjects
	datamodel
	dme_controls
	dmserializers
	dmxloader
	fgdlib
	fow
	jpeglib
	mathlib
	matsys_controls
	movieobjects
	particles
	raytrace
	Steam
	#steam_api
	tier2
	tier3
	toolutils
	vgui_controls
)

target_use_steamapi( hammer_dll )
