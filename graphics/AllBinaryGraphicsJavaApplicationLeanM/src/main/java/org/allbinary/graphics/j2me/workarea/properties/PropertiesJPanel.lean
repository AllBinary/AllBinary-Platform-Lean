-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me.workarea.properties
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PropertiesJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_panel : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "add_1" #[l_panel])
    let _ := (<- JR.callInherited this "PropertiesJPanel" "repaint_0" #[])
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "workAreaPropertiesJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "modifierJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "copyVerticalJButton" (<- JR.new "JButton" #[])
    JR.setField this "copyHorizontalJButton" (<- JR.new "JButton" #[])
    JR.setField this "rotateJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "rotateJButton" (<- JR.new "JButton" #[])
    JR.setField this "angleJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jPanel7" (<- JR.new "JPanel" #[])
    JR.setField this "upJButton" (<- JR.new "JButton" #[])
    JR.setField this "downJButton" (<- JR.new "JButton" #[])
    JR.setField this "jPanel8" (<- JR.new "JPanel" #[])
    JR.setField this "leftJButton" (<- JR.new "JButton" #[])
    JR.setField this "rightJButton" (<- JR.new "JButton" #[])
    let _ := (<- JR.callInherited this "PropertiesJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 2), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "workAreaPropertiesJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[])])
    let _ := (<- JR.callInherited this "PropertiesJPanel" "add_1" #[(<- JR.getField this "workAreaPropertiesJPanel")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 6), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "copyVerticalJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "copyVerticalJButton") "setText_1" #[(JV.str "Copy Vertical")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "add_1" #[(<- JR.getField this "copyVerticalJButton")])
    let _ := (<- JR.call (<- JR.getField this "copyHorizontalJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "copyHorizontalJButton") "setText_1" #[(JV.str "Copy Horizontal")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "add_1" #[(<- JR.getField this "copyHorizontalJButton")])
    let _ := (<- JR.call (<- JR.getField this "rotateJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 2)])])
    let _ := (<- JR.call (<- JR.getField this "rotateJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "rotateJButton") "setText_1" #[(JV.str "Rotate")])
    let _ := (<- JR.call (<- JR.getField this "rotateJPanel") "add_1" #[(<- JR.getField this "rotateJButton")])
    let _ := (<- JR.call (<- JR.getField this "angleJTextField") "setText_1" #[(JV.str "Angle")])
    let _ := (<- JR.call (<- JR.getField this "rotateJPanel") "add_1" #[(<- JR.getField this "angleJTextField")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "add_1" #[(<- JR.getField this "rotateJPanel")])
    let _ := (<- JR.call (<- JR.getField this "jPanel7") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 2)])])
    let _ := (<- JR.call (<- JR.getField this "upJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "upJButton") "setText_1" #[(JV.str "Up")])
    let _ := (<- JR.call (<- JR.getField this "jPanel7") "add_1" #[(<- JR.getField this "upJButton")])
    let _ := (<- JR.call (<- JR.getField this "downJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "downJButton") "setText_1" #[(JV.str "Down")])
    let _ := (<- JR.call (<- JR.getField this "jPanel7") "add_1" #[(<- JR.getField this "downJButton")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "add_1" #[(<- JR.getField this "jPanel7")])
    let _ := (<- JR.call (<- JR.getField this "jPanel8") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 2)])])
    let _ := (<- JR.call (<- JR.getField this "leftJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "leftJButton") "setText_1" #[(JV.str "Left")])
    let _ := (<- JR.call (<- JR.getField this "jPanel8") "add_1" #[(<- JR.getField this "leftJButton")])
    let _ := (<- JR.call (<- JR.getField this "rightJButton") "setFont_1" #[(<- JR.new "Font" #[(JV.str "Dialog"), (JV.int 0), (JV.int 10)])])
    let _ := (<- JR.call (<- JR.getField this "rightJButton") "setText_1" #[(JV.str "Right")])
    let _ := (<- JR.call (<- JR.getField this "jPanel8") "add_1" #[(<- JR.getField this "rightJButton")])
    let _ := (<- JR.call (<- JR.getField this "modifierJPanel") "add_1" #[(<- JR.getField this "jPanel8")])
    let _ := (<- JR.callInherited this "PropertiesJPanel" "add_1" #[(<- JR.getField this "modifierJPanel")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "PropertiesJPanel",
    javaName := "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("rotateJButton", JV.null), ("copyVerticalJButton", JV.null), ("leftJButton", JV.null), ("rotateJPanel", JV.null), ("angleJTextField", JV.null), ("workAreaPropertiesJPanel", JV.null), ("modifierJPanel", JV.null), ("upJButton", JV.null), ("jPanel8", JV.null), ("downJButton", JV.null), ("jPanel7", JV.null), ("rightJButton", JV.null), ("copyHorizontalJButton", JV.null)],
    statics := #[],
    methods := #[
        ("set_1", #["JPanel"], false, m_set_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PropertiesJPanel


