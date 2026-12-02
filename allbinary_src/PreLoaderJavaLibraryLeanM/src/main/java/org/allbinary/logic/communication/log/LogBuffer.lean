-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogBuffer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_log : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logEntryVector") "add_1" #[l_log])
    pure JV.null


def m_logAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "logEntryVector") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_log : JV := (<- JR.call (<- JR.getField this "logEntryVector") "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putL_1" #[l_log])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "logEntryVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "LogBuffer",
    javaName := "org.allbinary.logic.communication.log.LogBuffer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("logEntryVector", JV.null)],
    statics := #[],
    methods := #[
        ("add_1", #["Log"], false, m_add_1), 
        ("logAll_0", #[], false, m_logAll_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogBuffer


