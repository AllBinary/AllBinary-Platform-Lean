-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeIntervalActionScriptConditionJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call this "getTimeIntervalJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "timeIntervalActionScriptConditionInterface") "getTimeDelayHelper_0" #[]) "delay")])])
    let _ := (<- JR.call (<- JR.getField this "timeIntervalActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField (<- JR.call (<- JR.getField this "timeIntervalActionScriptConditionInterface") "getTimeDelayHelper_0" #[]) "delay" (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getTimeIntervalJTextField_0" #[]) "getText_0" #[])]))
    let _ := (<- JR.call (<- JR.getField this "timeIntervalActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_getTimeIntervalJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeIntervalJTextField")


def m_setTimeIntervalJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeIntervalJTextField : JV := (JR.arg jargs 0)
    JR.setField this "timeIntervalJTextField" l_timeIntervalJTextField
    pure JV.null


def m_getTimeIntervalActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeIntervalActionJDialog")


def m_setTimeIntervalActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeIntervalActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "timeIntervalActionJDialog" l_timeIntervalActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "timeIntervalActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "timeIntervalJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "timeIntervalActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "timeIntervalActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 250), (JV.int 150)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "Time Interval Condition Options")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "TimeIntervalActionScriptConditionJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Time (ms):")])
    let mut l_timeIntervalActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "timeIntervalActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "timeIntervalActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_timeIntervalActionJDialogLayout])
    let _ := (<- JR.call l_timeIntervalActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 82), (JV.int 82), (JV.int 82)]) "addComponent_1" #[(<- JR.getField this "okJButton")])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 32), (JV.int 32), (JV.int 32)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addGap_3" #[(JV.int 16), (JV.int 16), (JV.int 16)]) "addComponent_4" #[(<- JR.getField this "timeIntervalJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 85), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addComponent_1" #[(<- JR.getField this "titleJLabel")])])])]) "addContainerGap_2" #[(JV.int 36), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_timeIntervalActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addGap_3" #[(JV.int 20), (JV.int 20), (JV.int 20)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_timeIntervalActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_4" #[(<- JR.getField this "timeIntervalJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGap_3" #[(JV.int 15), (JV.int 15), (JV.int 15)]) "addComponent_1" #[(<- JR.getField this "okJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "TimeIntervalActionScriptConditionJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "timeIntervalActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "timeIntervalActionJButton") "addActionListener_1" #[(<- JR.newWith "TimeIntervalActionScriptConditionJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Time Interval:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "TimeIntervalActionScriptConditionJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "timeIntervalActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "timeIntervalActionJButton")])])])
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "update_0" #[])
    let _ := (<- JR.call (<- JR.call this "getTimeIntervalActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_timeIntervalActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getTimeIntervalActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeIntervalActionScriptConditionInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "timeIntervalActionScriptConditionInterface" l_timeIntervalActionScriptConditionInterface
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "TimeIntervalActionScriptConditionJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("timeIntervalActionScriptConditionInterface", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("okJButton", JV.null), ("timeIntervalActionJButton", JV.null), ("timeIntervalActionJDialog", JV.null), ("timeIntervalJTextField", JV.null), ("titleJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("update_0", #[], false, m_update_0), 
        ("getTimeIntervalJTextField_0", #[], false, m_getTimeIntervalJTextField_0), 
        ("setTimeIntervalJTextField_1", #["JTextField"], false, m_setTimeIntervalJTextField_1), 
        ("getTimeIntervalActionJDialog_0", #[], false, m_getTimeIntervalActionJDialog_0), 
        ("setTimeIntervalActionJDialog_1", #["JDialog"], false, m_setTimeIntervalActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("timeIntervalActionJButtonActionPerformed_1", #["ActionEvent"], false, m_timeIntervalActionJButtonActionPerformed_1), 
        ("jinit_1", #["TimeIntervalActionScriptConditionInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeIntervalActionScriptConditionJPanel


namespace jclass_TimeIntervalActionScriptConditionJPanel_jAnon1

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
    name := "TimeIntervalActionScriptConditionJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel$1",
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

end jclass_TimeIntervalActionScriptConditionJPanel_jAnon1


namespace jclass_TimeIntervalActionScriptConditionJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "timeIntervalActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeIntervalActionScriptConditionJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel$2",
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

end jclass_TimeIntervalActionScriptConditionJPanel_jAnon2


