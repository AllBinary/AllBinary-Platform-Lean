-- Generated Code Do Not Modify
-- package org.allbinary.game.ai.path
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicDirectionAIHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_turnAI_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.asI (JR.arg jargs 0))
    let mut l_keyDirection : JV := (JR.asI (JV.int (-1)))
    let mut l_directionAngle : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "angleInfo") "getAngleIncrementInfo_0" #[]) "getFrameAngle_1" #[l_frame]))
    let mut l_angle : JV := (JR.asS (<- JR.call (<- JR.getField this "angleInfo") "getAngle_0" #[]))
    let mut l_degrees : JV := (JR.asI (<- JR.callStatic "Math" "abs_1" #[(<- JR.sub l_directionAngle (JR.toI l_angle))]))
    if JR.truth (<- JR.lt l_degrees (JV.int 180)) then
        if JR.truth (<- JR.gt (JR.toI l_angle) l_directionAngle) then
            l_keyDirection := (JR.asI (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT"))
            pure ()
        else
            if JR.truth (<- JR.lt (JR.toI l_angle) l_directionAngle) then
                l_keyDirection := (JR.asI (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT"))
                pure ()
        pure ()
    else
        if JR.truth (<- JR.gt (JR.toI l_angle) l_directionAngle) then
            l_keyDirection := (JR.asI (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "RIGHT"))
            pure ()
        else
            if JR.truth (<- JR.lt (JR.toI l_angle) l_directionAngle) then
                l_keyDirection := (JR.asI (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "LEFT"))
                pure ()
        pure ()
    return (JR.asI l_keyDirection)


def m_getAIKeyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asS (JR.toS (<- JR.call (<- JR.call (<- JR.getField this "angleInfo") "getAngleIncrementInfo_0" #[]) "getFrameAngle_1" #[(<- JR.call l_frame "intValue_0" #[])])))
    if JR.truth (<- JR.ne (<- JR.call (<- JR.getField this "angleInfo") "getAngle_0" #[]) l_angle) then
        return (JR.asI (<- JR.call this "turnAI_1" #[(<- JR.call l_frame "intValue_0" #[])]))
    else
        return (JR.asI (<- JR.getStatic "J_javax_microedition_lcdui_Canvas" "UP"))
    pure JV.null


def m_getAIKeyPressedFromDirection_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapDirectionData : JV := (JR.arg jargs 0)
    let mut l_keyDirection : JV := (JR.asI (JV.int (-1)))
    let mut l_angleIncrementInfo : JV := (<- JR.call (<- JR.getField this "angleInfo") "getAngleIncrementInfo_0" #[])
    let mut l_directionFactory : JV := (<- JR.callStatic "DirectionFactory" "getInstance_0" #[])
    if JR.truth (<- JR.eq l_geographicMapDirectionData (<- JR.getField l_directionFactory "DOWN")) then
        l_keyDirection := (JR.asI (<- JR.call this "getAIKeyPressed_1" #[(<- JR.getField l_angleIncrementInfo "DOWN_FRAME")]))
        pure ()
    else
        if JR.truth (<- JR.eq l_geographicMapDirectionData (<- JR.getField l_directionFactory "UP")) then
            l_keyDirection := (JR.asI (<- JR.call this "getAIKeyPressed_1" #[(<- JR.getField l_angleIncrementInfo "UP_FRAME")]))
            pure ()
        else
            if JR.truth (<- JR.eq l_geographicMapDirectionData (<- JR.getField l_directionFactory "LEFT")) then
                l_keyDirection := (JR.asI (<- JR.call this "getAIKeyPressed_1" #[(<- JR.getField l_angleIncrementInfo "LEFT_FRAME")]))
                pure ()
            else
                if JR.truth (<- JR.eq l_geographicMapDirectionData (<- JR.getField l_directionFactory "RIGHT")) then
                    l_keyDirection := (JR.asI (<- JR.call this "getAIKeyPressed_1" #[(<- JR.getField l_angleIncrementInfo "RIGHT_FRAME")]))
                    pure ()
    return (JR.asI l_keyDirection)


def m_getAngleInfoP_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "angleInfo")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_angleInfo : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "angleInfo" l_angleInfo
    pure this

initialize JR.registerClass {
    name := "BasicDirectionAIHelper",
    javaName := "org.allbinary.game.ai.path.BasicDirectionAIHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("angleInfo", JV.null)],
    statics := #[],
    methods := #[
        ("turnAI_1", #["int"], false, m_turnAI_1), 
        ("getAIKeyPressed_1", #["Integer"], false, m_getAIKeyPressed_1), 
        ("getAIKeyPressedFromDirection_1", #["Direction"], false, m_getAIKeyPressedFromDirection_1), 
        ("getAngleInfoP_0", #[], false, m_getAngleInfoP_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("jinit_2", #["String", "AngleInfo"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicDirectionAIHelper


