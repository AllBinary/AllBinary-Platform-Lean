-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TiledLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    let mut l_mapArray : JV := (<- JR.call l_raceTrackData "getMapArray_0" #[])
    return (<- JR.new "TiledLayer" #[(<- JR.alen (<- JR.aget l_mapArray (JV.int 0))), (<- JR.alen l_mapArray), (<- JR.call l_raceTrackData "getTileSetImage_0" #[]), (<- JR.call l_raceTrackData "getCellWidth_0" #[]), (<- JR.call l_raceTrackData "getCellHeight_0" #[])])


def m_getMiniInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    let mut l_mapArray : JV := (<- JR.call l_raceTrackData "getMapArray_0" #[])
    return (<- JR.new "TiledLayer" #[(<- JR.alen (<- JR.aget l_mapArray (JV.int 0))), (<- JR.alen l_mapArray), (<- JR.call l_raceTrackData "getMiniTileSetImage_0" #[]), (<- JR.call l_raceTrackData "getMiniCellWidth_0" #[]), (<- JR.call l_raceTrackData "getMiniCellHeight_0" #[])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TiledLayerFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["RaceTrackData"], false, m_getInstance_1), 
        ("getMiniInstance_1", #["RaceTrackData"], false, m_getMiniInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TiledLayerFactory


