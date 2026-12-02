-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackGeographicMap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getCustomMapGenerator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "customMapGenerator")


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_customMapArray : JV := (<- JR.call (<- JR.getField this "customMapGenerator") "getCustomMapArray_0" #[])
    if JR.truth (<- JR.ge (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (<- JR.alen (<- JR.aget l_customMapArray (JV.int 0)))) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Column: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_geographicMapCellPosition "getColumn_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " not in: ")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.alen (<- JR.aget l_customMapArray (JV.int 0)))])
        let _ := (<- JR.call (<- JR.getInherited this "RaceTrackGeographicMap" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "RaceTrackGeographicMap" "commonStrings") "IS_VALID")])
        if JR.truth (<- JR.eq (<- JR.call l_geographicMapCellPosition "getColumn_0" #[]) (<- JR.alen (<- JR.aget l_customMapArray (JV.int 0)))) then
            return (JV.bool true)
        else
            return (JV.bool false)
        pure ()
    else
        if JR.truth (<- JR.gt (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) (<- JR.alen l_customMapArray)) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Row: ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_geographicMapCellPosition "getRow_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " not in: ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.alen l_customMapArray)])
            let _ := (<- JR.call (<- JR.getInherited this "RaceTrackGeographicMap" "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "RaceTrackGeographicMap" "commonStrings") "IS_VALID")])
            if JR.truth (<- JR.eq (<- JR.call l_geographicMapCellPosition "getRow_0" #[]) (<- JR.alen l_customMapArray)) then
                return (JV.bool true)
            else
                return (JV.bool false)
            pure ()
    return (JV.bool true)


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    let mut l_tiledLayerFactoryInterface : JV := (JR.arg jargs 2)
    let mut l_geographicMapCellPositionFactoryInterface : JV := (JR.arg jargs 3)
    let mut l_geographicMapCellPositionBaseFactory : JV := (JR.arg jargs 4)
    let mut l_geographicMapCellTypeFactory : JV := (JR.arg jargs 5)
    let mut l_customMapGeneratorBaseFactory : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "BaseRaceTrackGeographicMap" this #[l_raceTrackInfo, l_raceTrackData, (<- JR.call l_tiledLayerFactoryInterface "getInstance_2" #[l_raceTrackInfo, l_raceTrackData]), (<- JR.call (<- JR.new "BasicGeographicMapFactory" #[]) "getInstance_5" #[l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory]), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory]
    let _ <- jfields this
    JR.setField this "customMapGenerator" (<- JR.call l_customMapGeneratorBaseFactory "create_1" #[this])
    pure this

initialize JR.registerClass {
    name := "RaceTrackGeographicMap",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap",
    super := "BaseRaceTrackGeographicMap",
    interfaces := #[],
    isInterface := false,
    fields := #[("customMapGenerator", JV.null)],
    statics := #[],
    methods := #[
        ("getCustomMapGenerator_0", #[], false, m_getCustomMapGenerator_0), 
        ("isValid_1", #["GeographicMapCellPosition"], false, m_isValid_1), 
        ("jinit_7", #["RaceTrackInfo", "RaceTrackData", "AllBinaryTiledLayerFactoryInterface", "GeographicMapCellPositionFactoryInterface", "GeographicMapCellPositionBaseFactory", "GeographicMapCellTypeFactory", "CustomMapGeneratorBaseFactory"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackGeographicMap


