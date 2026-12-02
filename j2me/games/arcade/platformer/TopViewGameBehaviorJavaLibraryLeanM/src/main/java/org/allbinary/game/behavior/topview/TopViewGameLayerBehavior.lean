-- Generated Code Do Not Modify
-- package org.allbinary.game.behavior.topview
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TopViewGameLayerBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "isJumpAction" (JV.bool true)
    JR.setField this "isJumpOver" (JV.bool false)
    JR.setField this "isFallingWithoutJumpAttempt" (JV.bool false)
    JR.setField this "gravityActionIndex" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_gravity_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "gravityActionIndex") (JV.int 0)) then
        JR.setField this "gravityActionIndex" (JR.inc (<- JR.getField this "gravityActionIndex"))
        JR.setField this "isFallingWithoutJumpAttempt" (JV.bool true)
        pure ()
    pure JV.null


def m_land_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityYBasicDecimalP_0" #[]) "setint_1" #[(JV.int 0)])
    let _ := (<- JR.call this "landReset_0" #[])
    pure JV.null


def m_landReset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "gravityActionIndex" (JR.asI (JV.int 0))
    JR.setField this "isFallingWithoutJumpAttempt" (JV.bool false)
    JR.setField this "isJumpAction" (JV.bool true)
    JR.setField this "isJumpOver" (JV.bool false)
    pure JV.null


def m_up_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    let mut l_acceleration : JV := (JR.arg jargs 1)
    let mut l_jumpBehavior : JV := (JR.arg jargs 2)
    let mut l_accelerationMultiplier : JV := (JR.asI (JR.arg jargs 3))
    if JR.truth (JR.not (<- JR.getField this "isJumpOver")) then
        if JR.truth (<- JR.lt (<- JR.getField this "gravityActionIndex") (<- JR.getField this "maxGravityActionIndex")) then
            let mut l_acceleration2 : JV := (JR.asI (<- JR.mul (JR.neg (<- JR.call l_acceleration "getForward_0" #[])) l_accelerationMultiplier))
            let _ := (<- JR.call (<- JR.call l_velocityProperties "getVelocityYBasicDecimalP_0" #[]) "addint_1" #[l_acceleration2])
            let _ := (<- JR.call l_velocityProperties "limitXYToForwardAndReverseMaxVelocity_0" #[])
            JR.setField this "gravityActionIndex" (JR.inc (<- JR.getField this "gravityActionIndex"))
            pure ()
        else
            pure ()
        pure ()
    else
        pure ()
    if JR.truth (<- JR.getField this "isJumpAction") then
        let _ := (<- JR.call l_jumpBehavior "process_0" #[])
        JR.setField this "isJumpAction" (JV.bool false)
        pure ()
    pure JV.null


def m_inputFrames_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_velocityProperties : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.gt (<- JR.getField this "gravityActionIndex") (JV.int 0)) (do pure (<- JR.gt (<- JR.call (<- JR.call l_velocityProperties "getVelocityYBasicDecimalP_0" #[]) "getUnscaled_0" #[]) (JV.long 0)))) then
        JR.setField this "isJumpOver" (JV.bool true)
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGravityActionIndex : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "GameLayerBehavior" this #[]
    let _ <- jfields this
    JR.setField this "maxGravityActionIndex" (JR.asI l_maxGravityActionIndex)
    pure this

initialize JR.registerClass {
    name := "TopViewGameLayerBehavior",
    javaName := "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior",
    super := "GameLayerBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("maxGravityActionIndex", (JV.int 0)), ("isJumpAction", (JV.bool false)), ("isJumpOver", (JV.bool false)), ("isFallingWithoutJumpAttempt", (JV.bool false)), ("gravityActionIndex", (JV.int 0))],
    statics := #[],
    methods := #[
        ("gravity_0", #[], false, m_gravity_0), 
        ("land_1", #["VelocityProperties"], false, m_land_1), 
        ("landReset_0", #[], false, m_landReset_0), 
        ("up_4", #["VelocityProperties", "BasicAccelerationProperties", "InitialJumpBehavior", "int"], false, m_up_4), 
        ("inputFrames_1", #["VelocityProperties"], false, m_inputFrames_1), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TopViewGameLayerBehavior


