-- Generated Code Do Not Modify
-- package org.allbinary.media.image.cache
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BufferedImageInfoFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BufferedImageInfoFactory" "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.asI (JR.arg jargs 0))
    let mut l_height : JV := (JR.asI (JR.arg jargs 1))
    let mut l_type : JV := (JR.asI (JR.arg jargs 2))
    let mut l_stringbuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringbuffer "appendint_1" #[l_width])
    let _ := (<- JR.call l_stringbuffer "appendint_1" #[l_height])
    let _ := (<- JR.call l_stringbuffer "appendint_1" #[l_type])
    let mut l_key : JV := (<- JR.call l_stringbuffer "toString_0" #[])
    let mut l_bufferedImageInfo : JV := (<- JR.call (<- JR.getStatic "BufferedImageInfoFactory" "hashMap") "get_1" #[l_key])
    if JR.truth (<- JR.eq l_bufferedImageInfo JV.null) then
        l_bufferedImageInfo := (<- JR.new "BufferedImageInfo" #[l_width, l_height, l_type])
        let _ := (<- JR.call (<- JR.getStatic "BufferedImageInfoFactory" "hashMap") "put_2" #[l_key, l_bufferedImageInfo])
        pure ()
    return l_bufferedImageInfo


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BufferedImageInfoFactory",
    javaName := "org.allbinary.media.image.cache.BufferedImageInfoFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("hashMap", JV.null)],
    methods := #[
        ("getInstance_3", #["int", "int", "int"], true, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BufferedImageInfoFactory


