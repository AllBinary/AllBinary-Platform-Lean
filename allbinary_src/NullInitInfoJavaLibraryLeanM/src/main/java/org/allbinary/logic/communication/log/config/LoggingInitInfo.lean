-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LoggingInitInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        JR.setStatic "LoggingInitInfo" "hasRead" (JV.bool false)
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def m_read_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    pure JV.null


def m_setHasRead_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setStatic "LoggingInitInfo" "hasRead" l_value
    pure JV.null


def m_updateIfNeeded_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.getStatic "LoggingInitInfo" "hasRead")) then
        let _ := (<- JR.callStatic "LoggingInitInfo" "read_0" #[])
        JR.setStatic "LoggingInitInfo" "hasRead" (JV.bool true)
        if JR.truth (<- JR.eq (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList") JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "Read Failed")])
        pure ()
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (JV.bool true)
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            return (JV.bool false)
        else
            throw jex2
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logConfigInfoList : JV := (JR.arg jargs 0)
    JR.setStatic "LoggingInitInfo" "logConfigInfoList" l_logConfigInfoList
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "LoggingInitInfo" "updateIfNeeded_0" #[])
    return (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList")


def m_getTypeList_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "LoggingInitInfo" "updateIfNeeded_0" #[])
    let mut l_allLogTypeVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_logConfigInfo : JV := (<- JR.aget (<- JR.getField (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList") "objectArray") l_index)
            let mut l_logTypeVector : JV := (<- JR.call l_logConfigInfo "getTypeVector_0" #[])
            if JR.truth (<- JR.call l_logConfigInfo "isEnabled_0" #[]) then
                let _ := (<- JR.call l_allLogTypeVector "addAllList_1" #[l_logTypeVector])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_allLogTypeVector


def m_getNumberOfLogConfigs_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList") "size_0" #[]))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return JV.null
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            return (JV.str "Error")
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LoggingInitInfo",
    javaName := "org.allbinary.logic.communication.log.config.LoggingInitInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("logConfigInfoList", JV.null), ("hasRead", (JV.bool false))],
    methods := #[
        ("write_0", #[], true, m_write_0), 
        ("read_0", #[], true, m_read_0), 
        ("setHasRead_1", #["boolean"], true, m_setHasRead_1), 
        ("updateIfNeeded_0", #[], true, m_updateIfNeeded_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("set_1", #["BasicArrayList"], true, m_set_1), 
        ("get_0", #[], true, m_get_0), 
        ("getTypeList_0", #[], true, m_getTypeList_0), 
        ("getNumberOfLogConfigs_0", #[], false, m_getNumberOfLogConfigs_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LoggingInitInfo


