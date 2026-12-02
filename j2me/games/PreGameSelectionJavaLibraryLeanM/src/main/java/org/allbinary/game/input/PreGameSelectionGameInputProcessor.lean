-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PreGameSelectionGameInputProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "inputTimeHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 650)])
    JR.setField this "abRunnable" (<- JR.newWith "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable" this #[] #[this])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call this "getPlayerGameInput_0" #[]) "update_0" #[])
    pure JV.null


def m_onInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_list : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_anyType : JV := (<- JR.call l_list "get_1" #[l_index])
            let mut l_key : JV := (JR.asI (<- JR.callStatic "GameKeyEventUtil" "getKey_1" #[l_anyType]))
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq l_key (<- JR.getStatic "Canvas" "LEFT")) (do pure (<- JR.eq l_key (<- JR.getStatic "Canvas" "RIGHT")))) (do pure (<- JR.eq l_key (<- JR.getStatic "Canvas" "UP")))) (do pure (<- JR.eq l_key (<- JR.getStatic "Canvas" "DOWN")))) then
                if JR.truth (<- JR.call (<- JR.getField this "inputTimeHelper") "isTimeTNT_0" #[]) then
                    let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "SelectSound" "getInstance_0" #[])])
                    let _ := (<- JR.call (<- JR.call (<- JR.call this "getPreGameSelectorPaintable_0" #[]) "getPreGameSelectionForm_0" #[]) "processInputKey_1" #[l_key])
                    break
                pure ()
            else
                if JR.truth (<- JR.eq l_key (<- JR.getStatic "Canvas" "KEY_NUM0")) then
                    let mut l_selectedIndex : JV := (JR.asI (<- JR.call (<- JR.call (<- JR.getField this "preGameSelectorPaintable") "getPreGameSelectionForm_0" #[]) "getSelectedIndex_0" #[]))
                    if JR.truth (<- JR.cor (<- JR.lt l_selectedIndex (<- JR.getField this "lockedIndex")) (do pure (JR.not (<- JR.call (<- JR.callStatic "LockedUtil" "getInstance_0" #[]) "isLocked_0" #[])))) then
                        if JR.truth (JR.not (<- JR.call (<- JR.getField this "abRunnable") "isRunning_0" #[])) then
                            let _ := (<- JR.call (<- JR.getField this "abRunnable") "setRunning_1" #[(JV.bool true)])
                            let _ := (<- JR.call (<- JR.callStatic "ThreadObjectUtil" "getInstance_0" #[]) "processThread_1" #[(<- JR.getField this "abRunnable")])
                            pure ()
                        break
                    else
                        let _ := (<- JR.call (<- JR.callStatic "LockedFeatureNotificationUtil" "getInstance_0" #[]) "fire_0" #[])
                        pure ()
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_list "clear_0" #[])
    pure JV.null


def m_getPreGameSelectorPaintable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "preGameSelectorPaintable")


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    pure JV.null


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callInherited this "PreGameSelectionGameInputProcessor" "toString_0" #[])


def m_getPlayerGameInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "playerGameInput")


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameCanvas : JV := (JR.arg jargs 0)
    let mut l_preGameSelectorPaintable : JV := (JR.arg jargs 1)
    let mut l_nextGameState : JV := (JR.arg jargs 2)
    let mut l_lockedIndex : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "Processor" this #[]
    let _ <- jfields this
    JR.setField this "gameCanvas" l_gameCanvas
    JR.setField this "preGameSelectorPaintable" l_preGameSelectorPaintable
    JR.setField this "nextGameState" l_nextGameState
    JR.setField this "playerGameInput" (<- JR.new "GameInputProcessorComposite" #[(JV.str "Pre Game Selection"), this])
    JR.setField this "lockedIndex" (JR.asI l_lockedIndex)
    pure this

initialize JR.registerClass {
    name := "PreGameSelectionGameInputProcessor",
    javaName := "org.allbinary.game.input.PreGameSelectionGameInputProcessor",
    super := "Processor",
    interfaces := #["GameInputProcessorInterface", "PlayerGameInputCompositeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("gameCanvas", JV.null), ("preGameSelectorPaintable", JV.null), ("inputTimeHelper", JV.null), ("nextGameState", JV.null), ("playerGameInput", JV.null), ("lockedIndex", (JV.int 0)), ("abRunnable", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("onInput_1", #["BasicArrayList"], false, m_onInput_1), 
        ("getPreGameSelectorPaintable_0", #[], false, m_getPreGameSelectorPaintable_0), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getPlayerGameInput_0", #[], false, m_getPlayerGameInput_0), 
        ("jinit_4", #["AllBinaryGameCanvas", "PreGameSelectorPaintable", "GameState", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreGameSelectionGameInputProcessor


namespace jclass_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable" "setRunning_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.callStatic "SecondaryPlayerQueueFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "SelectSound" "getInstance_0" #[])])
        let _ := (<- JR.call (<- JR.getField (<- JR.getField this "inputProcessor") "gameCanvas") "setGameState_1" #[(<- JR.getField (<- JR.getField this "inputProcessor") "nextGameState")])
        let _ := (<- JR.call (<- JR.callStatic "GameKeyEventHandler" "getInstance_0" #[]) "removeListener_1" #[(<- JR.call (<- JR.getField this "inputProcessor") "getPlayerGameInput_0" #[])])
        let _ := (<- JR.callInherited this "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable" "setRunning_1" #[(JV.bool false)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callInherited this "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable" "setRunning_1" #[(JV.bool false)])
            let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputProcessor : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ABRunnable" this #[]
    let _ <- jfields this
    JR.setField this "inputProcessor" l_inputProcessor
    pure this

initialize JR.registerClass {
    name := "PreGameSelectionGameInputProcessor_PreGameSelectionRunnable",
    javaName := "org.allbinary.game.input.PreGameSelectionGameInputProcessor$PreGameSelectionRunnable",
    super := "ABRunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("inputProcessor", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["PreGameSelectionGameInputProcessor"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable


