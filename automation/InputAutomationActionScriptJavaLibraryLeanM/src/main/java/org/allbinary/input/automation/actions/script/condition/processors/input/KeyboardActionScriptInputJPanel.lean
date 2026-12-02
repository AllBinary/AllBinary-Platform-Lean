-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_KeyboardActionScriptInputJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputTypeComboBoxModel : JV := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "getModel_0" #[])
    let _ := (<- JR.call l_inputTypeComboBoxModel "setSelectedItem_1" #[(<- JR.call (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "getInputRobotInterface_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "textJTextField") "setText_1" #[(<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "getText_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "delayJTextField") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "getDelayBetweenKeys_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "timeJTextField") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "getTime_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "log_0" #[])
    pure JV.null


def m_updateInputType_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_comboBoxModel : JV := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "getModel_0" #[])
    let mut l_selectedItem : JV := (<- JR.call l_comboBoxModel "getSelectedItem_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_selectedItem])) then
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setInputRobotInterface_1" #[(<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_1" #[l_selectedItem])])
        pure ()
    pure JV.null


def m_getSelectedKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_comboBoxModel : JV := (<- JR.call (<- JR.getField this "keyNameJComboBox") "getModel_0" #[])
    let mut l_selectedItem : JV := (<- JR.call l_comboBoxModel "getSelectedItem_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_selectedItem])) then
        return (<- JR.call (<- JR.callStatic "KeySingletonFactory" "getHashtable_0" #[]) "get_1" #[l_selectedItem])
    return JV.null


def m_updateKeys_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_text : JV := (<- JR.call (<- JR.getField this "textJTextField") "getText_0" #[])
    let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setText_1" #[l_text])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateInputType_0" #[])
    let _ := (<- JR.call this "updateKeys_0" #[])
    let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setTime_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField this "timeJTextField") "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "log_0" #[])
    pure JV.null


def m_getKeyActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "keyActionJDialog")


def m_setKeyActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "keyActionJDialog" l_keyActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "keyActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "addKeyJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "keyNameJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "timeJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "holdTimeJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "inputAutomationTypeJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "inputTypeJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "delayJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "delayBetweenJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "testJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "textJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "pressJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "releaseJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "normalJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "simultaneousJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "sequenceJRadioButton" (<- JR.new "JRadioButton" #[])
    JR.setField this "jPanel1" (<- JR.new "JPanel" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "keyIntegerJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "keyActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "keyActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 255), (JV.int 280)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setHorizontalAlignment_1" #[(<- JR.getStatic "SwingConstants" "CENTER")])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "Keyboard Input Options")])
    let _ := (<- JR.call (<- JR.getField this "addKeyJLabel") "setText_1" #[(JV.str "Add Key:")])
    let _ := (<- JR.call (<- JR.getField this "keyNameJComboBox") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "timeJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "holdTimeJLabel") "setText_1" #[(JV.str "Hold Time (ms):")])
    let _ := (<- JR.call (<- JR.getField this "inputTypeJLabel") "setText_1" #[(JV.str "Input Type:")])
    let _ := (<- JR.call (<- JR.getField this "delayJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "delayBetweenJLabel") "setText_1" #[(JV.str "Delay Between Keys (ms):")])
    let _ := (<- JR.call (<- JR.getField this "testJLabel") "setText_1" #[(JV.str "Text:")])
    let _ := (<- JR.call (<- JR.getField this "textJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setText_1" #[(JV.str "Press")])
    let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setText_1" #[(JV.str "Release")])
    let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setText_1" #[(JV.str "Normal")])
    let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "setText_1" #[(JV.str "Simultaneous")])
    let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "sequenceJRadioButton") "setText_1" #[(JV.str "Sequence")])
    let _ := (<- JR.call (<- JR.getField this "sequenceJRadioButton") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "sequenceJRadioButton") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "sequenceJRadioButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setHorizontalTextPosition_1" #[(<- JR.getStatic "SwingConstants" "CENTER")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "add_1" #[(<- JR.getField this "okJButton")])
    let _ := (<- JR.call (<- JR.getField this "keyIntegerJComboBox") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon8" this #[] #[])])
    let mut l_keyActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "keyActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "keyActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_keyActionJDialogLayout])
    let _ := (<- JR.call l_keyActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addComponent_4" #[(<- JR.getField this "addKeyJLabel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "inputTypeJLabel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (JV.int 0), (JV.int 148), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "textJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 148), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "keyNameJComboBox"), (JV.int 0), (JV.int 101), (<- JR.getStatic "Short" "MAX_VALUE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "keyIntegerJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 41), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])])]) "addComponent_4" #[(<- JR.getField this "testJLabel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 60), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "normalJRadioButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "pressJRadioButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "releaseJRadioButton")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 48), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "holdTimeJLabel")]) "addGap_3" #[(JV.int 22), (JV.int 22), (JV.int 22)]) "addComponent_4" #[(<- JR.getField this "timeJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 113), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "delayBetweenJLabel")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 15), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "delayJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 68), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "simultaneousJRadioButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "sequenceJRadioButton")])])]) "addContainerGap_0" #[])]) "addComponent_5" #[(<- JR.getField this "titleJLabel"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 229), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 229), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_keyActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "inputTypeJLabel")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "addKeyJLabel")]) "addComponent_4" #[(<- JR.getField this "keyIntegerJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "keyNameJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "testJLabel")]) "addComponent_4" #[(<- JR.getField this "textJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "pressJRadioButton")]) "addComponent_1" #[(<- JR.getField this "normalJRadioButton")]) "addComponent_1" #[(<- JR.getField this "releaseJRadioButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "holdTimeJLabel")]) "addComponent_4" #[(<- JR.getField this "timeJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "delayBetweenJLabel")]) "addComponent_4" #[(<- JR.getField this "delayJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_keyActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "simultaneousJRadioButton")]) "addComponent_1" #[(<- JR.getField this "sequenceJRadioButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "KeyboardActionScriptInputJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "keyActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "keyActionJButton") "addActionListener_1" #[(<- JR.newWith "KeyboardActionScriptInputJPanel_jAnon9" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Key:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "KeyboardActionScriptInputJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 49), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "keyActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "keyActionJButton")])])])
    pure JV.null


def m_prependText_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_integer : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_integer JV.null) then
        let mut l_newKey : JV := (<- JR.concat (<- JR.concat (JV.str "&#") (<- JR.call l_integer "toString_0" #[])) (JV.str ";"))
        let _ := (<- JR.call (<- JR.getField this "textJTextField") "setText_1" #[(<- JR.concat l_newKey (<- JR.call (<- JR.getField this "textJTextField") "getText_0" #[]))])
        pure ()
    pure JV.null


def m_keyIntegerJComboBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "keyIntegerJComboBox") "getSelectedIndex_0" #[])
    let _ := (<- JR.call (<- JR.getField this "keyNameJComboBox") "setSelectedIndex_1" #[(<- JR.call (<- JR.getField this "keyIntegerJComboBox") "getSelectedIndex_0" #[])])
    pure JV.null


def m_sequenceJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "sequenceJRadioButton") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "delayJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ONE")])
        let _ := (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def m_simultaneousJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "simultaneousJRadioButton") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "delayJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
        let _ := (<- JR.call (<- JR.getField this "sequenceJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def m_keyNameJComboBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_integer : JV := (<- JR.call this "getSelectedKey_0" #[])
    let _ := (<- JR.call this "prependText_1" #[l_integer])
    let _ := (<- JR.call (<- JR.getField this "keyIntegerJComboBox") "setSelectedIndex_1" #[(<- JR.call (<- JR.getField this "keyNameJComboBox") "getSelectedIndex_0" #[])])
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "update_0" #[])
        let _ := (<- JR.call (<- JR.call this "getKeyActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "okButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_keyActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getKeyActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def m_normalJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "normalJRadioButton") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setNormal_0" #[])
        let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setSelected_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def m_releaseJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "releaseJRadioButton") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setRelease_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setPress_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setSelected_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def m_pressJRadioButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getField this "pressJRadioButton") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setPress_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "setRelease_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setSelected_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyActionScriptInputInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "keyActionScriptInputInterface" l_keyActionScriptInputInterface
    let mut l_defaultComboBoxModel : JV := (<- JR.new "DefaultComboBoxModel" #[])
    let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.getStatic "TempInputRobotNames" "DX_NAME")])
    let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.getStatic "InputRobot" "NAME")])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "setModel_1" #[l_defaultComboBoxModel])
    let _ := (<- JR.call (<- JR.getField this "keyNameJComboBox") "setModel_1" #[(<- JR.callStatic "KeyNameDefaultComboBoxModelFactory" "getInstance_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "keyIntegerJComboBox") "setModel_1" #[(<- JR.callStatic "KeyCharDefaultComboBoxModelFactory" "getInstance_0" #[])])
    if JR.truth (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "isNormal_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setSelected_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setSelected_1" #[(JV.bool false)])
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "isPress_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool false)])
            let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setSelected_1" #[(JV.bool true)])
            let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setSelected_1" #[(JV.bool false)])
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getField this "keyActionScriptInputInterface") "isRelease_0" #[]) then
                let _ := (<- JR.call (<- JR.getField this "normalJRadioButton") "setSelected_1" #[(JV.bool false)])
                let _ := (<- JR.call (<- JR.getField this "pressJRadioButton") "setSelected_1" #[(JV.bool false)])
                let _ := (<- JR.call (<- JR.getField this "releaseJRadioButton") "setSelected_1" #[(JV.bool true)])
                pure ()
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("keyActionScriptInputInterface", JV.null), ("addKeyJLabel", JV.null), ("delayBetweenJLabel", JV.null), ("delayJTextField", JV.null), ("holdTimeJLabel", JV.null), ("inputAutomationTypeJComboBox", JV.null), ("inputTypeJLabel", JV.null), ("jLabel1", JV.null), ("jPanel1", JV.null), ("keyActionJButton", JV.null), ("keyActionJDialog", JV.null), ("keyIntegerJComboBox", JV.null), ("keyNameJComboBox", JV.null), ("normalJRadioButton", JV.null), ("okJButton", JV.null), ("pressJRadioButton", JV.null), ("releaseJRadioButton", JV.null), ("sequenceJRadioButton", JV.null), ("simultaneousJRadioButton", JV.null), ("testJLabel", JV.null), ("textJTextField", JV.null), ("timeJTextField", JV.null), ("titleJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("updateInputType_0", #[], false, m_updateInputType_0), 
        ("getSelectedKey_0", #[], false, m_getSelectedKey_0), 
        ("updateKeys_0", #[], false, m_updateKeys_0), 
        ("update_0", #[], false, m_update_0), 
        ("getKeyActionJDialog_0", #[], false, m_getKeyActionJDialog_0), 
        ("setKeyActionJDialog_1", #["JDialog"], false, m_setKeyActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("prependText_1", #["Integer"], false, m_prependText_1), 
        ("keyIntegerJComboBoxActionPerformed_1", #["ActionEvent"], false, m_keyIntegerJComboBoxActionPerformed_1), 
        ("sequenceJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_sequenceJRadioButtonActionPerformed_1), 
        ("simultaneousJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_simultaneousJRadioButtonActionPerformed_1), 
        ("keyNameJComboBoxActionPerformed_1", #["ActionEvent"], false, m_keyNameJComboBoxActionPerformed_1), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("keyActionJButtonActionPerformed_1", #["ActionEvent"], false, m_keyActionJButtonActionPerformed_1), 
        ("normalJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_normalJRadioButtonActionPerformed_1), 
        ("releaseJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_releaseJRadioButtonActionPerformed_1), 
        ("pressJRadioButtonActionPerformed_1", #["ActionEvent"], false, m_pressJRadioButtonActionPerformed_1), 
        ("jinit_1", #["KeyboardActionScriptInputInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_KeyboardActionScriptInputJPanel


namespace jclass_KeyboardActionScriptInputJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "keyNameJComboBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$1",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon1


namespace jclass_KeyboardActionScriptInputJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "pressJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$2",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon2


namespace jclass_KeyboardActionScriptInputJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "releaseJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$3",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon3


namespace jclass_KeyboardActionScriptInputJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "normalJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon4",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$4",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon4


namespace jclass_KeyboardActionScriptInputJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "simultaneousJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon5",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$5",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon5


namespace jclass_KeyboardActionScriptInputJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "sequenceJRadioButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon6",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$6",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon6


namespace jclass_KeyboardActionScriptInputJPanel_jAnon7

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
    name := "KeyboardActionScriptInputJPanel_jAnon7",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$7",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon7


namespace jclass_KeyboardActionScriptInputJPanel_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "keyIntegerJComboBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon8",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$8",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon8


namespace jclass_KeyboardActionScriptInputJPanel_jAnon9

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "keyActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "KeyboardActionScriptInputJPanel_jAnon9",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel$9",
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

end jclass_KeyboardActionScriptInputJPanel_jAnon9


