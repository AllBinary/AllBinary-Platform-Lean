-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapCellPositionAreaBase

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GeographicMapCellPositionAreaBase" "NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE" (<- JR.new "GeographicMapCellPositionAreaBase" #[])
    pure JV.null


def m_getNextSurroundingGeographicMapCellPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getOccupyingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getSurroundingGeographicMapCellPositionList_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterface : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapCellPositionAreaBase",
    javaName := "org.allbinary.game.layer.GeographicMapCellPositionAreaBase",
    super := "Object",
    interfaces := #["GeographicMapCellPositionAreaInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE", JV.null)],
    methods := #[
        ("getNextSurroundingGeographicMapCellPosition_0", #[], false, m_getNextSurroundingGeographicMapCellPosition_0), 
        ("getOccupyingGeographicMapCellPositionList_0", #[], false, m_getOccupyingGeographicMapCellPositionList_0), 
        ("getSurroundingGeographicMapCellPositionList_0", #[], false, m_getSurroundingGeographicMapCellPositionList_0), 
        ("update_1", #["BasicGeographicMap"], false, m_update_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapCellPositionAreaBase


