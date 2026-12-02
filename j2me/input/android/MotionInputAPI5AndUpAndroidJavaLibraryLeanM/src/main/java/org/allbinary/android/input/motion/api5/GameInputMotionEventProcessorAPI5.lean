-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion.api5
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameInputMotionEventProcessorAPI5

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "displayInfo" (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GameInputMotionEventProcessorAPI5" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "GameInputMotionEventProcessorAPI5" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GameInputMotionEventProcessorAPI5" "instance" (<- JR.new "GameInputMotionEventProcessorAPI5" #[])
        pure ()
    return (<- JR.getStatic "GameInputMotionEventProcessorAPI5" "instance")


def m_isValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pointerId : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.gt l_pointerId (<- JR.getField this "TOTAL_MINUS_ONE")) then
        let mut l_message : JV := (JV.str "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
        let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.concat l_message l_pointerId), this])
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEvent : JV := (JR.arg jargs 0)
    try
        let mut l_action : JV := (JR.asI (<- JR.call l_motionEvent "getAction_0" #[]))
        let mut l_total : JV := (JR.asI (<- JR.alen (<- JR.getField this "motionRecognizerArray")))
        if JR.truth (<- JR.gt l_total (<- JR.call l_motionEvent "getPointerCount_0" #[])) then
            l_total := (JR.asI (<- JR.call l_motionEvent "getPointerCount_0" #[]))
            pure ()
        else
            let mut l_message : JV := (JV.str "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
            let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.concat l_message (<- JR.call l_motionEvent "getPointerCount_0" #[])), this])
            pure ()
        let mut l_totalMinusOne : JV := (JR.asI (<- JR.sub l_total (JV.int 1)))
        if JR.truth (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_DOWN")) then
            if true then
                let mut l_pointerIndex : JV := (JR.asI l_totalMinusOne)
                repeat
                    if !(JR.truth (<- JR.ge l_pointerIndex (JV.int 0))) then break
                    let mut l_pointerId : JV := (JR.asI (<- JR.call l_motionEvent "getPointerId_1" #[l_pointerIndex]))
                    if JR.truth (<- JR.call this "isValid_1" #[l_pointerId]) then
                        let mut l_scalableListener : JV := (<- JR.call (<- JR.getField this "displayInfo") "getScalableListener_0" #[])
                        let mut l_x : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getX_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getLeft_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                        let mut l_y : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getY_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getTop_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                        let _ := (<- JR.call (<- JR.aget (<- JR.getField this "motionRecognizerArray") l_pointerId) "processStartMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
                        pure ()
                    l_pointerIndex := (JR.dec l_pointerIndex)
                    pure ()
                pure ()
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_UP")) (do pure (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_CANCEL")))) then
                if true then
                    let mut l_pointerIndex : JV := (JR.asI l_totalMinusOne)
                    repeat
                        if !(JR.truth (<- JR.ge l_pointerIndex (JV.int 0))) then break
                        let mut l_pointerId : JV := (JR.asI (<- JR.call l_motionEvent "getPointerId_1" #[l_pointerIndex]))
                        if JR.truth (<- JR.call this "isValid_1" #[l_pointerId]) then
                            let mut l_scalableListener : JV := (<- JR.call (<- JR.getField this "displayInfo") "getScalableListener_0" #[])
                            let mut l_x : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getX_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getLeft_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                            let mut l_y : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getY_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getTop_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "motionRecognizerArray") l_pointerId) "processEndMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
                            pure ()
                        l_pointerIndex := (JR.dec l_pointerIndex)
                        pure ()
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_MOVE")) then
                    if true then
                        let mut l_pointerIndex : JV := (JR.asI l_totalMinusOne)
                        repeat
                            if !(JR.truth (<- JR.ge l_pointerIndex (JV.int 0))) then break
                            let mut l_pointerId : JV := (JR.asI (<- JR.call l_motionEvent "getPointerId_1" #[l_pointerIndex]))
                            if JR.truth (<- JR.call this "isValid_1" #[l_pointerId]) then
                                let mut l_scalableListener : JV := (<- JR.call (<- JR.getField this "displayInfo") "getScalableListener_0" #[])
                                let mut l_x : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getX_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getLeft_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                                let mut l_y : JV := (JR.asI (JR.toI ((<- JR.div ((<- JR.sub (<- JR.call l_motionEvent "getY_1" #[l_pointerIndex]) (<- JR.call (<- JR.getField this "displayInfo") "getTop_0" #[]))) (<- JR.call l_scalableListener "getRatio_1" #[(<- JR.call (<- JR.getField this "displayInfo") "getRatio_0" #[])])))))
                                let _ := (<- JR.call (<- JR.aget (<- JR.getField this "motionRecognizerArray") l_pointerId) "processDraggedMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
                                pure ()
                            l_pointerIndex := (JR.dec l_pointerIndex)
                            pure ()
                        pure ()
                    pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GameInputMotionEventProcessorAPI5" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "GameInputMotionEventProcessorAPI5" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseGameInputMotionEventProcessor" this #[]
    let _ <- jfields this
    let mut l_size : JV := (JR.asI (<- JR.getField (<- JR.callStatic "GameInputMotionInfoAPI5" "getInstance_0" #[]) "MAX_POINTERS"))
    JR.setField this "motionRecognizerArray" (<- JR.newArray "L" 1 #[l_size])
    JR.setField this "TOTAL_MINUS_ONE" (JR.asI l_size)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset (<- JR.getField this "motionRecognizerArray") l_index (<- JR.new "AllMotionRecognizer" #[])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GameInputMotionEventProcessorAPI5",
    javaName := "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5",
    super := "BaseGameInputMotionEventProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("displayInfo", JV.null), ("motionRecognizerArray", JV.null), ("TOTAL_MINUS_ONE", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isValid_1", #["int"], false, m_isValid_1), 
        ("process_1", #["MotionEvent"], false, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameInputMotionEventProcessorAPI5


