#-----------------------------------------------------------------------------
#	dme_controls
#
#	Project Script
#-----------------------------------------------------------------------------

cmake_minimum_required( VERSION 3.20 FATAL_ERROR )

set( DME_CONTROLS_SOURCE_FILES )
BEGIN_SRC( DME_CONTROLS_SOURCE_FILES "Source Files" )
	SRC_GRP(
		SOURCES
		#{
			"AssetBuilder.cpp"
			"attributeassetpickerpanel.cpp"
			"AttributeBasePickerPanel.cpp"
			"AttributeBoolChoicePanel.cpp"
			"attributebooleanpanel.cpp"
			"AttributeColorPickerPanel.cpp"
			"attributedetailtypepickerpanel.cpp"
			"AttributeElementPanel.cpp"
			"AttributeElementPickerPanel.cpp"
			"AttributeFilePickerPanel.cpp"
			"AttributeIntChoicePanel.cpp"
			"AttributeInterpolatorChoicePanel.cpp"
			"AttributeMDLPickerPanel.cpp"
			"AttributeSequencePickerPanel.cpp"
			"attributeshaderpickerpanel.cpp"
			"attributesheetsequencepickerpanel.cpp"
			"AttributeSoundPickerPanel.cpp"
			"AttributeStringChoicePanel.cpp"
			"attributesurfacepropertypickerpanel.cpp"
			"AttributeTextEntry.cpp"
			"AttributeTextPanel.cpp"
			"AttributeWidgetFactory.cpp"
			"BaseAttributeChoicePanel.cpp"
			"BaseAttributeDoubleChoicePanel.cpp"
			"BaseAttributePanel.cpp"
			"ChannelGraphPanel.cpp"
			"dmecombinationsystemeditorpanel.cpp"
			"dmecontrols.cpp"
			"dmedageditpanel.cpp"
			"dmedagrenderpanel.cpp"
			"dmelogeditpanel.cpp"
			"dmemdlpanel.cpp"
			"dmepanel.cpp"
			"dmepicker.cpp"
			"dmepresetgroupeditorpanel.cpp"
			"DmeSourceDCCFilePanel.cpp"
			"DmeSourceSkinPanel.cpp"
			"ElementPropertiesTree.cpp"
			"FileListManager.cpp"
			"filtercombobox.cpp"
			"particlesystempanel.cpp"
			"particlesystempropertiespanel.cpp"
			"sheeteditorpanel.cpp"
			"soundpicker.cpp"
			"soundrecordpanel.cpp"
			"2DSlider.cpp"
		#}
	)

	SRC_GRP(
		SUBGROUP "Animation Set Editor"
		SOURCES
		#{
			"${SRCDIR}/public/dme_controls/AttributeSlider.h"
			"AttributeSlider.cpp"
			"BaseAnimationSetEditorController.cpp"
			"${SRCDIR}/public/dme_controls/BaseAnimationSetEditorController.h"
			"BaseAnimationSetEditor.cpp"
			"${SRCDIR}/public/dme_controls/BaseAnimationSetEditor.h"
			"BaseAnimSetAttributeSliderPanel.cpp"
			"${SRCDIR}/public/dme_controls/BaseAnimSetAttributeSliderPanel.h"
			"BaseAnimSetControlGroupPanel.cpp"
			"${SRCDIR}/public/dme_controls/BaseAnimSetControlGroupPanel.h"
			"BaseAnimSetPresetFaderPanel.cpp"
			"${SRCDIR}/public/dme_controls/BaseAnimSetPresetFaderPanel.h"
			"presetpicker.cpp"
			"${SRCDIR}/public/dme_controls/presetpicker.h"
			"${SRCDIR}/public/dme_controls/RecordingState.h"
			"${SRCDIR}/public/phonemeconverter.cpp"
		#}
	)
END_SRC( DME_CONTROLS_SOURCE_FILES "Source Files" )

