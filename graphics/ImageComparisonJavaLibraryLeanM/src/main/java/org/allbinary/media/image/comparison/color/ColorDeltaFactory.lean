-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorDeltaFactory

def jstaticinit0 (this : JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_STATIC_BLOCK : JV := (JV.str "Static Block")
    let mut l_instance : JV := (JV.str "ColorDeltaFactory")
    try
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), l_instance, l_STATIC_BLOCK])
        JR.setStatic "ColorDeltaFactory" "cacheInterface" (<- JR.callStatic "CacheInterfaceFactory" "getInstance_2" #[(<- JR.getField (<- JR.callStatic "CacheTypeFactory" "getInstance_0" #[]) "CACHE"), (<- JR.getField (<- JR.callStatic "CachePolicyFactory" "getInstance_0" #[]) "THIRTY_MINUTES_TEN_THOUSAND_MAX")])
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
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    let _ <- jstaticinit0 JV.null
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rgb1 : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rgb2 : JV := (JR.asI (JR.arg jargs 1))
    let mut l_colorDelta : JV := (<- JR.call (<- JR.getStatic "ColorDeltaFactory" "cacheInterface") "get_1" #[(<- JR.callStatic "ColorDelta" "getKey_2" #[l_rgb1, l_rgb2])])
    if JR.truth (<- JR.eq l_colorDelta JV.null) then
        l_colorDelta := (<- JR.new "ColorDelta" #[l_rgb1, l_rgb2])
        pure ()
    return l_colorDelta


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorDeltaFactory",
    javaName := "org.allbinary.media.image.comparison.color.ColorDeltaFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("cacheInterface", JV.null)],
    methods := #[
        ("getInstance_2", #["int", "int"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorDeltaFactory


