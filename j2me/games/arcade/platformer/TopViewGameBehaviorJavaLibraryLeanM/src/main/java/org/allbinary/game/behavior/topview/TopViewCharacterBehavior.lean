-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TopViewCharacterBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_terrainEvent_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_direction : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 4)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 5)
    pure JV.null


def m_terrainMove_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_hasSolidBlock_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    let mut l_basicTopViewGeographicMapCellTypeFactory : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_basicTopViewGeographicMapCellTypeFactory := (<- JR.call (<- JR.aget l_geographicMapInterfaceArray l_index) "getGeographicMapCellTypeFactory_0" #[])
            if JR.truth (<- JR.call (<- JR.getField l_basicTopViewGeographicMapCellTypeFactory "BLOCK_CELL_TYPE") "isType_1" #[(<- JR.aget l_geographicMapCellTypeArray l_index)]) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TopViewCharacterBehavior",
    javaName := "org.allbinary.game.behavior.topview.TopViewCharacterBehavior",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("terrainEvent_6", #["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellPosition"], false, m_terrainEvent_6), 
        ("terrainMove_4", #["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], false, m_terrainMove_4), 
        ("hasSolidBlock_2", #["BasicGeographicMapArr", "GeographicMapCellTypeArr"], false, m_hasSolidBlock_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TopViewCharacterBehavior


