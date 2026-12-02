-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputImageType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InputImageType" "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setStatic "InputImageType" "TYPE_VECTOR" (<- JR.new "BasicArrayListD" #[])
    JR.setStatic "InputImageType" "CAPTURE" (<- JR.new "InputImageType" #[(JV.str "Capture"), (JV.int 0)])
    JR.setStatic "InputImageType" "COMPARISON" (<- JR.new "InputImageType" #[(JV.str "Comparison"), (JV.int 1)])
    JR.setStatic "InputImageType" "MOTION" (<- JR.new "InputImageType" #[(JV.str "Motion"), (JV.int 2)])
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (JV.str "ImageType: ") (<- JR.call this "getName_0" #[]))


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageTypeString : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "InputImageType" "hashMap") "get_1" #[l_imageTypeString])


def m_getAllAsVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InputImageType" "TYPE_VECTOR")


def m_getIndex_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "index"))


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "index" (JR.asI l_index)
    let _ := (<- JR.call (<- JR.getStatic "InputImageType" "TYPE_VECTOR") "add_1" #[this])
    let _ := (<- JR.call (<- JR.getStatic "InputImageType" "hashMap") "put_2" #[(<- JR.call this "getName_0" #[]), this])
    pure this

initialize JR.registerClass {
    name := "InputImageType",
    javaName := "org.allbinary.input.media.image.InputImageType",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("index", (JV.int 0))],
    statics := #[("hashMap", JV.null), ("TYPE_VECTOR", JV.null), ("CAPTURE", JV.null), ("COMPARISON", JV.null), ("MOTION", JV.null)],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getInstance_1", #["String"], true, m_getInstance_1), 
        ("getAllAsVector_0", #[], true, m_getAllAsVector_0), 
        ("getIndex_0", #[], false, m_getIndex_0), 
        ("jinit_2", #["String", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputImageType


