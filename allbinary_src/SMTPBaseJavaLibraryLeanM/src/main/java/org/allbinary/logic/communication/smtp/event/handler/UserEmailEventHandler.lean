-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event.handler
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventHandler

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_receiveEmailInfo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 0)
    let mut l_emailInfo : JV := (JR.arg jargs 1)
    JR.setField this "userEmailEventNameData" l_userEmailEventNameData
    JR.setField this "emailInfo" l_emailInfo
    let _ := (<- JR.call this "fireEmailEvent_0" #[])
    pure JV.null


def m_addListener_1_BasicArrayList (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userEmailEventListenerInterface : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call this "addListener_1" #[l_userEmailEventListenerInterface])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_addListener_1_UserEmailEventListenerInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEventListenerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "emailVector") "add_1" #[l_emailEventListenerInterface])
    pure JV.null


def m_removeListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEventListenerInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "emailVector") "remove_1" #[l_emailEventListenerInterface])
    pure JV.null


def m_fireEmailEvent_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailEvent : JV := (<- JR.new "EmailEvent" #[this, (<- JR.getField this "userEmailEventNameData"), (<- JR.getField this "emailInfo"), (JV.int 0)])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "emailVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_emailEventListenerInterface : JV := (<- JR.call (<- JR.getField this "emailVector") "get_1" #[l_index])
            let _ := (<- JR.call l_emailEventListenerInterface "onEmailSendRequest_1" #[l_emailEvent])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "emailVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "UserEmailEventHandler",
    javaName := "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("emailVector", JV.null), ("emailInfo", JV.null), ("userEmailEventNameData", JV.null)],
    statics := #[],
    methods := #[
        ("receiveEmailInfo_2", #["UserEmailEventNameData", "EmailInfo"], false, m_receiveEmailInfo_2), 
        ("addListener_1", #["BasicArrayList"], false, m_addListener_1_BasicArrayList), 
        ("addListener_1", #["UserEmailEventListenerInterface"], false, m_addListener_1_UserEmailEventListenerInterface), 
        ("removeListener_1", #["UserEmailEventListenerInterface"], false, m_removeListener_1), 
        ("fireEmailEvent_0", #[], false, m_fireEmailEvent_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventHandler


