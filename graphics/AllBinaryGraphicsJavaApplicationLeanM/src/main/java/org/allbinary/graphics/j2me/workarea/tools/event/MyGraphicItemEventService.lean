-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.tools.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MyGraphicItemEventService

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MyGraphicItemEventService" "listenerList" (<- JR.new "EventListenerList" #[])
    pure JV.null


def m_addListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "MyGraphicItemEventService" "listenerList") "add_2" #[(<- JR.call l_listener "getClass_0" #[]), l_listener])
    pure JV.null


def m_removeListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "MyGraphicItemEventService" "listenerList") "remove_2" #[(<- JR.call l_listener "getClass_0" #[]), l_listener])
    pure JV.null


def m_fire_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_listeners : JV := (<- JR.call (<- JR.getStatic "MyGraphicItemEventService" "listenerList") "getListenerList_0" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i (<- JR.alen l_listeners))) then break
            if JR.truth (<- JR.eq (<- JR.aget l_listeners l_i) (<- JR.call (<- JR.aget l_listeners (<- JR.add l_i (JV.int 1))) "getClass_0" #[])) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyGraphicItemEventService" "SELECT")]) (JV.int 0)) then
                    let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "highlight_1" #[l_evt])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyGraphicItemEventService" "DESELECT")]) (JV.int 0)) then
                        let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "deselect_1" #[l_evt])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyGraphicItemEventService" "DELETE")]) (JV.int 0)) then
                            let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "delete_1" #[l_evt])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyGraphicItemEventService" "DUPLICATE")]) (JV.int 0)) then
                                let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "duplicate_1" #[l_evt])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_evt "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "MyGraphicItemEventService" "ROTATE")]) (JV.int 0)) then
                                    let _ := (<- JR.call ((<- JR.aget l_listeners (<- JR.add l_i (JV.int 1)))) "rotate_1" #[l_evt])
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
    name := "MyGraphicItemEventService",
    javaName := "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("listenerList", JV.null), ("DELETE", (JV.str "delete")), ("DESELECT", (JV.str "deselect")), ("SELECT", (JV.str "select")), ("DUPLICATE", (JV.str "duplicate")), ("ROTATE", (JV.str "rotate"))],
    methods := #[
        ("addListener_1", #["MyGraphicItemEventListener"], true, m_addListener_1), 
        ("removeListener_1", #["MyGraphicItemEventListener"], true, m_removeListener_1), 
        ("fire_1", #["MyGraphicItemEvent"], true, m_fire_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MyGraphicItemEventService


