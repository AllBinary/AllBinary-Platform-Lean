-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeyboardInputAutomationProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyActionScriptInputInterface : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") (<- JR.call l_keyActionScriptInputInterface "toString_0" #[])), (JV.str "KeyInputAutomationProcessor"), (<- JR.getField l_commonStrings "PROCESS")])
    let mut l_inputRobotInterface : JV := (<- JR.call l_keyActionScriptInputInterface "getInputRobotInterface_0" #[])
    let mut l_integer : JV := (<- JR.call l_keyActionScriptInputInterface "getKeyArray_0" #[])
    if JR.truth (<- JR.eq (<- JR.call l_keyActionScriptInputInterface "getDelayBetweenKeys_0" #[]) (JV.int 0)) then
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call l_keyActionScriptInputInterface "getKeyArray_0" #[])))) then break
                if JR.truth (<- JR.call l_keyActionScriptInputInterface "isPress_0" #[]) then
                    let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.aget l_integer l_index)])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.call l_keyActionScriptInputInterface "getTime_0" #[])])
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.alen (<- JR.call l_keyActionScriptInputInterface "getKeyArray_0" #[])) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                if JR.truth (<- JR.call l_keyActionScriptInputInterface "isRelease_0" #[]) then
                    let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.aget l_integer l_index)])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    else
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call l_keyActionScriptInputInterface "getKeyArray_0" #[])))) then break
                if JR.truth (<- JR.call l_keyActionScriptInputInterface "isPress_0" #[]) then
                    let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.aget l_integer l_index)])
                    pure ()
                let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.call l_keyActionScriptInputInterface "getTime_0" #[])])
                if JR.truth (<- JR.call l_keyActionScriptInputInterface "isRelease_0" #[]) then
                    let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.aget l_integer l_index)])
                    pure ()
                let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(<- JR.call l_keyActionScriptInputInterface "getDelayBetweenKeys_0" #[])])
                let mut l_toLong : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.cor (JR.not (<- JR.call l_timeHelper "isTimeTNT_0" #[])) (do pure (<- JR.gt l_toLong (JV.int 6000))))) then break
                    l_toLong := (JR.inc l_toLong)
                    let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 50)])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardInputAutomationProcessor",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("process_1", #["KeyboardActionScriptInputInterface"], true, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeyboardInputAutomationProcessor


