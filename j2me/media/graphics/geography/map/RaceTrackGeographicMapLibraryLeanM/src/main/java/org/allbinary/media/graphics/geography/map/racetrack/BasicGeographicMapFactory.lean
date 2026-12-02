-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicGeographicMapFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    let mut l_tiledLayerFactoryInterface : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPositionFactoryInterface : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellTypeFactory : JV := (JR.arg jargs 4)
    return (<- JR.new "BasicGeographicMap" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(<- JR.add (<- JR.add (<- JR.call (<- JR.call l_raceTrackInfo "getId_0" #[]) "intValue_0" #[]) (JV.int 100)) (JV.int 1))]), (<- JR.call l_raceTrackInfo "getName_0" #[]), (<- JR.call l_raceTrackData "getCellTypeIdToGeographicMapCellTypeArray_0" #[]), (<- JR.call l_tiledLayerFactoryInterface "getMiniInstance_1" #[l_raceTrackData]), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "CLEAR_COLOR"), (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "CLEAR_COLOR"), l_geographicMapCellPositionFactoryInterface, (<- JR.new "GeographicMapCellPositionBaseFactory" #[]), l_geographicMapCellTypeFactory])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicGeographicMapFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_5", #["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayerFactoryInterface", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellTypeFactory"], false, m_getInstance_5), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicGeographicMapFactory


