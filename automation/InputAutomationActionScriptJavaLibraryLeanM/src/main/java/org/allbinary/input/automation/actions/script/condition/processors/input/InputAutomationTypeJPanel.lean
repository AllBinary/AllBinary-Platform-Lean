-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InputAutomationTypeJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInputAutomationTypeJComboBox_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationTypeJComboBox")


def m_setInputAutomationTypeJComboBox_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationTypeJComboBox : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationTypeJComboBox" l_inputAutomationTypeJComboBox
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "inputAutomationTypeJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "setModel_1" #[(<- JR.new "DefaultComboBoxModel" #[(<- JR.arrayOf "L" #[(JV.str "DirectX"), (JV.str "DirectX 8"), (JV.str "Low Level"), (JV.str "Java Robot")])])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Input Type:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "InputAutomationTypeJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (JV.int 0), (JV.int 98), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "InputAutomationTypeJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("inputAutomationTypeJComboBox", JV.null), ("jLabel1", JV.null)],
    statics := #[],
    methods := #[
        ("getInputAutomationTypeJComboBox_0", #[], false, m_getInputAutomationTypeJComboBox_0), 
        ("setInputAutomationTypeJComboBox_1", #["JComboBox"], false, m_setInputAutomationTypeJComboBox_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InputAutomationTypeJPanel


