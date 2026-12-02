-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaData" "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "type")


def m_getExtension_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "extension")


def m_isConvertableTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaData : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.eq this (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "GIF")) (do pure (<- JR.eq l_mediaData (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG")))) then
        return (JV.bool true)
    return (JV.bool false)


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a_Name : JV := (JR.arg jargs 0)
    let mut l_mediaData : JV := (<- JR.call (<- JR.getStatic "MediaData" "hashMap") "get_1" #[l_a_Name])
    if JR.truth (<- JR.ne l_mediaData JV.null) then
        return l_mediaData
    else
        throw (<- JR.new "Exception" #[(JV.str "No Such MediaData")])
    pure JV.null


def m_getDefault_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaData" "hashMap")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a_Name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_a_Name
    JR.setField this "extension" (<- JR.concat (JV.str ".") (<- JR.getField this "name"))
    JR.setField this "type" (<- JR.getField (<- JR.callStatic "MediaTypeData" "getInstance_0" #[]) "NOT_RESIZABLE_MEDIA")
    let _ := (<- JR.call (<- JR.getStatic "MediaData" "hashMap") "put_2" #[l_a_Name, this])
    pure this

initialize JR.registerClass {
    name := "MediaData",
    javaName := "org.allbinary.logic.visual.media.MediaData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("type", JV.null), ("extension", JV.null)],
    statics := #[("hashMap", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("getExtension_0", #[], false, m_getExtension_0), 
        ("isConvertableTo_1", #["MediaData"], false, m_isConvertableTo_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("get_1", #["String"], true, m_get_1), 
        ("getDefault_0", #[], true, m_getDefault_0), 
        ("toHashMap_0", #[], true, m_toHashMap_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaData


