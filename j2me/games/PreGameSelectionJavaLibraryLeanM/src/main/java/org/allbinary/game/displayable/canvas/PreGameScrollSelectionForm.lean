-- Generated Code Do Not Modify
-- package org.allbinary.game.displayable.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PreGameScrollSelectionForm

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rectangle : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "ScrollCurrentSelectionForm" this "init_2" #[l_rectangle, (<- JR.getField (<- JR.callStatic "FormTypeFactory" "getInstance_0" #[]) "TEMP_HORIZONTAL_FORM")])
    pure JV.null


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_items : JV := (JR.arg jargs 1)
    let mut l_formPaintableFactory : JV := (JR.arg jargs 2)
    let mut l_backgroundBasicColor : JV := (JR.arg jargs 3)
    let mut l_foregroundBasicColor : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "ScrollCurrentSelectionForm" this #[l_title, l_items, l_formPaintableFactory, (JV.int 0), (JV.int 3), (JV.bool false), l_backgroundBasicColor, l_foregroundBasicColor]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PreGameScrollSelectionForm",
    javaName := "org.allbinary.game.displayable.canvas.PreGameScrollSelectionForm",
    super := "ScrollCurrentSelectionForm",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_1", #["J_org_allbinary_graphics_Rectangle"], false, m_init_1), 
        ("jinit_5", #["String", "ABCustomItemArr", "ItemPaintableFactory", "BasicColor", "BasicColor"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreGameScrollSelectionForm


