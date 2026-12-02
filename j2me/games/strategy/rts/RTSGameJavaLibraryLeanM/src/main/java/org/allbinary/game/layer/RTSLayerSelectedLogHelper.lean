-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerSelectedLogHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "positionStrings" (<- JR.callStatic "PositionStrings" "getInstance_0" #[])
    JR.setField this "TRACKTO_TURNTO" (JV.str "trackTo:turnTo")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayerSelectedLogHelper" "instanceC" (<- JR.new "RTSLayerSelectedLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayerSelectedLogHelper" "instanceC")


def m_setClosestGeographicMapCellHistory_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (JR.arg jargs 1)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_pathsList "size_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " -> ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_pathsList])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: setClosestGeographicMapCellHistory")])
    pure JV.null


def m_trackTo_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reason : JV := (JR.arg jargs 4)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_nextUnvisitedPathGeographicMapCellPosition])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DX_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dx])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DY_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dy])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_reason])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "selected: trackTo")])
    pure JV.null


def m_turnTo_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleInfo : JV := (JR.arg jargs 3)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 4))
    let mut l_movementAngle : JV := (JR.arg jargs 5)
    let mut l_evading : JV := (JR.arg jargs 6)
    let mut l_targetAngle : JV := (JR.asI (JR.arg jargs 7))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " steering - ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DX_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dx])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "positionStrings") "DY_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_dy])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " angle: ")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_angle])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " movementAngle: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_movementAngle "name")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "FORWARD_SLASH")])
    let _ := (<- JR.call l_stringBuffer "appendshort_1" #[(JR.toS (<- JR.call l_movementAngle "getValue_0" #[]))])
    if JR.truth (<- JR.ne l_angleInfo JV.null) then
        let mut l_angleIncrement : JV := (JR.asS (<- JR.call (<- JR.call l_angleInfo "getAngleIncrementInfo_0" #[]) "getAngleIncrement_0" #[]))
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " angleIncrement: ")])
        let _ := (<- JR.call l_stringBuffer "appendshort_1" #[l_angleIncrement])
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Evading: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_evading])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_doneMoving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - done moving 0,0")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_closeEnough_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - close enough")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_movingLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - allow movingLeft")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_movingRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - allow movingRight")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_movingUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - allow movingUp")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_movingDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - allow movingDown")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_currentMoveEnded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - correct angle, but movement not needed for current deltas so reseting movement angle")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_evade_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - evade")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_rotateLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - rotating left")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_rotateRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - rotating right")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_handle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_movementAngle : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - movementAngle: ")]) "append_1" #[(<- JR.getField l_movementAngle "name")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "FORWARD_SLASH")]) "appendshort_1" #[(JR.toS (<- JR.call l_movementAngle "getValue_0" #[]))]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_noRotation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(JV.str " steering - Do not rotate")]) "toString_0" #[]), this, (<- JR.getField this "TRACKTO_TURNTO")])
    pure JV.null


def m_notOnPath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    let mut l_currentGeographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_pathList : JV := (JR.arg jargs 3)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_associatedAdvancedRTSGameLayer "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "appendint_1" #[(<- JR.call l_geographicMapCellHistory "getTotalVisited_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.call l_stringUtil "toString_1" #[l_currentGeographicMapCellPosition])]) "append_1" #[(JV.str " - trying to move but not on path: ")]) "append_1" #[(<- JR.call l_stringUtil "toString_1" #[l_pathList])]) "toString_0" #[]), this, (JV.str "turnTo")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RTSLayerLogHelper" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayerSelectedLogHelper",
    javaName := "org.allbinary.game.layer.RTSLayerSelectedLogHelper",
    super := "RTSLayerLogHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonSeps", JV.null), ("positionStrings", JV.null), ("TRACKTO_TURNTO", JV.null)],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setClosestGeographicMapCellHistory_2", #["PathFindingLayerInterface", "BasicArrayList"], false, m_setClosestGeographicMapCellHistory_2), 
        ("trackTo_5", #["PathFindingLayerInterface", "GeographicMapCellPosition", "int", "int", "String"], false, m_trackTo_5), 
        ("turnTo_8", #["PathFindingLayerInterface", "int", "int", "AngleInfo", "int", "NamedAngle", "boolean", "int"], false, m_turnTo_8), 
        ("doneMoving_1", #["PathFindingLayerInterface"], false, m_doneMoving_1), 
        ("closeEnough_1", #["PathFindingLayerInterface"], false, m_closeEnough_1), 
        ("movingLeft_1", #["PathFindingLayerInterface"], false, m_movingLeft_1), 
        ("movingRight_1", #["PathFindingLayerInterface"], false, m_movingRight_1), 
        ("movingUp_1", #["PathFindingLayerInterface"], false, m_movingUp_1), 
        ("movingDown_1", #["PathFindingLayerInterface"], false, m_movingDown_1), 
        ("currentMoveEnded_1", #["PathFindingLayerInterface"], false, m_currentMoveEnded_1), 
        ("evade_1", #["PathFindingLayerInterface"], false, m_evade_1), 
        ("rotateLeft_1", #["PathFindingLayerInterface"], false, m_rotateLeft_1), 
        ("rotateRight_1", #["PathFindingLayerInterface"], false, m_rotateRight_1), 
        ("handle_2", #["PathFindingLayerInterface", "NamedAngle"], false, m_handle_2), 
        ("noRotation_1", #["PathFindingLayerInterface"], false, m_noRotation_1), 
        ("notOnPath_4", #["PathFindingLayerInterface", "GeographicMapCellHistory", "GeographicMapCellPosition", "BasicArrayList"], false, m_notOnPath_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerSelectedLogHelper


