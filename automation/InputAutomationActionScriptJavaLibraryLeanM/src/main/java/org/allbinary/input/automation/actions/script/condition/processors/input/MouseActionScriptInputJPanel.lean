-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition.processors.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MouseActionScriptInputJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputTypeComboBoxModel : JV := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "getModel_0" #[])
    let _ := (<- JR.call l_inputTypeComboBoxModel "setSelectedItem_1" #[(<- JR.call (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getInputRobotInterface_0" #[]) "getName_0" #[])])
    if JR.truth (<- JR.ne ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "button1JCheckBox") "setSelected_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "button1JCheckBox") "setSelected_1" #[(JV.bool false)])
        pure ()
    if JR.truth (<- JR.ne ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "setSelected_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "setSelected_1" #[(JV.bool false)])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "mouseDelayJTextField") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getTime_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "mouseXJTextField") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getPoint_0" #[]) "x")])])
    let _ := (<- JR.call (<- JR.getField this "mouseYJTextField") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getPoint_0" #[]) "y")])])
    let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "log_0" #[])
    pure JV.null


def m_updateInputType_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_comboBoxModel : JV := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "getModel_0" #[])
    let mut l_selectedItem : JV := (<- JR.call l_comboBoxModel "getSelectedItem_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_selectedItem])) then
        let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setInputRobotInterface_1" #[(<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_1" #[l_selectedItem])])
        pure ()
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "updateInputType_0" #[])
    let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setTime_1" #[(<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField this "mouseDelayJTextField") "getText_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Button State: ") (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[])), this, (JV.str "update")])
    if JR.truth (<- JR.call (<- JR.getField this "button1JCheckBox") "isSelected_0" #[]) then
        if JR.truth (<- JR.eq ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))) (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setButtonClicks_1" #[(<- JR.bor (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Button 1 Selected: ") (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[])), this, (JV.str "update")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.ne ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))) (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setButtonClicks_1" #[(<- JR.bxor (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON1_MASK"))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Button 1 Deselected: ") (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[])), this, (JV.str "update")])
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "button2JCheckBox") "isSelected_0" #[]) then
        if JR.truth (<- JR.eq ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))) (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setButtonClicks_1" #[(<- JR.bor (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Button 2 Selected: ") (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[])), this, (JV.str "update")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.ne ((<- JR.band (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))) (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "setButtonClicks_1" #[(<- JR.bxor (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[]) (<- JR.getStatic "InputEvent" "BUTTON2_MASK"))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Button 2 Deselected: ") (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getButtonClicks_0" #[])), this, (JV.str "update")])
            pure ()
        pure ()
    let mut l_mouseXString : JV := (<- JR.call (<- JR.getField this "mouseXJTextField") "getText_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_mouseXString])) (do pure (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[l_mouseXString]))) then
        JR.setField (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getPoint_0" #[]) "x" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_mouseXString]))
        pure ()
    let mut l_mouseYString : JV := (<- JR.call (<- JR.getField this "mouseYJTextField") "getText_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_mouseYString])) (do pure (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[l_mouseYString]))) then
        JR.setField (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "getPoint_0" #[]) "y" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_mouseYString]))
        pure ()
    let _ := (<- JR.call (<- JR.getField this "mouseActionScriptInputInterface") "log_0" #[])
    pure JV.null


def m_getMouseActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mouseActionJDialog")


def m_setMouseActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "mouseActionJDialog" l_mouseActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "mouseActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel3" (<- JR.new "JLabel" #[])
    JR.setField this "button1JCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "button2JCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "jLabel4" (<- JR.new "JLabel" #[])
    JR.setField this "mouseXJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel5" (<- JR.new "JLabel" #[])
    JR.setField this "mouseYJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "inputTypeJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "inputAutomationTypeJComboBox" (<- JR.new "JComboBox" #[])
    JR.setField this "jLabel6" (<- JR.new "JLabel" #[])
    JR.setField this "mouseDelayJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "mouseActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "mouseActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 275), (JV.int 185)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "Mouse Input Options")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "MouseActionScriptInputJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Buttons:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setText_1" #[(JV.str "Move To:")])
    let _ := (<- JR.call (<- JR.getField this "button1JCheckBox") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ONE")])
    let _ := (<- JR.call (<- JR.getField this "button1JCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "button1JCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "TWO")])
    let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "button2JCheckBox") "addActionListener_1" #[(<- JR.newWith "MouseActionScriptInputJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel4") "setText_1" #[(JV.str "x:")])
    let _ := (<- JR.call (<- JR.getField this "mouseXJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "jLabel5") "setText_1" #[(JV.str "y:")])
    let _ := (<- JR.call (<- JR.getField this "mouseYJTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "inputTypeJLabel") "setText_1" #[(JV.str "Input Type:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel6") "setText_1" #[(JV.str "Delay:")])
    let _ := (<- JR.call (<- JR.getField this "mouseDelayJTextField") "setText_1" #[(JV.str "100")])
    let mut l_mouseActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "mouseActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "mouseActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_mouseActionJDialogLayout])
    let _ := (<- JR.call l_mouseActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "inputTypeJLabel")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addGap_3" #[(JV.int 25), (JV.int 25), (JV.int 25)])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addComponent_1" #[(<- JR.getField this "jLabel6")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")])])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_5" #[(<- JR.getField this "mouseDelayJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 154), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addGap_3" #[(JV.int 45), (JV.int 45), (JV.int 45)])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (JV.int 0), (JV.int 154), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "button1JCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "button2JCheckBox")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "okJButton")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 5), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "mouseXJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 59), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "mouseYJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 62), (<- JR.getStatic "Short" "MAX_VALUE")])])])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_mouseActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "inputTypeJLabel")]) "addComponent_4" #[(<- JR.getField this "inputAutomationTypeJComboBox"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "jLabel2"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 15), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "button1JCheckBox")]) "addComponent_1" #[(<- JR.getField this "button2JCheckBox")])])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addComponent_4" #[(<- JR.getField this "mouseDelayJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_mouseActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addComponent_4" #[(<- JR.getField this "mouseYJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "mouseXJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "okJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "MouseActionScriptInputJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "mouseActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "mouseActionJButton") "addActionListener_1" #[(<- JR.newWith "MouseActionScriptInputJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Mouse:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "MouseActionScriptInputJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 36), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "mouseActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "mouseActionJButton")])])])
    pure JV.null


def m_button2JCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call this "update_0" #[])
        let _ := (<- JR.call (<- JR.call this "getMouseActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "okButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_mouseActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getMouseActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mouseActionScriptInputInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START") l_mouseActionScriptInputInterface), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "mouseActionScriptInputInterface" l_mouseActionScriptInputInterface
    let mut l_defaultComboBoxModel : JV := (<- JR.new "DefaultComboBoxModel" #[])
    let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.getStatic "TempInputRobotNames" "LOW_NAME")])
    let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.getStatic "TempInputRobotNames" "SYS_NAME")])
    let _ := (<- JR.call l_defaultComboBoxModel "addElement_1" #[(<- JR.getStatic "InputRobot" "NAME")])
    let _ := (<- JR.call (<- JR.getField this "inputAutomationTypeJComboBox") "setModel_1" #[l_defaultComboBoxModel])
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "MouseActionScriptInputJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("mouseActionScriptInputInterface", JV.null), ("button1JCheckBox", JV.null), ("button2JCheckBox", JV.null), ("inputAutomationTypeJComboBox", JV.null), ("inputTypeJLabel", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("jLabel3", JV.null), ("jLabel4", JV.null), ("jLabel5", JV.null), ("jLabel6", JV.null), ("mouseActionJButton", JV.null), ("mouseActionJDialog", JV.null), ("mouseDelayJTextField", JV.null), ("mouseXJTextField", JV.null), ("mouseYJTextField", JV.null), ("okJButton", JV.null), ("titleJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("updateInputType_0", #[], false, m_updateInputType_0), 
        ("update_0", #[], false, m_update_0), 
        ("getMouseActionJDialog_0", #[], false, m_getMouseActionJDialog_0), 
        ("setMouseActionJDialog_1", #["JDialog"], false, m_setMouseActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("button2JCheckBoxActionPerformed_1", #["ActionEvent"], false, m_button2JCheckBoxActionPerformed_1), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("mouseActionJButtonActionPerformed_1", #["ActionEvent"], false, m_mouseActionJButtonActionPerformed_1), 
        ("jinit_1", #["MouseActionScriptInputInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MouseActionScriptInputJPanel


namespace jclass_MouseActionScriptInputJPanel_jAnon1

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
    name := "MouseActionScriptInputJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$1",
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

end jclass_MouseActionScriptInputJPanel_jAnon1


namespace jclass_MouseActionScriptInputJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "button2JCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MouseActionScriptInputJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$2",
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

end jclass_MouseActionScriptInputJPanel_jAnon2


namespace jclass_MouseActionScriptInputJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "mouseActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MouseActionScriptInputJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel$3",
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

end jclass_MouseActionScriptInputJPanel_jAnon3


