-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NonPlayerTopViewCharacterBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "geographicMapBehavior" (<- JR.new "MultiGeographicMapBehavior" #[])
    JR.setField this "CLIFF" (<- JR.new "BasicTerrainInfo" #[(<- JR.getField (<- JR.callStatic "AngleFactory" "getInstance_0" #[]) "DOWN")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_terrainEvent_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_direction : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 4)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 5)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 6)
    let mut l_maxColumns : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getAllBinaryTiledLayer_0" #[]) "getColumns_0" #[]))
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (JV.int 0)) (do pure (<- JR.lt (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) l_maxColumns))) then
        let mut l_nextTerrainGeographicMapCellPosition : JV := (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")
        let mut l_geographicMapCellPositionFactory : JV := (<- JR.call (<- JR.aget l_geographicMapInterfaceArray (JV.int 0)) "getGeographicMapCellPositionFactory_0" #[])
        if JR.truth (<- JR.eq l_direction (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "LEFT")) then
            l_nextTerrainGeographicMapCellPosition := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.sub (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_geographicMapCellPosition "getRow_0" #[])])
            pure ()
        else
            if JR.truth (<- JR.eq l_direction (<- JR.getField (<- JR.callStatic "DirectionFactory" "getInstance_0" #[]) "RIGHT")) then
                l_nextTerrainGeographicMapCellPosition := (<- JR.call l_geographicMapCellPositionFactory "getAt_2" #[(<- JR.add (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (JV.int 1)), (<- JR.call l_geographicMapCellPosition "getRow_0" #[])])
                pure ()
        let _ := (<- JR.call (<- JR.getField this "geographicMapBehavior") "getCellTypeAt_3" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray, l_nextTerrainGeographicMapCellPosition])
        let mut l_hasSolidBlock : JV := (<- JR.callInherited this "NonPlayerTopViewCharacterBehavior" "hasSolidBlock_2" #[l_geographicMapInterfaceArray, l_geographicMapCellTypeArray])
        if JR.truth (JR.not l_hasSolidBlock) then
            let mut l_terrainEvent : JV := (<- JR.call (<- JR.callStatic "TerrainEventCircularStaticPool" "getInstance_0" #[]) "getNext_1" #[(<- JR.getField this "CLIFF")])
            let _ := (<- JR.call (<- JR.callStatic "TerrainEventHandler" "getInstance_1" #[l_layer]) "fireEvent_1" #[l_terrainEvent])
            pure ()
        pure ()
    pure JV.null


def m_terrainMove_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call l_layer "moveDXY_2" #[l_x, l_y])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TopViewCharacterBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NonPlayerTopViewCharacterBehavior",
    javaName := "org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior",
    super := "TopViewCharacterBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("geographicMapBehavior", JV.null), ("CLIFF", JV.null)],
    statics := #[],
    methods := #[
        ("terrainEvent_7", #["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], false, m_terrainEvent_7), 
        ("terrainMove_4", #["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], false, m_terrainMove_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NonPlayerTopViewCharacterBehavior


