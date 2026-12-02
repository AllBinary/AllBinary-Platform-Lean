-- Generated Code Do Not Modify
-- package org.allbinary.data.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ResourceUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "context" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setField this "resources" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashtable_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ResourceUtil" "instance" (<- JR.new "ResourceUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ResourceUtil" "instance")


def m_setLoadingPaths_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_ext : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "NOT_IMPLEMENTED"), this, (JV.str "setLoadingPaths")])
    pure JV.null


def m_getContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "context")


def m_setContextFromActivity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    JR.setField this "context" l_activity
    pure JV.null


def m_setContext_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aContext : JV := (JR.arg jargs 0)
    JR.setField this "context" l_aContext
    pure JV.null


def m_getResourceId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_value : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_resource])
    if JR.truth (<- JR.ne (<- JR.callStatic "DebugFactory" "getInstance_0" #[]) (<- JR.callStatic "NoDebug" "getInstance_0" #[])) then
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[l_resource]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")]) "append_1" #[(<- JR.call l_value "toString_0" #[])]) "toString_0" #[]), this, (JV.str "getResourceId")])
        pure ()
    return l_value


def m_addResource_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne (<- JR.callStatic "DebugFactory" "getInstance_0" #[]) (<- JR.callStatic "NoDebug" "getInstance_0" #[])) then
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[l_resource]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")]) "append_1" #[(<- JR.call l_value "toString_0" #[])]) "toString_0" #[]), this, (JV.str "addResource")])
        if JR.truth (<- JR.call this "containsDuplicate_2" #[l_resource, l_value]) then
            let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Found Duplicate Resource: ")]) "append_1" #[l_resource]) "toString_0" #[]), this])
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[l_resource, l_value])
    pure JV.null


def m_containsDuplicate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_objectArray : JV := (<- JR.call (<- JR.callStatic "HashtableUtil" "getInstance_0" #[]) "getKeysAsArray_1" #[(<- JR.getField this "hashMap")])
    if true then
        let mut l_index : JV := (JR.asI (<- JR.alen l_objectArray))
        repeat
            let jtemp19 : JV := (JR.dec l_index)
            l_index := jtemp19
            
            if !(JR.truth (<- JR.ge jtemp19 (JV.int 0))) then break
            let mut l_integer : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[(<- JR.aget l_objectArray l_index)])
            if JR.truth (<- JR.ne l_resource (<- JR.aget l_objectArray l_index)) then
                if JR.truth (<- JR.ne l_value l_integer) then
                    if JR.truth (<- JR.eq (<- JR.call l_value "intValue_0" #[]) (<- JR.call l_integer "intValue_0" #[])) then
                        return (JV.bool true)
                    pure ()
                pure ()
            pure ()
        pure ()
    return (JV.bool false)


def m_setResources_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resources : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Resource Loader: ")]) "append_1" #[(<- JR.call (<- JR.call l_resources "getClass_0" #[]) "getName_0" #[])]) "toString_0" #[]), this, (JV.str "setResources")])
    JR.setField this "resources" l_resources
    pure JV.null


def m_getResourceAsStream_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_integer : JV := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_resource])
    let mut l_id : JV := (JR.asI (<- JR.call l_integer "intValue_0" #[]))
    let mut l_resources : JV := ((<- JR.getField this "resources"))
    let mut l_inputStream : JV := (<- JR.call l_resources "openRawResource_1" #[l_id])
    if JR.truth (<- JR.ne l_inputStream JV.null) then
        return l_inputStream
    return l_inputStream


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResourceUtil",
    javaName := "org.allbinary.data.resource.ResourceUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("context", JV.null), ("resources", JV.null), ("hashMap", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setLoadingPaths_2", #["String", "String"], false, m_setLoadingPaths_2), 
        ("getContext_0", #[], false, m_getContext_0), 
        ("setContextFromActivity_1", #["Activity"], false, m_setContextFromActivity_1), 
        ("setContext_1", #["Context"], false, m_setContext_1), 
        ("getResourceId_1", #["String"], false, m_getResourceId_1), 
        ("addResource_2", #["String", "Integer"], false, m_addResource_2), 
        ("containsDuplicate_2", #["String", "Integer"], false, m_containsDuplicate_2), 
        ("setResources_1", #["Resources"], false, m_setResources_1), 
        ("getResourceAsStream_1", #["String"], false, m_getResourceAsStream_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResourceUtil


