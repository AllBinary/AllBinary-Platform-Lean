-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.pickup
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackPickupLayer

def jfields (this : JV) : JM JV := do
    JR.setField this "viewPositionEventHandler" (<- JR.callStatic "ViewPositionEventHandler" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setTiledLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tiledLayer : JV := (JR.arg jargs 0)
    let mut l_viewPosition : JV := (<- JR.callInherited this "RaceTrackPickupLayer" "getViewPosition_0" #[])
    let _ := (<- JR.call l_viewPosition "setTiledLayer_1" #[l_tiledLayer])
    let _ := (<- JR.call (<- JR.getField this "viewPositionEventHandler") "addListener_1" #[this])
    pure JV.null


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "PickupLayer" this "setDestroyed_1" #[l_destroyed])
    if JR.truth (<- JR.callInherited this "RaceTrackPickupLayer" "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "viewPositionEventHandler") "removeListener_1" #[this])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "PickupLayer" this #[(<- JR.getStatic "RaceTrackPickupLayer" "NAME"), (<- JR.getStatic "RemoteInfo" "REMOTE_INFO"), (JV.int 0), (<- JR.getStatic "CountedPickedUpLayerInterfaceFactory" "NULL_COUNTED_PICKUP_LAYER_FACTORY"), (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)]), (<- JR.new "J_org_allbinary_graphics_Rectangle" #[(<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO"), (JV.int 0), (JV.int 0)]), (<- JR.new "TileLayerPositionIntoViewPosition" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackPickupLayer",
    javaName := "org.allbinary.game.layer.pickup.RaceTrackPickupLayer",
    super := "PickupLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("viewPositionEventHandler", JV.null)],
    statics := #[("NAME", (JV.str "RaceTrackPickupLayer"))],
    methods := #[
        ("setTiledLayer_1", #["AllBinaryTiledLayer"], false, m_setTiledLayer_1), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackPickupLayer


