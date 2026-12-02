-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AlwaysActionScriptConditionJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "alwaysActionScriptConditionInterface") "isIsOn_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "alwaysJComboBox") "setSelectedIndex_1" #[(JV.int 0)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "alwaysJComboBox") "setSelectedIndex_1" #[(JV.int 1)])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "alwaysActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "alwaysJComboBox") "getSelectedIndex_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "alwaysActionScriptConditionInterface") "setIsOn_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "alwaysActionScriptConditionInterface") "setIsOn_1" #[(JV.bool false)])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "alwaysActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_getAlwaysActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "alwaysActionJDialog")


def m_setAlwaysActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alwaysActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "alwaysActionJDialog" l_alwaysActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "alwaysActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "alwaysJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "alwaysActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "alwaysActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 250), (JV.int 150)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "Always Condition Options")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "AlwaysActionScriptConditionJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "On:")])
    let _ := (<- JR.call (<- JR.getField this "alwaysJComboBox") "setModel_1" #[(<- JR.new "DefaultComboBoxModel" #[(<- JR.arrayOf "L" #[(JV.str "true"), (JV.str "false")])])])
    let mut l_alwaysActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "alwaysActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "alwaysActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_alwaysActionJDialogLayout])
    let _ := (<- JR.call l_alwaysActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 47), (JV.int 47), (JV.int 47)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "alwaysJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addComponent_1" #[(<- JR.getField this "titleJLabel")])])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 79), (JV.int 79), (JV.int 79)]) "addComponent_1" #[(<- JR.getField this "okJButton")])])]) "addContainerGap_2" #[(JV.int 45), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_alwaysActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addGap_3" #[(JV.int 20), (JV.int 20), (JV.int 20)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_alwaysActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "alwaysJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")])]) "addGap_3" #[(JV.int 15), (JV.int 15), (JV.int 15)]) "addComponent_1" #[(<- JR.getField this "okJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "AlwaysActionScriptConditionJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "alwaysActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "alwaysActionJButton") "addActionListener_1" #[(<- JR.newWith "AlwaysActionScriptConditionJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Always:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "AlwaysActionScriptConditionJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 33), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "alwaysActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "alwaysActionJButton")])])])
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "update_0" #[])
    let _ := (<- JR.call (<- JR.call this "getAlwaysActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_alwaysActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getAlwaysActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_alwaysActionScriptConditionInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "alwaysActionScriptConditionInterface" l_alwaysActionScriptConditionInterface
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "AlwaysActionScriptConditionJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("alwaysActionScriptConditionInterface", JV.null), ("alwaysActionJButton", JV.null), ("alwaysActionJDialog", JV.null), ("alwaysJComboBox", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("okJButton", JV.null), ("titleJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("update_0", #[], false, m_update_0), 
        ("getAlwaysActionJDialog_0", #[], false, m_getAlwaysActionJDialog_0), 
        ("setAlwaysActionJDialog_1", #["JDialog"], false, m_setAlwaysActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("alwaysActionJButtonActionPerformed_1", #["ActionEvent"], false, m_alwaysActionJButtonActionPerformed_1), 
        ("jinit_1", #["AlwaysActionScriptConditionInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AlwaysActionScriptConditionJPanel


namespace jclass_AlwaysActionScriptConditionJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "okJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AlwaysActionScriptConditionJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel$1",
    super := "ActionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AlwaysActionScriptConditionJPanel_jAnon1


namespace jclass_AlwaysActionScriptConditionJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "alwaysActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AlwaysActionScriptConditionJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel$2",
    super := "ActionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AlwaysActionScriptConditionJPanel_jAnon2


