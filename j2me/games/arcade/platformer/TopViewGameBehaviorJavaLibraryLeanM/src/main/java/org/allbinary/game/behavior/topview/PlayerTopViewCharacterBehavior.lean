-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PlayerTopViewCharacterBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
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
    let _ := (<- JR.call (<- JR.callStatic "TrackingEventHandler" "getInstance_0" #[]) "fireEvent_1" #[(<- JR.call (<- JR.callStatic "TrackingEventCircularStaticPool" "getInstance_0" #[]) "getNextInstance_1" #[l_layer])])
    pure JV.null


def m_terrainMove_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_geographicMapInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let mut l_basicGeographicMapUtil : JV := (<- JR.callStatic "BasicGeographicMapUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_basicGeographicMapUtil "setPosition_3" #[l_geographicMapInterfaceArray, l_x, l_y])
    pure JV.null


def m_moveIfOnScreen_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layer : JV := (JR.arg jargs 0)
    let mut l_ax : JV := (JR.asI (JR.arg jargs 1))
    let mut l_ay : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_isTiledLayerMoveable_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_terrainTiledLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    return (<- JR.cand ((<- JR.cor (<- JR.lt (<- JR.add (<- JR.call l_terrainTiledLayer "getXP_0" #[]) (<- JR.call (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[]) "getLastWidth_0" #[])) (<- JR.call l_terrainTiledLayer "getWidth_0" #[])) (do pure (<- JR.lt l_x (JV.int 0))))) (do pure ((<- JR.cor (<- JR.gt (<- JR.call l_terrainTiledLayer "getXP_0" #[]) (JV.int 0)) (do pure (<- JR.gt l_x (JV.int 0)))))))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TopViewCharacterBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PlayerTopViewCharacterBehavior",
    javaName := "org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior",
    super := "TopViewCharacterBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("terrainEvent_6", #["AllBinaryLayer", "Direction", "int", "int", "BasicGeographicMapArr", "GeographicMapCellPosition"], false, m_terrainEvent_6), 
        ("terrainMove_4", #["AllBinaryLayer", "BasicGeographicMapArr", "int", "int"], false, m_terrainMove_4), 
        ("moveIfOnScreen_3", #["AllBinaryLayer", "int", "int"], false, m_moveIfOnScreen_3), 
        ("isTiledLayerMoveable_3", #["AllBinaryTiledLayer", "int", "int"], false, m_isTiledLayerMoveable_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PlayerTopViewCharacterBehavior


