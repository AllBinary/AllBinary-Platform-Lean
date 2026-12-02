-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseRaceTrackGeographicMap

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRaceTrackInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "raceTrackInfo")


def m_setRaceTrackInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aRaceTrackInfo : JV := (JR.arg jargs 0)
    JR.setField this "raceTrackInfo" l_aRaceTrackInfo
    pure JV.null


def m_setMiniBasicGeographicMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_miniBasicGeographicMap : JV := (JR.arg jargs 0)
    JR.setField this "miniGeographicMap" l_miniBasicGeographicMap
    pure JV.null


def m_getMiniBasicGeographicMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "miniGeographicMap")


def m_getRaceTrackData_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "raceTrackData")


def m_setRaceTrackData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    JR.setField this "raceTrackData" l_raceTrackData
    pure JV.null


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "BasicGeographicMap" this "getId_0" #[])


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "BasicGeographicMap" this "getName_0" #[])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callSuper "BasicGeographicMap" this "reset_0" #[])
    pure JV.null


def m_getAllBinaryTiledLayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "BasicGeographicMap" this "getAllBinaryTiledLayer_0" #[])


def m_getCellTypeFromMapCellTypeInt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellTypeId : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (<- JR.callSuper "BasicGeographicMap" this "getCellTypeFromMapCellTypeInt_1" #[l_cellTypeId]))


def m_getCellTypeAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cellPosition : JV := (JR.arg jargs 0)
    return (<- JR.callSuper "BasicGeographicMap" this "getCellTypeAt_1" #[l_cellPosition])


def m_getForegroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "BasicGeographicMap" this "getForegroundBasicColor_0" #[])


def m_getBackgroundBasicColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "BasicGeographicMap" this "getBackgroundBasicColor_0" #[])


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    let mut l_tiledLayer : JV := (JR.arg jargs 2)
    let mut l_miniGeographicMap : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellPositionFactoryInterface : JV := (JR.arg jargs 4)
    let mut l_geographicMapCellPositionBaseFactory : JV := (JR.arg jargs 5)
    let mut l_geographicMapCellTypeFactory : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "BasicGeographicMap" this #[(<- JR.call l_raceTrackInfo "getId_0" #[]), (<- JR.call l_raceTrackInfo "getName_0" #[]), (<- JR.call l_raceTrackData "getCellTypeIdToGeographicMapCellTypeArray_0" #[]), l_tiledLayer, (<- JR.call l_raceTrackInfo "getForegroundBasicColor_0" #[]), (<- JR.call l_raceTrackInfo "getBackgroundBasicColor_0" #[]), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory]
    let _ <- jfields this
    JR.setField this "raceTrackInfo" l_raceTrackInfo
    JR.setField this "raceTrackData" l_raceTrackData
    JR.setField this "miniGeographicMap" l_miniGeographicMap
    let mut l_miniTiledLayer : JV := (<- JR.call (<- JR.getField this "miniGeographicMap") "getAllBinaryTiledLayer_0" #[])
    if JR.truth (<- JR.ne (<- JR.call l_miniTiledLayer "getColumns_0" #[]) (<- JR.call (<- JR.callInherited this "BaseRaceTrackGeographicMap" "getGeographicMapCellPositionFactory_0" #[]) "getColumns_0" #[])) then
        let mut l_error : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "RaceTrackMap has incorrect Mini Map columns: ")]) "appendint_1" #[(<- JR.call l_miniTiledLayer "getColumns_0" #[])]) "append_1" #[(JV.str " != ")]) "appendint_1" #[(<- JR.call (<- JR.callInherited this "BaseRaceTrackGeographicMap" "getGeographicMapCellPositionFactory_0" #[]) "getColumns_0" #[])]) "toString_0" #[])
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        throw (<- JR.new "Exception" #[l_error])
    if JR.truth (<- JR.ne (<- JR.call l_miniTiledLayer "getRows_0" #[]) (<- JR.call (<- JR.callInherited this "BaseRaceTrackGeographicMap" "getGeographicMapCellPositionFactory_0" #[]) "getRows_0" #[])) then
        let mut l_error : JV := (JV.str "RaceTrackMap has incorrect Mini Map rows")
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        throw (<- JR.new "Exception" #[l_error])
    pure this

initialize JR.registerClass {
    name := "BaseRaceTrackGeographicMap",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap",
    super := "BasicGeographicMap",
    interfaces := #["RaceTrackGeographicMapInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("raceTrackInfo", JV.null), ("raceTrackData", JV.null), ("miniGeographicMap", JV.null)],
    statics := #[],
    methods := #[
        ("getRaceTrackInfo_0", #[], false, m_getRaceTrackInfo_0), 
        ("setRaceTrackInfo_1", #["RaceTrackInfo"], false, m_setRaceTrackInfo_1), 
        ("setMiniBasicGeographicMap_1", #["BasicGeographicMap"], false, m_setMiniBasicGeographicMap_1), 
        ("getMiniBasicGeographicMap_0", #[], false, m_getMiniBasicGeographicMap_0), 
        ("getRaceTrackData_0", #[], false, m_getRaceTrackData_0), 
        ("setRaceTrackData_1", #["RaceTrackData"], false, m_setRaceTrackData_1), 
        ("getId_0", #[], false, m_getId_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("getAllBinaryTiledLayer_0", #[], false, m_getAllBinaryTiledLayer_0), 
        ("getCellTypeFromMapCellTypeInt_1", #["int"], false, m_getCellTypeFromMapCellTypeInt_1), 
        ("getCellTypeAt_1", #["GeographicMapCellPosition"], false, m_getCellTypeAt_1), 
        ("getForegroundBasicColor_0", #[], false, m_getForegroundBasicColor_0), 
        ("getBackgroundBasicColor_0", #[], false, m_getBackgroundBasicColor_0), 
        ("jinit_7", #["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayer", "BasicGeographicMap", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseRaceTrackGeographicMap


