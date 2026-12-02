-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorChooser

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jColorChooser1" (<- JR.new "JColorChooser" #[])
    let _ := (<- JR.callInherited this "ColorChooser" "setLayout_1" #[(<- JR.new "BorderLayout" #[])])
    let _ := (<- JR.callInherited this "ColorChooser" "add_2" #[(<- JR.getField this "jColorChooser1"), (<- JR.getStatic "BorderLayout" "CENTER")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "ColorChooser",
    javaName := "org.allbinary.graphics.j2me.workarea.color.ColorChooser",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("jColorChooser1", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorChooser


