-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.hud.basic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VelocityWidget

def jfields (this : JV) : JM JV := do
    JR.setField this "KILOMETERS_PER_HOUR_STR" (<- JR.arrayOf "C" #[(JV.char 32), (JV.char 107), (JV.char 109), (JV.char 47), (JV.char 104)])
    JR.setField this "totalChars" (JR.asI (<- JR.alen (<- JR.getField this "KILOMETERS_PER_HOUR_STR")))
    JR.setField this "string" (<- JR.getField (<- JR.callStatic "PrimitiveLongSingleton" "getInstance_0" #[]) "ZERO")
    JR.setField this "totalDigits" (JR.asI (JV.int 1))
    JR.setField this "offset" (JR.asI (JV.int 0))
    JR.setField this "offset2" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setInherited this "VelocityWidget" "updateMaxWidth" (<- JR.mul (<- JR.call l_font "getSize_0" #[]) ((<- JR.add (<- JR.add (JV.int 5) (<- JR.call (<- JR.callStatic "MathUtil" "getInstance_0" #[]) "getTotalDigits_1" #[(<- JR.getField this "powerOfTenVelocity")])) (JV.int 1))))
    let _ := (<- JR.callSuper "BasicHud" this "updateMeasurement_1" #[l_graphics])
    JR.setField this "offset" (JR.asI (<- JR.add (<- JR.callStatic "MyFontProcessor" "defaultStringWidth_2" #[l_font, (<- JR.call (<- JR.getField this "primitiveLongUtil") "getMaxDigits_0" #[])]) (<- JR.callStatic "MyFontProcessor" "defaultStringWidth_2" #[l_font, (JV.int 2)])))
    JR.setField this "offset2" (JR.asI (<- JR.sub (<- JR.sub (<- JR.getField this "offset") (<- JR.callStatic "MyFontProcessor" "defaultStringWidth_2" #[l_font, (<- JR.getField this "totalDigits")])) (<- JR.callStatic "MyFontProcessor" "defaultStringWidth_2" #[l_font, (JV.int 2)])))
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "velocity"))


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "set_1" #[(<- JR.add (<- JR.getField this "velocity") l_value)])
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_lastVelocity : JV := (JR.asI (<- JR.getField this "velocity"))
    JR.setField this "velocity" (JR.asI l_value)
    if JR.truth (<- JR.gt (<- JR.getField this "velocity") (<- JR.getField this "maxVelocity")) then
        JR.setField this "velocity" (JR.asI (JV.int 0))
        pure ()
    if JR.truth (<- JR.ne l_lastVelocity (<- JR.getField this "velocity")) then
        JR.setField this "string" (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCharArray_1" #[(<- JR.mul (<- JR.getField this "velocity") (JV.int 18))])
        if JR.truth (<- JR.call (<- JR.callStatic "OpenGLFeatureUtil" "getInstance_0" #[]) "isAnyThreed_0" #[]) then
            JR.setField this "totalDigits" (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCurrentTotalDigits_0" #[]) (JV.int 1)))
            pure ()
        else
            JR.setField this "totalDigits" (JR.asI (<- JR.call (<- JR.getField this "primitiveLongUtil") "getCurrentTotalDigits_0" #[]))
            pure ()
        JR.setInherited this "VelocityWidget" "myFontProcessor" (<- JR.getInherited this "VelocityWidget" "updateMyFontProcessor")
        pure ()
    pure JV.null


def m_reduce_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call this "set_1" #[(<- JR.sub (<- JR.getField this "velocity") l_value)])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BasicHud" this "paintDXY_9" #[l_graphics, (<- JR.getField this "string"), (JV.int 0), (<- JR.getField this "totalDigits"), (<- JR.getField this "KILOMETERS_PER_HOUR_STR"), (JV.int 0), (<- JR.getField this "totalChars"), (<- JR.getField this "offset2"), (<- JR.getField this "offset")])
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_powerOfTenVelocity : JV := (JR.asI (JR.arg jargs 0))
    let mut l_location : JV := (JR.asI (JR.arg jargs 1))
    let mut l_direction : JV := (JR.asI (JR.arg jargs 2))
    let mut l_basicColor : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "BasicHud" this #[l_location, l_direction, (JV.int 2), l_basicColor]
    let _ <- jfields this
    JR.setField this "powerOfTenVelocity" (JR.asI l_powerOfTenVelocity)
    JR.setField this "maxVelocity" (JR.asI l_powerOfTenVelocity)
    JR.setField this "velocity" (JR.asI (JV.int 0))
    JR.setField this "primitiveLongUtil" (<- JR.callStatic "PrimitiveLongUtil" "createPowerOfTen_1" #[l_powerOfTenVelocity])
    JR.setInherited this "VelocityWidget" "updateMaxHeight" (JV.int 14)
    pure this

initialize JR.registerClass {
    name := "VelocityWidget",
    javaName := "org.allbinary.game.layer.hud.basic.VelocityWidget",
    super := "BasicHud",
    interfaces := #[],
    isInterface := false,
    fields := #[("KILOMETERS_PER_HOUR_STR", JV.null), ("totalChars", (JV.int 0)), ("velocity", (JV.int 0)), ("maxVelocity", (JV.int 0)), ("string", JV.null), ("totalDigits", (JV.int 0)), ("powerOfTenVelocity", (JV.int 0)), ("primitiveLongUtil", JV.null), ("offset", (JV.int 0)), ("offset2", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("get_0", #[], false, m_get_0), 
        ("add_1", #["int"], false, m_add_1), 
        ("set_1", #["int"], false, m_set_1), 
        ("reduce_1", #["int"], false, m_reduce_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_4", #["int", "int", "int", "BasicColor"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VelocityWidget


