-- Generated Code Do Not Modify
-- package org.allbinary.game.view
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TileLayerPositionIntoViewPositionUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvasInterface : JV := (JR.arg jargs 0)
    let mut l_viewPosition : JV := (JR.arg jargs 1)
    let mut l_geographicMapCompositeInterface : JV := (<- JR.call l_gameCanvasInterface "getLayerManager_0" #[])
    let mut l_geographicMapInterface : JV := (<- JR.aget (<- JR.call l_geographicMapCompositeInterface "getGeographicMapInterface_0" #[]) (JV.int 0))
    let mut l_tiledLayer : JV := (<- JR.call l_geographicMapInterface "getAllBinaryTiledLayer_0" #[])
    let _ := (<- JR.call l_viewPosition "setTiledLayer_1" #[l_tiledLayer])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TileLayerPositionIntoViewPositionUtil",
    javaName := "org.allbinary.game.view.TileLayerPositionIntoViewPositionUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_2", #["AllBinaryGameCanvas", "TileLayerPositionIntoViewPosition"], true, m_init_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TileLayerPositionIntoViewPositionUtil


