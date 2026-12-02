-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.building
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BuildingInfoHudPaintable

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "HEALTH" (JV.str "Health:")
    JR.setField this "rtsLayer" (<- JR.getStatic "NullPathFindingLayer" "NULL_PATH_FINDING_LAYER")
    JR.setField this "currentHealth" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BuildingInfoHudPaintable" "instance" (<- JR.new "BuildingInfoHudPaintable" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BuildingInfoHudPaintable" "instance")


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    let mut l_totalLength : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "HEALTH") "length_0" #[]) (<- JR.call (<- JR.callStatic "MathUtil" "getInstance_0" #[]) "getTotalDigits_1" #[(<- JR.getField this "currentHealth")])))
    let _ := (<- JR.call (<- JR.getField this "maxHealthHud") "setX_1" #[(<- JR.add (<- JR.getInherited this "BuildingInfoHudPaintable" "textX") (<- JR.callStatic "MyFontProcessor" "defaultStringWidth_2" #[l_font, l_totalLength]))])
    JR.setInherited this "BuildingInfoHudPaintable" "myFontProcessor" (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[])
    pure JV.null


def m_setBasicColorP_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_basicColor : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "setBasicColorP_1" #[l_basicColor])
    let _ := (<- JR.call (<- JR.getField this "productivityHud") "setBasicColorP_1" #[l_basicColor])
    let _ := (<- JR.call (<- JR.getField this "efficiencyHud") "setBasicColorP_1" #[l_basicColor])
    let _ := (<- JR.call (<- JR.getField this "healthHud") "setBasicColorP_1" #[l_basicColor])
    let _ := (<- JR.call (<- JR.getField this "maxHealthHud") "setBasicColorP_1" #[l_basicColor])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "SelectionHudPaintable" this "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getInherited this "BuildingInfoHudPaintable" "myFontProcessor") "process_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "productivityHud") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "efficiencyHud") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "healthHud") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.getField this "maxHealthHud") "paint_1" #[l_graphics])
    let _ := (<- JR.call (<- JR.callInherited this "BuildingInfoHudPaintable" "getAnimationInterface_0" #[]) "paintXY_3" #[l_graphics, (<- JR.getInherited this "BuildingInfoHudPaintable" "imageX"), (<- JR.getInherited this "BuildingInfoHudPaintable" "y")])
    pure JV.null


def m_updateSelectionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buildingLayer : JV := (<- JR.getField this "rtsLayer")
    let _ := (<- JR.callInherited this "BuildingInfoHudPaintable" "setName_1" #[(<- JR.call l_buildingLayer "getName_0" #[])])
    let _ := (<- JR.callInherited this "BuildingInfoHudPaintable" "setAnimationInterface_1" #[(<- JR.call l_buildingLayer "getVerticleBuildAnimationInterface_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "productivityHud") "set_1" #[(<- JR.call l_buildingLayer "getProductivity_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "efficiencyHud") "set_1" #[(<- JR.div (<- JR.call l_buildingLayer "getEfficiency_0" #[]) (JV.int 100))])
    JR.setField this "currentHealth" (JR.asI (<- JR.call (<- JR.call l_buildingLayer "getHealthInterface_0" #[]) "getHealth_0" #[]))
    let _ := (<- JR.call (<- JR.getField this "healthHud") "set_1" #[(<- JR.getField this "currentHealth")])
    JR.setInherited this "BuildingInfoHudPaintable" "myFontProcessor" (<- JR.getInherited this "BuildingInfoHudPaintable" "updateMyFontProcessor")
    let _ := (<- JR.call (<- JR.getField this "maxHealthHud") "set_1" #[(<- JR.call (<- JR.call l_buildingLayer "getHealthInterface_0" #[]) "getMaxHealth_0" #[])])
    pure JV.null


def m_setRtsLayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsLayer : JV := (JR.arg jargs 0)
    JR.setField this "rtsLayer" l_rtsLayer
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SelectionHudPaintable" this #[]
    let _ <- jfields this
    let mut l_numberStringHudFactory : JV := (<- JR.callStatic "NumberStringHudFactory" "getInstance_0" #[])
    let mut l_productivityHud : JV := (<- JR.getField l_numberStringHudFactory "NULL_NUMBER_STRING_HUD")
    let mut l_efficiencyHud : JV := (<- JR.getField l_numberStringHudFactory "NULL_NUMBER_STRING_HUD")
    let mut l_healthHud : JV := (<- JR.getField l_numberStringHudFactory "NULL_NUMBER_STRING_HUD")
    let mut l_maxHealthHud : JV := (<- JR.getField l_numberStringHudFactory "NULL_NUMBER_STRING_HUD")
    try
        let mut l_basicHudFactory : JV := (<- JR.callStatic "BasicHudFactory" "getInstance_0" #[])
        let mut l_basicColor : JV := (<- JR.callInherited this "BuildingInfoHudPaintable" "getBasicColorP_0" #[])
        let mut l_textX : JV := (JR.asI (<- JR.getInherited this "BuildingInfoHudPaintable" "textX"))
        let mut l_y : JV := (JR.asI (<- JR.getInherited this "BuildingInfoHudPaintable" "y"))
        l_productivityHud := (<- JR.new "BuildingInfoHudPaintable_BuildingNumberHud" #[(JV.str "Productivity:"), (JV.int 999), l_basicHudFactory, l_basicColor, l_textX, l_y, (JV.int 1), (JV.int 0), (JV.bool true)])
        l_efficiencyHud := (<- JR.new "BuildingInfoHudPaintable_BuildingNumberHud" #[(JV.str "Efficiency:"), (JV.int 999), l_basicHudFactory, l_basicColor, l_textX, l_y, (JV.int 2), (JV.int 0), (JV.bool false)])
        l_healthHud := (<- JR.new "BuildingInfoHudPaintable_BuildingNumberHud" #[(<- JR.getField this "HEALTH"), (JV.int 99999), l_basicHudFactory, l_basicColor, l_textX, l_y, (JV.int 3), (JV.int 0), (JV.bool true)])
        l_maxHealthHud := (<- JR.new "BuildingInfoHudPaintable_BuildingNumberHud" #[(JV.str "/ "), (JV.int 99999), l_basicHudFactory, l_basicColor, l_textX, l_y, (JV.int 3), (<- JR.add (<- JR.call (<- JR.getField this "HEALTH") "length_0" #[]) (JV.int 1)), (JV.bool false)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    JR.setField this "productivityHud" l_productivityHud
    JR.setField this "efficiencyHud" l_efficiencyHud
    JR.setField this "healthHud" l_healthHud
    JR.setField this "maxHealthHud" l_maxHealthHud
    pure this

initialize JR.registerClass {
    name := "BuildingInfoHudPaintable",
    javaName := "org.allbinary.game.layer.building.BuildingInfoHudPaintable",
    super := "SelectionHudPaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("HEALTH", JV.null), ("productivityHud", JV.null), ("efficiencyHud", JV.null), ("healthHud", JV.null), ("maxHealthHud", JV.null), ("rtsLayer", JV.null), ("currentHealth", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("setBasicColorP_1", #["BasicColor"], false, m_setBasicColorP_1), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("updateSelectionInfo_0", #[], false, m_updateSelectionInfo_0), 
        ("setRtsLayer_1", #["PathFindingLayerInterface"], false, m_setRtsLayer_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingInfoHudPaintable


namespace jclass_BuildingInfoHudPaintable_BuildingNumberHud

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateMeasurement_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "positionBeforeMeasurement")) then
        let _ := (<- JR.callSuper "NumberStringHud" this "updateMeasurement_1" #[l_graphics])
        pure ()
    let mut l_font : JV := (<- JR.call l_graphics "getFont_0" #[])
    JR.setInherited this "BuildingInfoHudPaintable_BuildingNumberHud" "updateMaxWidth" (<- JR.add (<- JR.getField this "baseTextX") (<- JR.mul (<- JR.getField this "prefixLength") (<- JR.call l_font "getHeight_0" #[])))
    JR.setInherited this "BuildingInfoHudPaintable_BuildingNumberHud" "updateMaxHeight" (<- JR.add (<- JR.getField this "baseY") (<- JR.mul (<- JR.getField this "row") (<- JR.call l_font "getHeight_0" #[])))
    if JR.truth (<- JR.getField this "positionBeforeMeasurement") then
        let _ := (<- JR.callSuper "NumberStringHud" this "updateMeasurement_1" #[l_graphics])
        pure ()
    pure JV.null


def jinit_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_maximum : JV := (JR.asI (JR.arg jargs 1))
    let mut l_basicHudFactory : JV := (JR.arg jargs 2)
    let mut l_basicColor : JV := (JR.arg jargs 3)
    let mut l_baseTextX : JV := (JR.asI (JR.arg jargs 4))
    let mut l_baseY : JV := (JR.asI (JR.arg jargs 5))
    let mut l_row : JV := (JR.asI (JR.arg jargs 6))
    let mut l_prefixLength : JV := (JR.asI (JR.arg jargs 7))
    let mut l_positionBeforeMeasurement : JV := (JR.arg jargs 8)
    let _ <- JR.superInit "NumberStringHud" this #[l_label, l_maximum, (<- JR.getField l_basicHudFactory "ABSOLUTE"), (<- JR.getField l_basicHudFactory "HORIZONTAL"), (JV.int 0), l_basicColor]
    let _ <- jfields this
    JR.setField this "baseTextX" (JR.asI l_baseTextX)
    JR.setField this "baseY" (JR.asI l_baseY)
    JR.setField this "row" (JR.asI l_row)
    JR.setField this "prefixLength" (JR.asI l_prefixLength)
    JR.setField this "positionBeforeMeasurement" l_positionBeforeMeasurement
    pure this

initialize JR.registerClass {
    name := "BuildingInfoHudPaintable_BuildingNumberHud",
    javaName := "org.allbinary.game.layer.building.BuildingInfoHudPaintable$BuildingNumberHud",
    super := "NumberStringHud",
    interfaces := #[],
    isInterface := false,
    fields := #[("baseTextX", (JV.int 0)), ("baseY", (JV.int 0)), ("row", (JV.int 0)), ("prefixLength", (JV.int 0)), ("positionBeforeMeasurement", (JV.bool false))],
    statics := #[],
    methods := #[
        ("updateMeasurement_1", #["Graphics"], false, m_updateMeasurement_1), 
        ("jinit_9", #["String", "int", "BasicHudFactory", "BasicColor", "int", "int", "int", "int", "boolean"], false, jinit_9)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BuildingInfoHudPaintable_BuildingNumberHud


