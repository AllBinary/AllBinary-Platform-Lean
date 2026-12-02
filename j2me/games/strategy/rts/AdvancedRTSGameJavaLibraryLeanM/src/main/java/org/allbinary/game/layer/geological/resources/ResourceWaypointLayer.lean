-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ResourceWaypointLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayerHudPaintable : JV := (<- JR.callStatic "GeologicalResourceInfoHudPaintableSingleton" "getInstance_0" #[])
    let _ := (<- JR.call l_rtsLayerHudPaintable "setBasicColorP_1" #[(<- JR.call (<- JR.getInherited this "ResourceWaypointLayer" "allBinaryGameLayerManagerP") "getForegroundBasicColor_0" #[])])
    let _ := (<- JR.call l_rtsLayerHudPaintable "setRtsLayer_1" #[this])
    return l_rtsLayerHudPaintable


def m_getHudPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayerHudPaintable : JV := (<- JR.callStatic "GeologicalResourceInfoHudPaintableSingleton" "getInstance_0" #[])
    return l_rtsLayerHudPaintable


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_remoteInfo : JV := (JR.arg jargs 0)
    let mut l_parentLayer : JV := (JR.arg jargs 1)
    let mut l_groupInterface : JV := (JR.arg jargs 2)
    let mut l_rootName : JV := (JR.arg jargs 3)
    let mut l_name : JV := (JR.arg jargs 4)
    let mut l_animationInterfaceFactoryInterface : JV := (JR.arg jargs 5)
    let mut l_proceduralAnimationInterfaceFactoryInterface : JV := (JR.arg jargs 6)
    let mut l_rectangle : JV := (JR.arg jargs 7)
    let mut l_x : JV := (JR.asI (JR.arg jargs 8))
    let mut l_y : JV := (JR.asI (JR.arg jargs 9))
    let _ <- JR.superInit "WaypointLayer" this #[l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResourceWaypointLayer",
    javaName := "org.allbinary.game.layer.geological.resources.ResourceWaypointLayer",
    super := "WaypointLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("createHudPaintable_0", #[], false, m_createHudPaintable_0), 
        ("getHudPaintable_0", #[], false, m_getHudPaintable_0), 
        ("jinit_10", #["RemoteInfo", "PathFindingLayerInterface", "GroupArr", "String", "String", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResourceWaypointLayer


