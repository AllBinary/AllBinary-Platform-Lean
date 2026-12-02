-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.queue
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicEmailQueue

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicEmailQueue" "instance" (<- JR.new "BasicEmailQueue" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "BasicEmailQueue" "basicEmailQueue") JV.null) then
        JR.setStatic "BasicEmailQueue" "basicEmailQueue" (<- JR.new "BasicEmailQueue" #[])
        pure ()
    return (<- JR.getStatic "BasicEmailQueue" "basicEmailQueue")


def m_offer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "offer_1" #[l_emailInterface])
    let _ := (<- JR.call this "post_1" #[l_emailInterface])
    return (JV.bool true)


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "remove_1" #[l_emailInterface])
    pure JV.null


def m_remove_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_post_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call this "send_1" #[l_emailInterface]) then
        let _ := (<- JR.call this "remove_1" #[l_emailInterface])
        let _ := (<- JR.call this "processAllUnsent_0" #[])
        pure ()
    pure JV.null


def m_processAllUnsent_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "BasicEmailQueue" "queueVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_emailInterface : JV := (<- JR.call (<- JR.getInherited this "BasicEmailQueue" "queueVector") "get_1" #[l_index])
            if JR.truth (<- JR.call this "send_1" #[l_emailInterface]) then
                let _ := (<- JR.call this "remove_1" #[l_emailInterface])
                let _ := (<- JR.call this "processAllUnsent_0" #[])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_send_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_emailInterface : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Sending: ") (<- JR.call l_emailInterface "log_0" #[])), this, (JV.str "send")])
            pure ()
        let _ := (<- JR.callStatic "Transport" "send_1" #[(<- JR.call l_emailInterface "getMimeMessage_0" #[])])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Email Send Debug: ") (<- JR.call l_emailInterface "getDebugInfo_0" #[])), this, (JV.str "send")])
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Failed Email Send Debug: ") (<- JR.call l_emailInterface "getDebugInfo_0" #[])), this, (JV.str "send"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicQueue" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicEmailQueue",
    javaName := "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue",
    super := "BasicQueue",
    interfaces := #["EmailQueueInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null), ("basicEmailQueue", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("offer_1", #["EmailInterface"], false, m_offer_1), 
        ("remove_1", #["EmailInterface"], false, m_remove_1), 
        ("remove_0", #[], false, m_remove_0), 
        ("post_1", #["EmailInterface"], false, m_post_1), 
        ("processAllUnsent_0", #[], false, m_processAllUnsent_0), 
        ("send_1", #["EmailInterface"], false, m_send_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicEmailQueue


