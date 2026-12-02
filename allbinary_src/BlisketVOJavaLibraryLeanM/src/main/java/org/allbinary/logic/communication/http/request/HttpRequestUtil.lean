-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HttpRequestUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HttpRequestUtil" "instance" (<- JR.new "HttpRequestUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HttpRequestUtil" "instance")


def m_getLastSeparatorIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requestPath : JV := (JR.arg jargs 0)
    let mut l_beginIndex : JV := (JR.asI (<- JR.call l_requestPath "lastIndexOf_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")]))
    if JR.truth (<- JR.lt l_beginIndex (JV.int 0)) then
        l_beginIndex := (JR.asI (<- JR.call l_requestPath "lastIndexOf_1" #[(JV.str "\\")]))
        pure ()
    return (JR.asI l_beginIndex)


def m_generateFileName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requestPath : JV := (JR.arg jargs 0)
    let mut l_beginIndex : JV := (JR.asI (<- JR.call this "getLastSeparatorIndex_1" #[l_requestPath]))
    if JR.truth (<- JR.lt l_beginIndex (JV.int 0)) then
        return l_requestPath
    else
        return (<- JR.call l_requestPath "substring_1" #[(<- JR.add l_beginIndex (JV.int 1))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HttpRequestUtil",
    javaName := "org.allbinary.logic.communication.http.request.HttpRequestUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getLastSeparatorIndex_1", #["String"], false, m_getLastSeparatorIndex_1), 
        ("generateFileName_1", #["String"], false, m_generateFileName_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HttpRequestUtil


