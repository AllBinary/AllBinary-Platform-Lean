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
    JR.setStatic "LoggingInitInfo" "PACKAGE" (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH")
    pure JV.null


def m_getDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) (<- JR.getStatic "LoggingInitInfo" "PACKAGE"))
    let mut l_FILEABPATH : JV := (<- JR.new "AbPath" #[l_path, (<- JR.getStatic "LoggingInitInfo" "INITFILENAME")])
    let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[l_FILEABPATH])
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.new "AbFileLocalInputStream" #[l_file])])
    return l_document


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
        let mut l_document : JV := (<- JR.callStatic "LoggingInitInfo" "getDoc_0" #[])
        let mut l_logConfigsNodeList : JV := (<- JR.call l_document "getElementsByTagName_1" #[(<- JR.getField (<- JR.callStatic "LogConfigsData" "getInstance_0" #[]) "NAME")])
        let mut l_logConfigsNode : JV := (<- JR.call l_logConfigsNodeList "item_1" #[(JV.int 0)])
        let mut l_logConfigNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodes_2" #[(<- JR.getField (<- JR.callStatic "LogConfigData" "getInstance_0" #[]) "NAME"), (<- JR.call l_logConfigsNode "getChildNodes_0" #[])])
        JR.setStatic "LoggingInitInfo" "logConfigInfoList" (<- JR.new "BasicArrayListD" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_logConfigNodeVector "size_0" #[]))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_node : JV := (<- JR.call l_logConfigNodeVector "get_1" #[l_i])
                let mut l_logConfigInfo : JV := (<- JR.new "LogConfig" #[l_node])
                let _ := (<- JR.call (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList") "add_1" #[l_logConfigInfo])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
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
    let mut l_logConfigInfoVector : JV := (JR.arg jargs 0)
    JR.setStatic "LoggingInitInfo" "logConfigInfoList" l_logConfigInfoVector
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "LoggingInitInfo" "updateIfNeeded_0" #[])
    return (<- JR.getStatic "LoggingInitInfo" "logConfigInfoList")


def m_getTypeNameList_0 (this : JV) (jargs : Array JV) : JM JV := do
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
        let mut l_document : JV := (<- JR.callStatic "LoggingInitInfo" "getDoc_0" #[])
        return (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])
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
    statics := #[("INITFILENAME", (JV.str "logConfig.xml")), ("PACKAGE", JV.null), ("logConfigInfoList", JV.null), ("hasRead", (JV.bool false))],
    methods := #[
        ("getDoc_0", #[], true, m_getDoc_0), 
        ("write_0", #[], true, m_write_0), 
        ("read_0", #[], true, m_read_0), 
        ("setHasRead_1", #["boolean"], true, m_setHasRead_1), 
        ("updateIfNeeded_0", #[], true, m_updateIfNeeded_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("set_1", #["BasicArrayList"], true, m_set_1), 
        ("get_0", #[], true, m_get_0), 
        ("getTypeNameList_0", #[], true, m_getTypeNameList_0), 
        ("getTypeList_0", #[], true, m_getTypeList_0), 
        ("getNumberOfLogConfigs_0", #[], false, m_getNumberOfLogConfigs_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LoggingInitInfo


