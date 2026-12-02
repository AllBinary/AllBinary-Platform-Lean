-- Generated Code Do Not Modify
-- package org.allbinary.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbstractInputRobot

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHelpSet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "helpSet")


def m_mouseMove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_point : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "mouseMove_2" #[(<- JR.getField l_point "x"), (<- JR.getField l_point "y")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Moved Mouse To: x: ") (<- JR.getField l_point "x")) (JV.str " y: ")) (<- JR.getField l_point "y")), this, (JV.str "moveMouse")])
    pure JV.null


def m_mouseMoveToTarget_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.arg jargs 1)
    let mut l_y : JV := (JR.arg jargs 2)
    let mut l_point : JV := (<- JR.callStatic "PointHelper" "getCenterPoint_1" #[l_rectangle])
    let _ := (<- JR.call this "mouseMove_2" #[(<- JR.add (<- JR.getField l_point "x") l_x), (<- JR.add (<- JR.getField l_point "y") l_y)])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Moved Mouse To: x: ") (<- JR.getField l_point "x")) (JV.str " y: ")) (<- JR.getField l_point "y")) (JV.str " in the middle of: ")) l_rectangle), this, (JV.str "moveMouseToTarget")])
    pure JV.null


def m_mouseMoveToTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "mouseMoveToTarget_3" #[l_rectangle, (JV.int 0), (JV.int 0)])
    pure JV.null


def m_mouseMove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.arg jargs 0)
    let mut l_y : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def m_setHelpSet_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSet : JV := (JR.arg jargs 0)
    JR.setField this "helpSet" l_helpSet
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helpSet : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setHelpSet_1" #[l_helpSet])
    pure this

initialize JR.registerClass {
    name := "AbstractInputRobot",
    javaName := "org.allbinary.input.automation.AbstractInputRobot",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("helpSet", JV.null)],
    statics := #[],
    methods := #[
        ("getHelpSet_0", #[], false, m_getHelpSet_0), 
        ("mouseMove_1", #["Point"], false, m_mouseMove_1), 
        ("mouseMoveToTarget_3", #["Rectangle", "Integer", "Integer"], false, m_mouseMoveToTarget_3), 
        ("mouseMoveToTarget_1", #["Rectangle"], false, m_mouseMoveToTarget_1), 
        ("mouseMove_2", #["Integer", "Integer"], false, m_mouseMove_2), 
        ("setHelpSet_1", #["HelpSet"], false, m_setHelpSet_1), 
        ("jinit_1", #["HelpSet"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbstractInputRobot


