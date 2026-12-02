-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.robot
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputRobot

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputRobot" "NAME")


def m_getHelpSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getMousePoint_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (<- JR.call (<- JR.callStatic "MouseInfo" "getPointerInfo_0" #[]) "getLocation_0" #[])
    return l_point


def m_mouseMoveToTarget_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.arg jargs 1)
    let mut l_y : JV := (JR.arg jargs 2)
    let mut l_point : JV := (<- JR.callStatic "PointHelper" "getCenterPoint_1" #[l_rectangle])
    let _ := (<- JR.call (<- JR.getField this "robot") "mouseMove_2" #[(<- JR.add (<- JR.getField l_point "x") l_x), (<- JR.add (<- JR.getField l_point "y") l_y)])
    let mut l_message : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Moved Mouse To: x: ")]) "appendint_1" #[(<- JR.getField l_point "x")]) "append_1" #[(JV.str " y: ")]) "appendint_1" #[(<- JR.getField l_point "y")]) "append_1" #[(JV.str " in the middle of: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_rectangle])]) "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_message, this, (JV.str "moveMouseToTarget")])
    pure JV.null


def m_mouseMove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "mouseMove_2" #[(<- JR.getField l_point "x"), (<- JR.getField l_point "y")])
    pure JV.null


def m_mouseMove_2_int_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "robot") "mouseMove_2" #[l_x, l_y])
    let mut l_message : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Moved Mouse To: x: ")]) "appendint_1" #[l_x]) "append_1" #[(JV.str " y: ")]) "appendint_1" #[l_y]) "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_message, this, (JV.str "moveMouse")])
    pure JV.null


def m_mouseMoveToTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "mouseMoveToTarget_3" #[l_rectangle, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_createScreenCapture_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_screenRect : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "robot") "createScreenCapture_1" #[l_screenRect])


def m_delay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ms : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "delay_1" #[l_ms])
    pure JV.null


def m_getAutoDelay_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "robot") "getAutoDelay_0" #[])


def m_getPixelColor_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "robot") "getPixelColor_2" #[l_x, l_y])


def m_isAutoWaitForIdle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "robot") "isAutoWaitForIdle_0" #[])


def m_keyPress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keycode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "keyPress_1" #[l_keycode])
    pure JV.null


def m_keyRelease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keycode : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "keyRelease_1" #[l_keycode])
    pure JV.null


def m_mouseMove_2_Integer_Integer (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "robot") "mouseMove_2" #[l_x, l_y])
    pure JV.null


def m_mousePress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "mousePress_1" #[l_buttons])
    pure JV.null


def m_mouseRelease_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buttons : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "mouseRelease_1" #[l_buttons])
    pure JV.null


def m_mouseWheel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_wheelAmt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "mouseWheel_1" #[l_wheelAmt])
    pure JV.null


def m_setAutoDelay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ms : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "setAutoDelay_1" #[l_ms])
    pure JV.null


def m_setAutoWaitForIdle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isOn : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "robot") "setAutoWaitForIdle_1" #[l_isOn])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "robot") "toString_0" #[])


def m_waitForIdle_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "robot") "waitForIdle_0" #[])
    pure JV.null


def m_on_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_off_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicsDevice : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "robot" (<- JR.new "Robot" #[l_graphicsDevice])
    pure this

initialize JR.registerClass {
    name := "InputRobot",
    javaName := "org.allbinary.input.automation.robot.InputRobot",
    super := "Object",
    interfaces := #["InputRobotInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("robot", JV.null)],
    statics := #[("NAME", (JV.str "Java Robot"))],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getHelpSet_0", #[], false, m_getHelpSet_0), 
        ("getMousePoint_0", #[], false, m_getMousePoint_0), 
        ("mouseMoveToTarget_3", #["Rectangle", "Integer", "Integer"], false, m_mouseMoveToTarget_3), 
        ("mouseMove_1", #["Point"], false, m_mouseMove_1), 
        ("mouseMove_2", #["int", "int"], false, m_mouseMove_2_int_int), 
        ("mouseMoveToTarget_1", #["Rectangle"], false, m_mouseMoveToTarget_1), 
        ("createScreenCapture_1", #["Rectangle"], false, m_createScreenCapture_1), 
        ("delay_1", #["Integer"], false, m_delay_1), 
        ("getAutoDelay_0", #[], false, m_getAutoDelay_0), 
        ("getPixelColor_2", #["Integer", "Integer"], false, m_getPixelColor_2), 
        ("isAutoWaitForIdle_0", #[], false, m_isAutoWaitForIdle_0), 
        ("keyPress_1", #["Integer"], false, m_keyPress_1), 
        ("keyRelease_1", #["Integer"], false, m_keyRelease_1), 
        ("mouseMove_2", #["Integer", "Integer"], false, m_mouseMove_2_Integer_Integer), 
        ("mousePress_1", #["Integer"], false, m_mousePress_1), 
        ("mouseRelease_1", #["Integer"], false, m_mouseRelease_1), 
        ("mouseWheel_1", #["Integer"], false, m_mouseWheel_1), 
        ("setAutoDelay_1", #["Integer"], false, m_setAutoDelay_1), 
        ("setAutoWaitForIdle_1", #["boolean"], false, m_setAutoWaitForIdle_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("waitForIdle_0", #[], false, m_waitForIdle_0), 
        ("on_0", #[], false, m_on_0), 
        ("off_0", #[], false, m_off_0), 
        ("jinit_1", #["GraphicsDevice"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputRobot


