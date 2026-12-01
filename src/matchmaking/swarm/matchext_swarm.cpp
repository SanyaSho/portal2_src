//===== Copyright © 1996-2009, Valve Corporation, All rights reserved. ======//
//
// Purpose: 
//
//===========================================================================//

#include "matchext_swarm.h"
//#include "swarm.spa.h"

#include "utlvector.h"
#include "utlstringmap.h"
#include "fmtstr.h"
#include "filesystem.h"

#include "missionchooser/iasw_mission_chooser_source.h"

// memdbgon must be the last include file in a .cpp file!!!
#include "tier0/memdbgon.h"


CMatchExtSwarm::CMatchExtSwarm()
{
	m_pKeyValues = NULL;
}

CMatchExtSwarm::~CMatchExtSwarm()
{
	if ( m_pKeyValues )
	{
		m_pKeyValues->deleteThis();
		m_pKeyValues = NULL;
	}
}

static CMatchExtSwarm g_MatchExtSwarm;
CMatchExtSwarm *g_pMatchExtSwarm = &g_MatchExtSwarm;
EXPOSE_SINGLE_INTERFACE_GLOBALVAR( CMatchExtSwarm, IMatchExtSwarm,
								   IMATCHEXT_SWARM_INTERFACE, g_MatchExtSwarm );


//
// Implementation
//

void CMatchExtSwarm::Initialize()
{
	MEM_ALLOC_CREDIT();

	if ( m_pKeyValues )
	{
		m_pKeyValues->deleteThis();
		m_pKeyValues = NULL;
	}

	m_mapFilesLoaded.Purge();
	m_mapMissionsLoaded.Purge();

	m_pKeyValues = KeyValues::FromString(
		"AlienSwarm",
		" GameModes { "
			" campaign { } "
			" single_mission { } "
		" } "
		" Missions { "
			// read from mission files
		" } "
		);
}

void CMatchExtSwarm::DebugPrint()
{
	KeyValuesDumpAsDevMsg( m_pKeyValues, 1, 0 );
}

//--------------------------------------------------------------------------------------------------------
CON_COMMAND( mission_reload, "Reload mission metadata" )
{
	g_MatchExtSwarm.Initialize();
}

CON_COMMAND_F( mission_debug_print, "Print all mission metadata", FCVAR_DEVELOPMENTONLY )
{
	g_MatchExtSwarm.DebugPrint();
}

KeyValues * CMatchExtSwarm::GetAllMissions()
{
	if ( !m_pKeyValues )
		return NULL;

	return m_pKeyValues->FindKey( "Missions" );
}

// Get server map information for the session settings
KeyValues * CMatchExtSwarm::GetMapInfo( KeyValues *pSettings, KeyValues **ppMissionInfo )
{
	if ( !m_pKeyValues )
		return NULL;

	const char *szMission = pSettings->GetString( "game/mission", NULL );
	if ( !szMission || !szMission[0] )
		return NULL;

	return GetMapInfoByBspName( pSettings, szMission, ppMissionInfo );
}

KeyValues * CMatchExtSwarm::GetMapInfoByBspName( KeyValues *pSettings, char const *szBspMapName, KeyValues **ppMissionInfo )
{
	if ( !m_pKeyValues )
		return NULL;

	Assert( szBspMapName );
	if ( !szBspMapName || !*szBspMapName )
		return NULL;

	if ( IASW_Mission_Chooser *pMissionChooser = g_pMatchExtensions->GetIASW_Mission_Chooser() )
	{
		return pMissionChooser->LocalMissionSource()->GetMissionDetails( szBspMapName );
	}

	return NULL;
}