set( DME_CONTROLS_HEADER_FILES )
BEGIN_SRC( DME_CONTROLS_HEADER_FILES "Header Files" )
	SRC_GRP(
		SOURCES
		#{
			"${SRCDIR}/public/dme_controls/AssetBuilder.h"
			"${SRCDIR}/public/dme_controls/attributeassetpickerpanel.h"
			"${SRCDIR}/public/dme_controls/AttributeBasePickerPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeBoolChoicePanel.h"
			"${SRCDIR}/public/dme_controls/attributebooleanpanel.h"
			"${SRCDIR}/public/dme_controls/AttributeColorPickerPanel.h"
			"${SRCDIR}/public/dme_controls/attributedetailtypepickerpanel.h"
			"${SRCDIR}/public/dme_controls/AttributeElementPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeElementPickerPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeFilePickerPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeIntChoicePanel.h"
			"${SRCDIR}/public/dme_controls/AttributeInterpolatorChoicePanel.h"
			"${SRCDIR}/public/dme_controls/AttributeMDLPickerPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeSequencePickerPanel.h"
			"${SRCDIR}/public/dme_controls/attributeshaderpickerpanel.h"
			"${SRCDIR}/public/dme_controls/attributesheetsequencepickerpanel.h"
			"${SRCDIR}/public/dme_controls/AttributeSoundPickerPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeStringChoicePanel.h"
			"${SRCDIR}/public/dme_controls/attributesurfacepropertypickerpanel.h"
			"${SRCDIR}/public/dme_controls/AttributeTextEntry.h"
			"${SRCDIR}/public/dme_controls/AttributeTextPanel.h"
			"${SRCDIR}/public/dme_controls/AttributeWidgetFactory.h"
			"${SRCDIR}/public/dme_controls/BaseAttributeChoicePanel.h"
			"${SRCDIR}/public/dme_controls/BaseAttributeDoubleChoicePanel.h"
			"${SRCDIR}/public/dme_controls/BaseAttributePanel.h"
			"${SRCDIR}/public/dme_controls/ChannelGraphPanel.h"
			"${SRCDIR}/public/dme_controls/dmecombinationsystemeditorpanel.h"
			"${SRCDIR}/public/dme_controls/dmecontrols.h"
			"${SRCDIR}/public/dme_controls/dmecontrols_utils.h"
			"${SRCDIR}/public/dme_controls/dmedageditpanel.h"
			"${SRCDIR}/public/dme_controls/dmedagrenderpanel.h"
			"${SRCDIR}/public/dme_controls/dmemdlpanel.h"
			"${SRCDIR}/public/dme_controls/dmepanel.h"
			"${SRCDIR}/public/dme_controls/dmepicker.h"
			"${SRCDIR}/public/dme_controls/dmepresetgroupeditorpanel.h"
			"${SRCDIR}/public/dme_controls/DmeSourceDCCFilePanel.h"
			"${SRCDIR}/public/dme_controls/DmeSourceSkinPanel.h"
			"${SRCDIR}/public/dme_controls/ElementPropertiesTree.h"
			"${SRCDIR}/public/dme_controls/FileListManager.h"
			"${SRCDIR}/public/dme_controls/filtercombobox.h"
			"${SRCDIR}/public/dme_controls/inotifyui.h"
			"${SRCDIR}/public/dme_controls/particlesystempanel.h"
			"${SRCDIR}/public/dme_controls/particlesystempropertiespanel.h"
			"${SRCDIR}/public/dme_controls/sheeteditorpanel.h"
			"${SRCDIR}/public/dme_controls/soundpicker.h"
			"${SRCDIR}/public/dme_controls/soundrecordpanel.h"
			"${SRCDIR}/public/dme_controls/2DSlider.h"
		#}
	)
END_SRC( DME_CONTROLS_HEADER_FILES "Header Files" )

add_object(
	TARGET dme_controls
	STATIC
	SOURCES ${DME_CONTROLS_SOURCE_FILES} ${DME_CONTROLS_HEADER_FILES}
)

target_compile_definitions(
	dme_controls PRIVATE

	DMECONTROLS_LIB
)
