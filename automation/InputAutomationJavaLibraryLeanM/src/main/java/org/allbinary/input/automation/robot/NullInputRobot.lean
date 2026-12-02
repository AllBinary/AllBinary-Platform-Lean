-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullInputRobot

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_NullInputRobot" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NullInputRobot" "NAME")


def m_getHelpSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getMousePoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "PointFactory" "getInstance_2" #[(JV.int 0), (JV.int 0)])


def m_keyPress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keycode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_NullInputRobot") "putF_3" #[(<- JR.concat (JV.str "KeyCode: ") l_keycode), this, (JV.str "keyPress")])
    pure JV.null


def m_keyRelease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keycode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_NullInputRobot") "putF_3" #[(<- JR.concat (JV.str "KeyCode: ") l_keycode), this, (JV.str "keyRelease")])
    pure JV.null


def m_mouseMove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil_NullInputRobot") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "X: ") l_x) (JV.str " Y: ")) l_y), this, (JV.str "mouseMove")])
    pure JV.null


def m_mousePress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_NullInputRobot") "putF_3" #[(<- JR.concat (JV.str "Buttons: ") l_buttons), this, (JV.str "mousePress")])
    pure JV.null


def m_mouseRelease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_NullInputRobot") "putF_3" #[(<- JR.concat (JV.str "Buttons: ") l_buttons), this, (JV.str "mouseRelease")])
    pure JV.null


def m_createScreenCapture_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_screenRect : JV := (JR.arg jargs 0)
    return JV.null


def m_delay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ms : JV := (JR.arg jargs 0)
    pure JV.null


def m_getAutoDelay_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.int (-1))


def m_getPixelColor_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.arg jargs 1)
    return JV.null


def m_isAutoWaitForIdle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_mouseWheel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_wheelAmt : JV := (JR.arg jargs 0)
    pure JV.null


def m_setAutoDelay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ms : JV := (JR.arg jargs 0)
    pure JV.null


def m_setAutoWaitForIdle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isOn : JV := (JR.arg jargs 0)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "DirectXWindowsInputRobot")


def m_waitForIdle_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_mouseMove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbstractInputRobot" this "mouseMove_1" #[l_point])
    pure JV.null


def m_mouseMoveToTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "AbstractInputRobot" this "mouseMoveToTarget_1" #[l_rectangle])
    pure JV.null


def m_mouseMoveToTarget_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.arg jargs 1)
    let mut l_y : JV := (JR.arg jargs 2)
    let _ := (<- JR.callSuper "AbstractInputRobot" this "mouseMoveToTarget_3" #[l_rectangle, l_x, l_y])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbstractInputRobot" this #[JV.null]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullInputRobot",
    javaName := "org.allbinary.input.automation.robot.NullInputRobot",
    super := "AbstractInputRobot",
    interfaces := #["InputRobotInterface"],
    isInterface := false,
    fields := #[("logUtil_NullInputRobot", JV.null)],
    statics := #[("LIBRARY_NAME", (JV.str "null")), ("NAME", (JV.str "NULL"))],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getHelpSet_0", #[], false, m_getHelpSet_0), 
        ("getMousePoint_0", #[], false, m_getMousePoint_0), 
        ("keyPress_1", #["Integer"], false, m_keyPress_1), 
        ("keyRelease_1", #["Integer"], false, m_keyRelease_1), 
        ("mouseMove_2", #["Integer", "Integer"], false, m_mouseMove_2), 
        ("mousePress_1", #["Integer"], false, m_mousePress_1), 
        ("mouseRelease_1", #["Integer"], false, m_mouseRelease_1), 
        ("createScreenCapture_1", #["Rectangle"], false, m_createScreenCapture_1), 
        ("delay_1", #["Integer"], false, m_delay_1), 
        ("getAutoDelay_0", #[], false, m_getAutoDelay_0), 
        ("getPixelColor_2", #["Integer", "Integer"], false, m_getPixelColor_2), 
        ("isAutoWaitForIdle_0", #[], false, m_isAutoWaitForIdle_0), 
        ("mouseWheel_1", #["Integer"], false, m_mouseWheel_1), 
        ("setAutoDelay_1", #["Integer"], false, m_setAutoDelay_1), 
        ("setAutoWaitForIdle_1", #["boolean"], false, m_setAutoWaitForIdle_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("waitForIdle_0", #[], false, m_waitForIdle_0), 
        ("mouseMove_1", #["Point"], false, m_mouseMove_1), 
        ("mouseMoveToTarget_1", #["Rectangle"], false, m_mouseMoveToTarget_1), 
        ("mouseMoveToTarget_3", #["Rectangle", "Integer", "Integer"], false, m_mouseMoveToTarget_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullInputRobot


