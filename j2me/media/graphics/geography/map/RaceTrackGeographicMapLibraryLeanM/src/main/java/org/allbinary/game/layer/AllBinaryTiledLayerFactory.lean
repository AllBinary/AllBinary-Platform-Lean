-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryTiledLayerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackInfo : JV := (JR.arg jargs 0)
    let mut l_raceTrackData : JV := (JR.arg jargs 1)
    let mut l_allbinaryTiledLayer : JV := JV.null
    let mut l_tiledLayer : JV := (<- JR.call (<- JR.new "TiledLayerFactory" #[]) "getInstance_1" #[l_raceTrackData])
    l_allbinaryTiledLayer := (<- JR.new "AllBinaryJ2METiledLayer" #[(<- JR.call l_raceTrackData "getId_0" #[]), l_tiledLayer, (<- JR.call l_raceTrackData "getMapArray_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    let _ := (<- JR.call l_allbinaryTiledLayer "setCells_1" #[(<- JR.call l_raceTrackData "getMapArray_0" #[])])
    return l_allbinaryTiledLayer


def m_getMiniInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackData : JV := (JR.arg jargs 0)
    let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
    let mut l_tiledLayer : JV := (<- JR.call (<- JR.new "TiledLayerFactory" #[]) "getMiniInstance_1" #[l_raceTrackData])
    let mut l_allbinaryTiledLayer : JV := (<- JR.new "AllBinaryJ2METiledLayer" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(<- JR.add (<- JR.add (<- JR.call (<- JR.call l_raceTrackData "getId_0" #[]) "intValue_0" #[]) (JV.int 100)) (JV.int 1))]), l_tiledLayer, (<- JR.call l_raceTrackData "getMapArray_0" #[]), (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "RED") "intValue_0" #[])])
    let _ := (<- JR.call l_allbinaryTiledLayer "setCells_1" #[(<- JR.call l_raceTrackData "getMapArray_0" #[])])
    return l_allbinaryTiledLayer


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryTiledLayerFactory",
    javaName := "org.allbinary.game.layer.AllBinaryTiledLayerFactory",
    super := "Object",
    interfaces := #["AllBinaryTiledLayerFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_2", #["RaceTrackInfo", "RaceTrackData"], false, m_getInstance_2), 
        ("getMiniInstance_1", #["RaceTrackData"], false, m_getMiniInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryTiledLayerFactory


