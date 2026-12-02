-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestInputForMotionRectanglesResultsWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMotionRectanglesVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectanglesVector")


def m_onMotionRectanglesImageComparisonResultsEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectanglesImageComparisonResultsEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "add_1" #[(<- JR.call l_motionRectanglesImageComparisonResultsEvent "getMotionRectangles_0" #[])])
    let _ := (<- JR.call this "run_0" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryEventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionRectanglesImageComparisonResultsEvent_1" #[l_allBinaryEventObject])
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_motionRectangles : JV := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "get_1" #[(JV.int 0)])
        let mut l_motionRectangleVector : JV := (<- JR.call l_motionRectangles "getVector_0" #[])
        if JR.truth (<- JR.gt (<- JR.call l_motionRectangleVector "size_0" #[]) (JV.int 0)) then
            let mut l_rectangle : JV := (<- JR.call l_motionRectangleVector "get_1" #[(JV.int 0)])
            let mut l_robotHashtable : JV := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_0" #[])
            let mut l_inputTypeNameArray : JV := (<- JR.call (<- JR.call l_robotHashtable "keySet_0" #[]) "toArray_0" #[])
            let mut l_size : JV := (JR.asI (<- JR.alen l_inputTypeNameArray))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_inputTypeNameString : JV := (<- JR.aget l_inputTypeNameArray l_index)
                    let mut l_inputRobotInterface : JV := (<- JR.call l_robotHashtable "get_1" #[l_inputTypeNameString])
                    let _ := (<- JR.call l_inputRobotInterface "mouseMoveToTarget_1" #[l_rectangle])
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_inputRobotInterface "getName_0" #[]) "compareTo_1" #[(<- JR.getStatic "TempInputRobotNames" "DX_NAME")]) (JV.int 0)) then
                        let _ := (<- JR.call l_inputRobotInterface "mousePress_1" #[(<- JR.getStatic "InputEvent" "BUTTON1_MASK")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "mouseRelease_1" #[(<- JR.getStatic "InputEvent" "BUTTON1_MASK")])
                        let _ := (<- JR.call l_inputRobotInterface "mousePress_1" #[(<- JR.getStatic "InputEvent" "BUTTON2_MASK")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "mouseRelease_1" #[(<- JR.getStatic "InputEvent" "BUTTON2_MASK")])
                        let _ := (<- JR.call l_inputRobotInterface "mousePress_1" #[(<- JR.getStatic "InputEvent" "BUTTON3_MASK")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "mouseRelease_1" #[(<- JR.getStatic "InputEvent" "BUTTON3_MASK")])
                        let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.getStatic "KeyEvent" "VK_1")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.getStatic "KeyEvent" "VK_1")])
                        let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.getStatic "KeyEvent" "VK_2")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.getStatic "KeyEvent" "VK_2")])
                        let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.getStatic "KeyEvent" "VK_3")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.getStatic "KeyEvent" "VK_3")])
                        let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.getStatic "KeyEvent" "VK_4")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.getStatic "KeyEvent" "VK_4")])
                        let _ := (<- JR.call l_inputRobotInterface "keyPress_1" #[(<- JR.getStatic "KeyEvent" "VK_F1")])
                        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 300)])
                        let _ := (<- JR.call l_inputRobotInterface "keyRelease_1" #[(<- JR.getStatic "KeyEvent" "VK_F1")])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        JR.setField this "index" (JR.inc (<- JR.getField this "index"))
        let _ := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "remove_1" #[l_motionRectangles])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "motionRectanglesVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "TestInputForMotionRectanglesResultsWorker",
    javaName := "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker",
    super := "Object",
    interfaces := #["MotionRectanglesResultsListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("index", (JV.long 0)), ("running", (JV.bool false)), ("motionRectanglesVector", JV.null)],
    statics := #[],
    methods := #[
        ("getMotionRectanglesVector_0", #[], false, m_getMotionRectanglesVector_0), 
        ("onMotionRectanglesImageComparisonResultsEvent_1", #["MotionRectanglesResultsEvent"], false, m_onMotionRectanglesImageComparisonResultsEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestInputForMotionRectanglesResultsWorker


