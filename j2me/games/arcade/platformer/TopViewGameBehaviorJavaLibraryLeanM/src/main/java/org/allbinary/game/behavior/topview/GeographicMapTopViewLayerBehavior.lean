-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeographicMapTopViewLayerBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")


def m_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_velocityProperties : JV := (JR.arg jargs 3)
    let mut l_layer : JV := (JR.arg jargs 4)
    return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")


def m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPositionList : JV := (JR.arg jargs 2)
    let mut l_velocityProperties : JV := (JR.arg jargs 3)
    let mut l_layer : JV := (JR.arg jargs 4)
    return (<- JR.getStatic "SimpleGeographicMapCellPositionFactory" "NULL_GEOGRAPHIC_MAP_CELL_POSITION")


def m_gravity_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 3)
    pure JV.null


def m_left_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    pure JV.null


def m_move_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
    let mut l_x : JV := (JR.asI (JR.arg jargs 4))
    let mut l_y : JV := (JR.asI (JR.arg jargs 5))
    return (JV.bool false)


def m_moveAndLand_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_velocityProperties : JV := (JR.arg jargs 3)
    let mut l_layer : JV := (JR.arg jargs 4)
    let mut l_x : JV := (JR.asI (JR.arg jargs 5))
    let mut l_y : JV := (JR.asI (JR.arg jargs 6))
    pure JV.null


def m_right_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_velocityProperties : JV := (JR.arg jargs 2)
    let mut l_layer : JV := (JR.arg jargs 3)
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


def m_isOffMap_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellTypeArray : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen l_geographicMapInterfaceArray))
    let mut l_basicTopViewGeographicMapCellTypeFactory : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_basicTopViewGeographicMapCellTypeFactory := (<- JR.call (<- JR.aget l_geographicMapInterfaceArray l_index) "getGeographicMapCellTypeFactory_0" #[])
            if JR.truth (<- JR.call (<- JR.getField l_basicTopViewGeographicMapCellTypeFactory "OFF_MAP_CELL_TYPE") "isType_1" #[(<- JR.aget l_geographicMapCellTypeArray l_index)]) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGravityActionIndex : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "TopViewGameLayerBehavior" this #[l_maxGravityActionIndex]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GeographicMapTopViewLayerBehavior",
    javaName := "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior",
    super := "TopViewGameLayerBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6), 
        ("getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer"], false, m_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5), 
        ("getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "BasicArrayList", "VelocityProperties", "AllBinaryLayer"], false, m_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5), 
        ("gravity_4", #["VelocityProperties", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], false, m_gravity_4), 
        ("left_4", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], false, m_left_4), 
        ("move_6", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_move_6), 
        ("moveAndLand_7", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer", "int", "int"], false, m_moveAndLand_7), 
        ("right_4", #["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], false, m_right_4), 
        ("hasSolidBlock_2", #["BasicGeographicMapArr", "GeographicMapCellTypeArr"], false, m_hasSolidBlock_2), 
        ("isOffMap_2", #["BasicGeographicMapArr", "GeographicMapCellTypeArr"], false, m_isOffMap_2), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeographicMapTopViewLayerBehavior


