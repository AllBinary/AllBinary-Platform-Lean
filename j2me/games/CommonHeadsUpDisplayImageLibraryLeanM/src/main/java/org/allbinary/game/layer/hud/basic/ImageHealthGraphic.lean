-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.hud.basic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageHealthGraphic

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "drawImage_4" #[(<- JR.aget (<- JR.getField this "image") (<- JR.getInherited this "ImageHealthGraphic" "max")), (<- JR.getInherited this "ImageHealthGraphic" "x"), (<- JR.getInherited this "ImageHealthGraphic" "y"), (<- JR.getStatic "Anchor" "TOP_LEFT")])
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    let mut l_healthInterface : JV := (JR.arg jargs 1)
    let mut l_location : JV := (JR.asI (JR.arg jargs 2))
    let mut l_direction : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "HealthGraphic" this #[l_animationInterface, l_healthInterface, l_location, l_direction]
    let _ <- jfields this
    JR.setField this "image" (<- JR.newArray "L" 1 #[(<- JR.call (<- JR.getInherited this "ImageHealthGraphic" "healthInterface") "getMaxHealth_0" #[])])
    let mut l_imageCacheFactory : JV := (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    if true then
        let mut l_numOfHealth : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_numOfHealth (<- JR.getInherited this "ImageHealthGraphic" "max"))) then break
            JR.aset (<- JR.getField this "image") l_numOfHealth (<- JR.call l_imageCacheFactory "get_3" #[this, (<- JR.add l_numOfHealth (<- JR.mul (JV.int 1) (JV.int 10))), (JV.int 10)])
            l_numOfHealth := (JR.inc l_numOfHealth)
            pure ()
        pure ()
    if true then
        let mut l_numOfHealth : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.le l_numOfHealth (<- JR.getInherited this "ImageHealthGraphic" "max"))) then break
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_numOfHealth)) then break
                    let _ := (<- JR.call (<- JR.getInherited this "ImageHealthGraphic" "animationInterface") "paint_3" #[(<- JR.call (<- JR.aget (<- JR.getField this "image") l_numOfHealth) "getGraphics_0" #[]), (<- JR.mul l_numOfHealth (JV.int 10)), (JV.int 0)])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            l_numOfHealth := (JR.inc l_numOfHealth)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "ImageHealthGraphic",
    javaName := "org.allbinary.game.layer.hud.basic.ImageHealthGraphic",
    super := "HealthGraphic",
    interfaces := #[],
    isInterface := false,
    fields := #[("image", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_4", #["AnimationInterface", "HealthInterface", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageHealthGraphic


