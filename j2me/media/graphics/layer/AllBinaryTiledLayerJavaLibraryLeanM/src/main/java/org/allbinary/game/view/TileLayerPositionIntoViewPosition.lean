-- Generated Code Do Not Modify
-- package org.allbinary.game.view
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TileLayerPositionIntoViewPosition

def jfields (this : JV) : JM JV := do
    JR.setField this "tiledLayer" (<- JR.callStatic "NullLayer" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.callSuper "ViewPosition" this "getX_0" #[]) (<- JR.call (<- JR.getField this "tiledLayer") "getXP_0" #[])))


def m_getY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.callSuper "ViewPosition" this "getY_0" #[]) (<- JR.call (<- JR.getField this "tiledLayer") "getYP_0" #[])))


def m_getZ_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.sub (<- JR.callSuper "ViewPosition" this "getZ_0" #[]) (<- JR.call (<- JR.getField this "tiledLayer") "getZP_0" #[])))


def m_setTiledLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayer : JV := (JR.arg jargs 0)
    JR.setField this "tiledLayer" l_tiledLayer
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ViewPosition" this #[(JV.int 0), (JV.int 0), (JV.int 0)]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TileLayerPositionIntoViewPosition",
    javaName := "org.allbinary.game.view.TileLayerPositionIntoViewPosition",
    super := "ViewPosition",
    interfaces := #[],
    isInterface := false,
    fields := #[("tiledLayer", JV.null)],
    statics := #[],
    methods := #[
        ("getX_0", #[], false, m_getX_0), 
        ("getY_0", #[], false, m_getY_0), 
        ("getZ_0", #[], false, m_getZ_0), 
        ("setTiledLayer_1", #["AllBinaryTiledLayer"], false, m_setTiledLayer_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TileLayerPositionIntoViewPosition


