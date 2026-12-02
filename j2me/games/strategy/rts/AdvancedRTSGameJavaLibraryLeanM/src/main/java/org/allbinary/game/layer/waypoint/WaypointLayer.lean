-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_construct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerLayerInterface : JV := (JR.arg jargs 0)
    JR.setInherited this "WaypointLayer" "percentCompleteP" (JV.int 100)
    let _ := (<- JR.callInherited this "WaypointLayer" "initVisibility_1" #[l_rtsPlayerLayerInterface])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.callInherited this "WaypointLayer" "isVisible_0" #[]) then
        let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "paint_1" #[l_graphics])
        pure ()
    pure JV.null


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getInherited this "WaypointLayer" "indexedButShouldBeRotationAnimationInterface") "nextFrame_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "WaypointLayer" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "WaypointLayer" "commonStrings") "EXCEPTION"), this, (JV.str "processTick"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_damage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damage : JV := (JR.asI (JR.arg jargs 0))
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_getDamage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_damageType : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int 0))


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AdvancedRTSGameLayer" this "setDestroyed_1" #[l_destroyed])
    if JR.truth (<- JR.callInherited this "WaypointLayer" "isDestroyed_0" #[]) then
        let _ := (<- JR.call (<- JR.callStatic "WaypointCellPositionHistory" "getInstance_0" #[]) "removeLayer_1" #[this])
        pure ()
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.callStatic "WaypointLayer" "getStaticType_0" #[]))


def m_getStaticType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 4))


def m_isSelfUpgradeable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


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
    let _ <- JR.superInit "AdvancedRTSGameLayer" this #[l_remoteInfo, l_parentLayer, (<- JR.callStatic "AdvancedRTSProperties" "createProperties_0" #[]), l_groupInterface, l_rootName, l_name, (<- JR.new "Health" #[(JV.int 1000)]), (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[]), l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, (<- JR.new "TileLayerPositionIntoViewPosition" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "WaypointLayer" "setCollidableInferface_1" #[(<- JR.new "CollidableWaypointBehavior" #[(JV.bool true)])])
    let _ := (<- JR.call (<- JR.callInherited this "WaypointLayer" "getWaypointBehavior_0" #[]) "setWaypoint_1" #[(<- JR.new "Waypoint" #[this, (<- JR.callStatic "AttackSound" "getInstance_0" #[])])])
    let _ := (<- JR.callInherited this "WaypointLayer" "setAnimationInterface_1" #[(<- JR.getInherited this "WaypointLayer" "indexedButShouldBeRotationAnimationInterface")])
    pure this

initialize JR.registerClass {
    name := "WaypointLayer",
    javaName := "org.allbinary.game.layer.waypoint.WaypointLayer",
    super := "AdvancedRTSGameLayer",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("construct_1", #["RTSPlayerLayerInterface"], false, m_construct_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("damage_2", #["int", "int"], false, m_damage_2), 
        ("getDamage_1", #["int"], false, m_getDamage_1), 
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("getType_0", #[], false, m_getType_0), 
        ("getStaticType_0", #[], true, m_getStaticType_0), 
        ("isSelfUpgradeable_0", #[], false, m_isSelfUpgradeable_0), 
        ("jinit_10", #["RemoteInfo", "PathFindingLayerInterface", "GroupArr", "String", "String", "AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface", "Rectangle", "int", "int"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointLayer


