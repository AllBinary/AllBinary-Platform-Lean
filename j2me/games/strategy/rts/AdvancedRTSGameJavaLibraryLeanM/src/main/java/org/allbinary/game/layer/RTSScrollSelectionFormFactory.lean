-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSScrollSelectionFormFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_formLabel : JV := (JR.arg jargs 0)
    let mut l_items : JV := (JR.arg jargs 1)
    let mut l_basicColorFactory : JV := (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[])
    let mut l_touchButtonLocationHelper : JV := (<- JR.new "TouchButtonLocationHelper" #[])
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    let mut l_menuX : JV := (JR.asI (<- JR.add (<- JR.getField (<- JR.callStatic "CommonButtons" "getInstance_0" #[]) "STANDARD_BUTTON_SIZE") (<- JR.call l_touchButtonLocationHelper "getColumnsRemainderHalf_0" #[])))
    let mut l_width : JV := (JR.asI (<- JR.sub (<- JR.call l_displayInfo "getLastWidth_0" #[]) ((<- JR.mul l_menuX (JV.int 2)))))
    let mut l_menuRectangle : JV := (<- JR.new "Rectangle" #[(<- JR.call (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "createXY_2" #[l_menuX, (JV.int 16)]), l_width, (<- JR.getField (<- JR.callStatic "CommonButtons" "getInstance_0" #[]) "STANDARD_BUTTON_SIZE")])
    return (<- JR.callStatic "MultipleScrollSelectionHorizontalForm" "createForm_7" #[l_formLabel, l_items, l_menuRectangle, (<- JR.getField (<- JR.callStatic "FormTypeFactory" "getInstance_0" #[]) "HORIZONTAL_FORM"), (JV.int 0), (<- JR.getField l_basicColorFactory "BLACK"), (<- JR.getField l_basicColorFactory "WHITE")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSScrollSelectionFormFactory",
    javaName := "org.allbinary.game.layer.RTSScrollSelectionFormFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_2", #["String", "ABCustomItemArr"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSScrollSelectionFormFactory


