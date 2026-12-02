-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.canvas.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MyCanvasEventService

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MyCanvasEventService" "listenerList" (<- JR.new "EventListenerList" #[])
    pure JV.null


def m_addListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "MyCanvasEventService" "listenerList") "add_2" #[(<- JR.call l_listener "getClass_0" #[]), l_listener])
    pure JV.null


def m_removeListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "MyCanvasEventService" "listenerList") "remove_2" #[(<- JR.call l_listener "getClass_0" #[]), l_listener])
    pure JV.null


def m_fire_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_listeners : JV := (<- JR.call (<- JR.getStatic "MyCanvasEventService" "listenerList") "getListenerList_0" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_listeners))) then break
            if JR.truth (<- JR.eq (<- JR.aget l_listeners l_i) (<- JR.call (<- JR.aget l_listeners (<- JR.add l_i (JV.int 1))) "getClass_0" #[])) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "DELETE")]) (JV.int 0)) then
                    let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "delete_1" #[l_evt])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "DUPLICATE")]) (JV.int 0)) then
                        let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "duplicate_1" #[l_evt])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "SELECT")]) (JV.int 0)) then
                            let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "select_1" #[l_evt])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "ROTATE")]) (JV.int 0)) then
                                let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "rotate_1" #[l_evt])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "EXPLODE")]) (JV.int 0)) then
                                    let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "explode_1" #[l_evt])
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "AUTOEXPLODE")]) (JV.int 0)) then
                                        let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "autoExplode_1" #[l_evt])
                                        pure ()
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyCanvasEventService" "CENTER")]) (JV.int 0)) then
                                            let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "center_1" #[l_evt])
                                            pure ()
                pure ()
            l_i := (JR.castLike l_i (<- JR.add l_i (JV.int 2)))
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MyCanvasEventService",
    javaName := "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("listenerList", JV.null), ("DELETE", (JV.str "delete")), ("DUPLICATE", (JV.str "duplicate")), ("SELECT", (JV.str "select")), ("ROTATE", (JV.str "rotate")), ("EXPLODE", (JV.str "explode")), ("AUTOEXPLODE", (JV.str "autoExplode")), ("CENTER", (JV.str "center"))],
    methods := #[
        ("addListener_1", #["MyCanvasEventListener"], true, m_addListener_1), 
        ("removeListener_1", #["MyCanvasEventListener"], true, m_removeListener_1), 
        ("fire_1", #["MyCanvasEvent"], true, m_fire_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyCanvasEventService


