-- Generated Code Do Not Modify
-- package org.allbinary.game.displayable.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PreGameSelectorPaintable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "canvasDrawLineString" (<- JR.new "CanvasDrawLineString" #[(<- JR.call l_displayInfo "getLastHalfWidth_0" #[]), (JV.int 0)])
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let _ := (<- JR.call l_graphics "setColor_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "BasicColorFactory" "getInstance_0" #[]) "WHITE") "intValue_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "canvasDrawLineString") "paint_3" #[l_graphics, (<- JR.getField this "title"), (JV.int 0)])
    let _ := (<- JR.call (<- JR.call this "getPreGameSelectionForm_0" #[]) "paint_1" #[l_graphics])
    pure JV.null


def m_getPreGameSelectionForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "preGameScrollSelectionForm")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    let mut l_preGameScrollSelectionForm : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "InitUpdatePaintable" this #[]
    let _ <- jfields this
    JR.setField this "title" l_title
    let mut l_displayInfo : JV := (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "canvasDrawLineString" (<- JR.new "CanvasDrawLineString" #[(<- JR.call l_displayInfo "getLastHalfWidth_0" #[]), (JV.int 0)])
    JR.setField this "preGameScrollSelectionForm" l_preGameScrollSelectionForm
    pure this

initialize JR.registerClass {
    name := "PreGameSelectorPaintable",
    javaName := "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable",
    super := "InitUpdatePaintable",
    interfaces := #[],
    isInterface := false,
    fields := #[("title", JV.null), ("canvasDrawLineString", JV.null), ("preGameScrollSelectionForm", JV.null)],
    statics := #[],
    methods := #[
        ("update_0", #[], false, m_update_0), 
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("getPreGameSelectionForm_0", #[], false, m_getPreGameSelectionForm_0), 
        ("jinit_2", #["String", "PreGameScrollSelectionForm"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PreGameSelectorPaintable


