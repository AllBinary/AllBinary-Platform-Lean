-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MouseInputAutomationProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseActionScriptInputInterface : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Start - Processing Mouse Input at: ")]) "append_1" #[(<- JR.call (<- JR.call l_mouseActionScriptInputInterface "getPoint_0" #[]) "toString_0" #[])]) "append_1" #[(JV.str " clicks: ")]) "appendint_1" #[(<- JR.call l_mouseActionScriptInputInterface "getButtonClicks_0" #[])]) "toString_0" #[]), (JV.str "MouseInputAutomationProcessor"), (<- JR.getField l_commonStrings "PROCESS")])
    let mut l_inputRobotInterface : JV := (<- JR.call l_mouseActionScriptInputInterface "getInputRobotInterface_0" #[])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField (<- JR.call l_mouseActionScriptInputInterface "getPoint_0" #[]) "x") (JV.int (-1))) (do pure (<- JR.ne (<- JR.getField (<- JR.call l_mouseActionScriptInputInterface "getPoint_0" #[]) "y") (JV.int (-1))))) then
        let _ := (<- JR.call l_inputRobotInterface "mouseMove_1" #[(<- JR.call l_mouseActionScriptInputInterface "getPoint_0" #[])])
        pure ()
    let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.call l_mouseActionScriptInputInterface "getTime_0" #[])])
    if JR.truth (<- JR.ne (<- JR.call l_mouseActionScriptInputInterface "getButtonClicks_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call l_inputRobotInterface "mousePress_1" #[(<- JR.call l_mouseActionScriptInputInterface "getButtonClicks_0" #[])])
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.call l_mouseActionScriptInputInterface "getTime_0" #[])])
        let _ := (<- JR.call l_inputRobotInterface "mouseRelease_1" #[(<- JR.call l_mouseActionScriptInputInterface "getButtonClicks_0" #[])])
        pure ()
    let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.call l_mouseActionScriptInputInterface "getTime_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MouseInputAutomationProcessor",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("process_1", #["MouseActionScriptInputInterface"], true, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MouseInputAutomationProcessor


