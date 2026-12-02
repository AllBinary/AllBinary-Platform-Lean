-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayer2SelectedLogHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "TRACK_TO_FIRE_OR_MOVE" (JV.str "trackTo:fireOrMove")
    JR.setField this "BUILDING_CHASE" (JV.str "buildingChase")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayer2SelectedLogHelper" "instanceC" (<- JR.new "RTSLayer2SelectedLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayer2SelectedLogHelper" "instanceC")


def m_steeringUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Up")]) "toString_0" #[]), this, (<- JR.getField this "TRACK_TO_FIRE_OR_MOVE")])
    pure JV.null


def m_steeringFireOrStop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Fire/All Stop")]) "toString_0" #[]), this, (<- JR.getField this "TRACK_TO_FIRE_OR_MOVE")])
    pure JV.null


def m_buildingAbove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " Building Above")]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingChaseLeft_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Going Left: ")]) "appendint_1" #[l_angle]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingChaseRight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Going Right: ")]) "appendint_1" #[l_angle]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " Building Below")]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingChaseDown_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Going Down: ")]) "appendint_1" #[l_angle]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingChaseUp_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " steering - Going Up: ")]) "appendint_1" #[l_angle]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " Building Left")]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def m_buildingRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_pathFindingLayerInterface "getName_0" #[])]) "append_1" #[(JV.str " Building Right")]) "toString_0" #[]), this, (<- JR.getField this "BUILDING_CHASE")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RTSLayer2LogHelper" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayer2SelectedLogHelper",
    javaName := "org.allbinary.game.layer.RTSLayer2SelectedLogHelper",
    super := "RTSLayer2LogHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("TRACK_TO_FIRE_OR_MOVE", JV.null), ("BUILDING_CHASE", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("steeringUp_1", #["PathFindingLayerInterface"], false, m_steeringUp_1), 
        ("steeringFireOrStop_1", #["PathFindingLayerInterface"], false, m_steeringFireOrStop_1), 
        ("buildingAbove_1", #["PathFindingLayerInterface"], false, m_buildingAbove_1), 
        ("buildingChaseLeft_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseLeft_2), 
        ("buildingChaseRight_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseRight_2), 
        ("buildingDown_1", #["PathFindingLayerInterface"], false, m_buildingDown_1), 
        ("buildingChaseDown_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseDown_2), 
        ("buildingChaseUp_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseUp_2), 
        ("buildingLeft_1", #["PathFindingLayerInterface"], false, m_buildingLeft_1), 
        ("buildingRight_1", #["PathFindingLayerInterface"], false, m_buildingRight_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayer2SelectedLogHelper


