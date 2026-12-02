-- Generated Code Do Not Modify
-- package org.allbinary.media.image.cache
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BufferedImagePoolSingleton

def jstaticinit0 (this : JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_STATIC_BLOCK : JV := (JV.str "Static Block")
    let mut l_instance : JV := (JV.str "BufferedImagePoolSingleton")
    try
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), l_instance, l_STATIC_BLOCK])
        JR.setStatic "BufferedImagePoolSingleton" "poolInterface" (<- JR.callStatic "PoolInterfaceFactory" "getInstance_3" #[(<- JR.new "BufferedImageCacheableFactory" #[]), (<- JR.getField (<- JR.callStatic "PoolTypeFactory" "getInstance_0" #[]) "VECTOR_POOL"), (<- JR.getField (<- JR.callStatic "CachePolicyFactory" "getInstance_0" #[]) "MAX_TIME_THOUSAND_MAX")])
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "END"), l_instance, l_STATIC_BLOCK])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), l_instance, l_STATIC_BLOCK, l_e])
            pure ()
        else
            throw jex0
    pure JV.null

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BufferedImagePoolSingleton" "poolInterface")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BufferedImagePoolSingleton",
    javaName := "org.allbinary.media.image.cache.BufferedImagePoolSingleton",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("poolInterface", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BufferedImagePoolSingleton


