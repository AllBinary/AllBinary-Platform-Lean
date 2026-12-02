-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.pixel
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PixelDeltaFactory

def jstaticinit0 (this : JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_STATIC_BLOCK : JV := (JV.str "Static Block")
    let mut l_instance : JV := (JV.str "PixelDeltaFactory")
    try
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), l_instance, l_STATIC_BLOCK])
        JR.setStatic "PixelDeltaFactory" "cacheInterface" (<- JR.callStatic "CacheInterfaceFactory" "getInstance_2" #[(<- JR.getField (<- JR.callStatic "CacheTypeFactory" "getInstance_0" #[]) "CACHE"), (<- JR.getField (<- JR.callStatic "CachePolicyFactory" "getInstance_0" #[]) "THIRTY_MINUTES_TEN_THOUSAND_MAX")])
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


def m_getInstance_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rgb1 : JV := (JR.asI (JR.arg jargs 2))
    let mut l_rgb2 : JV := (JR.asI (JR.arg jargs 3))
    let mut l_point : JV := (<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[l_x, l_y])
    let mut l_colorDelta : JV := (<- JR.callStatic "ColorDeltaFactory" "getInstance_2" #[l_rgb1, l_rgb2])
    let mut l_pixelDelta : JV := (<- JR.call (<- JR.getStatic "PixelDeltaFactory" "cacheInterface") "get_1" #[(<- JR.callStatic "PixelDelta" "getKey_2" #[l_point, l_colorDelta])])
    if JR.truth (<- JR.eq l_pixelDelta JV.null) then
        l_pixelDelta := (<- JR.new "PixelDelta" #[l_point, l_colorDelta])
        pure ()
    return l_pixelDelta


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PixelDeltaFactory",
    javaName := "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("cacheInterface", JV.null)],
    methods := #[
        ("getInstance_4", #["int", "int", "int", "int"], true, m_getInstance_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PixelDeltaFactory


