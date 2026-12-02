-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectionHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "y" (JR.asI (<- JR.add (<- JR.getField (<- JR.callStatic "CommonButtons" "getInstance_0" #[]) "STANDARD_BUTTON_SIZE") (JV.int 17)))
    JR.setField this "updateMyFontProcessor" (<- JR.new "UpdateMyFontProcessor" #[this])
    JR.setField this "myFontProcessor" (<- JR.getField this "updateMyFontProcessor")
    JR.setField this "basicColor" (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "BLACK")
    JR.setField this "name" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "animationInterface" (<- JR.call (<- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]) "getInstance_1" #[(JV.int 0)])
    JR.setField this "backgroundColor" (JR.asI (<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "GREY") "intValue_0" #[]))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let _ := (<- JR.call this "setHeight_1" #[(<- JR.add (<- JR.getField l_commonButtons "STANDARD_BUTTON_SIZE") (<- JR.call l_font "getHeight_0" #[]))])
    JR.setField this "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonButtons : JV := (<- JR.callStatic "CommonButtons" "getInstance_0" #[])
    let mut l_touchButtonLocationHelper : JV := (<- JR.new "TouchButtonLocationHelper" #[])
    let mut l_displayInfoSingleton : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "x" (JR.asI (<- JR.add (<- JR.getField l_commonButtons "STANDARD_BUTTON_SIZE") (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[])))
    JR.setField this "textX" (JR.asI (<- JR.add (<- JR.call this "getX_0" #[]) (JV.int 4)))
    JR.setField this "width" (JR.asI (<- JR.sub (<- JR.call l_displayInfoSingleton "getLastWidth_0" #[]) (<- JR.mul (<- JR.call this "getX_0" #[]) (JV.int 2))))
    JR.setField this "imageX" (JR.asI (<- JR.sub (<- JR.add (<- JR.call this "getWidth_0" #[]) (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[])) (JV.int 10)))
    JR.setField this "myFontProcessor" (<- JR.getField this "updateMyFontProcessor")
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_updateInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getPrimitiveLongUtil_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "primitiveLongUtil")


def m_setAnimationInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationInterface : JV := (JR.arg jargs 0)
    JR.setField this "animationInterface" l_animationInterface
    pure JV.null


def m_getAnimationInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "animationInterface")


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    JR.setField this "basicColor" l_basicColor
    let _ := (<- JR.call this "setColor_1" #[(<- JR.call l_basicColor "intValue_0" #[])])
    pure JV.null


def m_getBasicColorP_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "basicColor")


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "color" (JR.asI l_color)
    pure JV.null


def m_getColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "color"))


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "width"))


def m_setHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "height" (JR.asI l_height)
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "height"))


def m_getX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "x"))


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "myFontProcessor") "process_1" #[l_graphics])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.getField this "backgroundColor")])
    let _ := (<- JR.call l_graphics "drawRect_4" #[(<- JR.call this "getX_0" #[]), (<- JR.getField this "y"), (<- JR.call this "getWidth_0" #[]), (<- JR.call this "getHeight_0" #[])])
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call this "getColor_0" #[])])
    let _ := (<- JR.call l_graphics "drawString_4" #[(<- JR.call this "getName_0" #[]), (<- JR.getField this "textX"), (<- JR.getField this "y"), (JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InitUpdatePaintable" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "update_0" #[])
    JR.setField this "primitiveLongUtil" (<- JR.callStatic "PrimitiveLongUtil" "createPowerOfTen_1" #[(JV.int 10000)])
    pure this

initialize JR.registerClass {
    name := "SelectionHudPaintable",
    javaName := "org.allbinary.game.layer.SelectionHudPaintable",
    super := "InitUpdatePaintable",
    interfaces := #["UpdateMyFontInterface"],
    isInterface := false,
    fields := #[("y", (JV.int 0)), ("primitiveLongUtil", JV.null), ("updateMyFontProcessor", JV.null), ("myFontProcessor", JV.null), ("x", (JV.int 0)), ("textX", (JV.int 0)), ("imageX", (JV.int 0)), ("basicColor", JV.null), ("color", (JV.int 0)), ("width", (JV.int 0)), ("height", (JV.int 0)), ("name", JV.null), ("animationInterface", JV.null), ("backgroundColor", (JV.int 0))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("update_0", #[], false, m_update_0), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("updateInfo_0", #[], false, m_updateInfo_0), 
        ("getPrimitiveLongUtil_0", #[], false, m_getPrimitiveLongUtil_0), 
        ("setAnimationInterface_1", #["Animation"], false, m_setAnimationInterface_1), 
        ("getAnimationInterface_0", #[], false, m_getAnimationInterface_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("getBasicColorP_0", #[], false, m_getBasicColorP_0), 
        ("setColor_1", #["int"], false, m_setColor_1), 
        ("getColor_0", #[], false, m_getColor_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("setHeight_1", #["int"], false, m_setHeight_1), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getX_0", #[], false, m_getX_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectionHudPaintable


