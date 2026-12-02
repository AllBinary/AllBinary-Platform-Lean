-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "canvasStrings" (<- JR.callStatic "CanvasStrings" "getInstance_0" #[])
    JR.setField this "isDrawn" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.getField this "isDrawn")) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "canvasStrings") "PAINT")])
        let _ := (<- JR.call l_graphics "drawImage_6" #[(<- JR.getField this "bufferedImage"), (JV.int 0), (JV.int 0), (<- JR.call (<- JR.getField this "bufferedImage") "getWidth_1" #[JV.null]), (<- JR.call (<- JR.getField this "bufferedImage") "getHeight_1" #[JV.null]), JV.null])
        JR.setField this "isDrawn" (JV.bool true)
        pure ()
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ImageJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 400), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 300), (<- JR.getStatic "Short" "MAX_VALUE")])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "bufferedImage" l_bufferedImage
    let _ := (<- JR.callInherited this "ImageJPanel" "setSize_2" #[(<- JR.call (<- JR.getField this "bufferedImage") "getWidth_1" #[JV.null]), (<- JR.call (<- JR.getField this "bufferedImage") "getHeight_1" #[JV.null])])
    pure this

initialize JR.registerClass {
    name := "ImageJPanel",
    javaName := "org.allbinary.image.gui.ImageJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("canvasStrings", JV.null), ("isDrawn", (JV.bool false)), ("bufferedImage", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_1", #["BufferedImage"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageJPanel


