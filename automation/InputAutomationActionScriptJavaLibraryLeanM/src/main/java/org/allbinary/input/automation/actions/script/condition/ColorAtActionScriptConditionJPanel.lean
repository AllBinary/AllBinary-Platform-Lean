-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorAtActionScriptConditionJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRangeInterface : JV := (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getColorRangeInterface_0" #[])
    let _ := (<- JR.call (<- JR.call this "getMinRedJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMinRed_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getMaxRedJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMaxRed_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getMinGreenJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMinGreen_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getMaxGreenJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMaxGreen_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getMinBlueJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMinBlue_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getMaxBlueJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_colorRangeInterface "getMaxBlue_0" #[])])])
    let _ := (<- JR.call (<- JR.call this "getColorAtXJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getPoint_0" #[]) "x")])])
    let _ := (<- JR.call (<- JR.call this "getColorAtYJTextField_0" #[]) "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getPoint_0" #[]) "y")])])
    let _ := (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorRangeInterface : JV := (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getColorRangeInterface_0" #[])
    let _ := (<- JR.call l_colorRangeInterface "setMinRed_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMinRedJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxRed_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMaxRedJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMinGreen_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMinGreenJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxGreen_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMaxGreenJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMinBlue_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMinBlueJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let _ := (<- JR.call l_colorRangeInterface "setMaxBlue_1" #[(<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.call this "getMaxBlueJTextField_0" #[]) "getText_0" #[])]) "intValue_0" #[])])
    let mut l_xString : JV := (<- JR.call (<- JR.call this "getColorAtXJTextField_0" #[]) "getText_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_xString])) (do pure (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[l_xString]))) then
        JR.setField (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getPoint_0" #[]) "x" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_xString]))
        pure ()
    let mut l_yString : JV := (<- JR.call (<- JR.call this "getColorAtYJTextField_0" #[]) "getText_0" #[])
    if JR.truth (<- JR.cand (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_yString])) (do pure (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[l_yString]))) then
        JR.setField (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "getPoint_0" #[]) "y" (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[l_xString]))
        pure ()
    let _ := (<- JR.call (<- JR.getField this "colorAtActionScriptConditionInterface") "log_0" #[])
    pure JV.null


def m_getColorAtXJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorAtXJTextField")


def m_setColorAtXJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorAtXJTextField : JV := (JR.arg jargs 0)
    JR.setField this "colorAtXJTextField" l_colorAtXJTextField
    pure JV.null


def m_getColorAtYJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorAtYJTextField")


def m_setColorAtYJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorAtYJTextField : JV := (JR.arg jargs 0)
    JR.setField this "colorAtYJTextField" l_colorAtYJTextField
    pure JV.null


def m_getMaxBlueJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxBlueJTextField")


def m_setMaxBlueJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxBlueJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxBlueJTextField" l_maxBlueJTextField
    pure JV.null


def m_getMaxGreenJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxGreenJTextField")


def m_setMaxGreenJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxGreenJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxGreenJTextField" l_maxGreenJTextField
    pure JV.null


def m_getMaxRedJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxRedJTextField")


def m_setMaxRedJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxRedJTextField : JV := (JR.arg jargs 0)
    JR.setField this "maxRedJTextField" l_maxRedJTextField
    pure JV.null


def m_getMinBlueJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minBlueJTextField")


def m_setMinBlueJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minBlueJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minBlueJTextField" l_minBlueJTextField
    pure JV.null


def m_getMinGreenJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minGreenJTextField")


def m_setMinGreenJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minGreenJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minGreenJTextField" l_minGreenJTextField
    pure JV.null


def m_getMinRedJTextField_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minRedJTextField")


def m_setMinRedJTextField_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minRedJTextField : JV := (JR.arg jargs 0)
    JR.setField this "minRedJTextField" l_minRedJTextField
    pure JV.null


def m_getYJLabel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "yJLabel")


def m_setYJLabel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_yJLabel : JV := (JR.arg jargs 0)
    JR.setField this "yJLabel" l_yJLabel
    pure JV.null


def m_getColorAtActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "colorAtActionJDialog")


def m_setColorAtActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorAtActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "colorAtActionJDialog" l_colorAtActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "colorAtActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "locationJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "colorAtXJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "xJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "yJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "colorAtYJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "colorRangeJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "redJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "minJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "maxJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "greenJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "blueJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "minRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxRedJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "minBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "maxBlueJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "minGreenJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "colorAtActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "colorAtActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 350), (JV.int 250)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "              Color At Action Options            ")])
    let _ := (<- JR.call (<- JR.getField this "locationJLabel") "setText_1" #[(JV.str "Location:")])
    let _ := (<- JR.call (<- JR.getField this "xJLabel") "setText_1" #[(JV.str "X:")])
    let _ := (<- JR.call (<- JR.getField this "yJLabel") "setText_1" #[(JV.str "Y:")])
    let _ := (<- JR.call (<- JR.getField this "colorRangeJLabel") "setText_1" #[(JV.str "Color Range")])
    let _ := (<- JR.call (<- JR.getField this "redJLabel") "setText_1" #[(JV.str "Red:")])
    let _ := (<- JR.call (<- JR.getField this "minJLabel") "setText_1" #[(JV.str "Minimum")])
    let _ := (<- JR.call (<- JR.getField this "maxJLabel") "setText_1" #[(JV.str "Maximum")])
    let _ := (<- JR.call (<- JR.getField this "greenJLabel") "setText_1" #[(JV.str "Green:")])
    let _ := (<- JR.call (<- JR.getField this "blueJLabel") "setText_1" #[(JV.str "Blue:")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "ColorAtActionScriptConditionJPanel_jAnon1" this #[] #[])])
    let mut l_colorAtActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "colorAtActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "colorAtActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_colorAtActionJDialogLayout])
    let _ := (<- JR.call l_colorAtActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_1" #[(<- JR.getField this "okJButton")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "blueJLabel")]) "addComponent_1" #[(<- JR.getField this "greenJLabel")]) "addComponent_1" #[(<- JR.getField this "redJLabel")]) "addComponent_1" #[(<- JR.getField this "colorRangeJLabel")])]) "addGap_3" #[(JV.int 29), (JV.int 29), (JV.int 29)])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "locationJLabel")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "xJLabel")]) "addGap_3" #[(JV.int 18), (JV.int 18), (JV.int 18)])])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "minBlueJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 40), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "minGreenJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 40), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "minJLabel"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "minRedJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 40), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "colorAtXJTextField"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 40), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGap_3" #[(JV.int 16), (JV.int 16), (JV.int 16)])])]) "addGap_3" #[(JV.int 6), (JV.int 6), (JV.int 6)]) "addComponent_1" #[(<- JR.getField this "yJLabel")]) "addGap_3" #[(JV.int 24), (JV.int 24), (JV.int 24)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_5" #[(<- JR.getField this "maxJLabel"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 1), (JV.int 1), (JV.int 1)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addComponent_2" #[(<- JR.getField this "maxBlueJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")]) "addComponent_5" #[(<- JR.getField this "maxRedJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 43), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 43), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])]) "addComponent_5" #[(<- JR.getField this "colorAtYJTextField"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 44), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGap_3" #[(JV.int 22), (JV.int 22), (JV.int 22)])]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addGap_3" #[(JV.int 33), (JV.int 33), (JV.int 33)])])])])])
    let _ := (<- JR.call l_colorAtActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 15), (JV.int 15), (JV.int 15)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "xJLabel")]) "addComponent_1" #[(<- JR.getField this "locationJLabel")]) "addComponent_4" #[(<- JR.getField this "colorAtXJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "yJLabel")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "minJLabel")]) "addComponent_1" #[(<- JR.getField this "colorRangeJLabel")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "minRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "redJLabel")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "greenJLabel")]) "addComponent_4" #[(<- JR.getField this "minGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "blueJLabel")]) "addComponent_4" #[(<- JR.getField this "minBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 17), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "okJButton")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_colorAtActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 14), (JV.int 14), (JV.int 14)]) "addComponent_4" #[(<- JR.getField this "colorAtYJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "maxJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "maxRedJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "maxGreenJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "maxBlueJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "ColorAtActionScriptConditionJPanel" "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "colorAtActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "colorAtActionJButton") "addActionListener_1" #[(<- JR.newWith "ColorAtActionScriptConditionJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Color At:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ColorAtActionScriptConditionJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 15), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "colorAtActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "colorAtActionJButton")])])])
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "update_0" #[])
    let _ := (<- JR.call (<- JR.call this "getColorAtActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_colorAtActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getColorAtActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_colorAtActionScriptConditionInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "colorAtActionScriptConditionInterface" l_colorAtActionScriptConditionInterface
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "ColorAtActionScriptConditionJPanel",
    javaName := "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("colorAtActionScriptConditionInterface", JV.null), ("blueJLabel", JV.null), ("colorAtActionJButton", JV.null), ("colorAtActionJDialog", JV.null), ("colorAtXJTextField", JV.null), ("colorAtYJTextField", JV.null), ("colorRangeJLabel", JV.null), ("greenJLabel", JV.null), ("jLabel1", JV.null), ("locationJLabel", JV.null), ("maxBlueJTextField", JV.null), ("maxGreenJTextField", JV.null), ("maxJLabel", JV.null), ("maxRedJTextField", JV.null), ("minBlueJTextField", JV.null), ("minGreenJTextField", JV.null), ("minJLabel", JV.null), ("minRedJTextField", JV.null), ("okJButton", JV.null), ("redJLabel", JV.null), ("titleJLabel", JV.null), ("xJLabel", JV.null), ("yJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("update_0", #[], false, m_update_0), 
        ("getColorAtXJTextField_0", #[], false, m_getColorAtXJTextField_0), 
        ("setColorAtXJTextField_1", #["JTextField"], false, m_setColorAtXJTextField_1), 
        ("getColorAtYJTextField_0", #[], false, m_getColorAtYJTextField_0), 
        ("setColorAtYJTextField_1", #["JTextField"], false, m_setColorAtYJTextField_1), 
        ("getMaxBlueJTextField_0", #[], false, m_getMaxBlueJTextField_0), 
        ("setMaxBlueJTextField_1", #["JTextField"], false, m_setMaxBlueJTextField_1), 
        ("getMaxGreenJTextField_0", #[], false, m_getMaxGreenJTextField_0), 
        ("setMaxGreenJTextField_1", #["JTextField"], false, m_setMaxGreenJTextField_1), 
        ("getMaxRedJTextField_0", #[], false, m_getMaxRedJTextField_0), 
        ("setMaxRedJTextField_1", #["JTextField"], false, m_setMaxRedJTextField_1), 
        ("getMinBlueJTextField_0", #[], false, m_getMinBlueJTextField_0), 
        ("setMinBlueJTextField_1", #["JTextField"], false, m_setMinBlueJTextField_1), 
        ("getMinGreenJTextField_0", #[], false, m_getMinGreenJTextField_0), 
        ("setMinGreenJTextField_1", #["JTextField"], false, m_setMinGreenJTextField_1), 
        ("getMinRedJTextField_0", #[], false, m_getMinRedJTextField_0), 
        ("setMinRedJTextField_1", #["JTextField"], false, m_setMinRedJTextField_1), 
        ("getYJLabel_0", #[], false, m_getYJLabel_0), 
        ("setYJLabel_1", #["JLabel"], false, m_setYJLabel_1), 
        ("getColorAtActionJDialog_0", #[], false, m_getColorAtActionJDialog_0), 
        ("setColorAtActionJDialog_1", #["JDialog"], false, m_setColorAtActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("colorAtActionJButtonActionPerformed_1", #["ActionEvent"], false, m_colorAtActionJButtonActionPerformed_1), 
        ("jinit_1", #["ColorAtActionScriptConditionInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorAtActionScriptConditionJPanel


namespace jclass_ColorAtActionScriptConditionJPanel_jAnon1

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
    name := "ColorAtActionScriptConditionJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel$1",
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

end jclass_ColorAtActionScriptConditionJPanel_jAnon1


namespace jclass_ColorAtActionScriptConditionJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "colorAtActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorAtActionScriptConditionJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel$2",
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

end jclass_ColorAtActionScriptConditionJPanel_jAnon2


