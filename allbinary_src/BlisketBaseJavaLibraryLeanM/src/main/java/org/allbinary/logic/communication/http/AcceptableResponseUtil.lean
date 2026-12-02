-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AcceptableResponseUtil

def jstaticinit0 (this : JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "hashCode_1" #[(<- JR.getField (<- JR.callStatic "AcceptableResponseFactory" "getInstance_0" #[]) "HTML")])
    pure JV.null

def jfields (this : JV) : JM JV := do
    JR.setField this "candidateVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "tagNameVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AcceptableResponseUtil" "instance" (<- JR.new "AcceptableResponseUtil" #[])
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AcceptableResponseUtil" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "candidateVector") "get_1" #[l_index])


def m_getTagName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "tagNameVector") "get_1" #[l_index])


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "candidateVector") "size_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AcceptableResponseUtil",
    javaName := "org.allbinary.logic.communication.http.AcceptableResponseUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("candidateVector", JV.null), ("tagNameVector", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["int"], false, m_get_1), 
        ("getTagName_1", #["int"], false, m_getTagName_1), 
        ("size_0", #[], false, m_size_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AcceptableResponseUtil


