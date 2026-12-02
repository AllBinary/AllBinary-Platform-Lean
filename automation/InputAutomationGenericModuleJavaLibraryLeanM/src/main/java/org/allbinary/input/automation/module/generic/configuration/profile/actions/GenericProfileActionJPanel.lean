-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateProfileActionUI_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "blankProfileActionScriptJPanel") "removeAll_0" #[])
    let mut l_genericProfileActionScriptJPanel : JV := (<- JR.new "GenericProfileActionScriptJPanel" #[])
    let _ := (<- JR.call (<- JR.callStatic "JTreeInterfaceFactory" "getInstance_0" #[]) "set_1" #[l_genericProfileActionScriptJPanel])
    let _ := (<- JR.call this "setGenericProfileActionScriptJPanel_1" #[l_genericProfileActionScriptJPanel])
    let _ := (<- JR.call (<- JR.call this "getGenericProfileActionScriptJPanel_0" #[]) "setGenericProfileActionScript_1" #[(<- JR.call (<- JR.call this "getGenericProfileAction_0" #[]) "getGenericProfileActionScript_0" #[])])
    let _ := (<- JR.call (<- JR.call this "getGenericProfileActionScriptJPanel_0" #[]) "updateJTree_0" #[])
    let mut l_layout : JV := (<- JR.call (<- JR.getField this "blankProfileActionScriptJPanel") "getLayout_0" #[])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 395), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call this "getGenericProfileActionScriptJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 256), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call this "getGenericProfileActionScriptJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Updated UI"), this, (JV.str "updateUI")])
    pure JV.null


def m_getGenericProfileAction_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileAction")


def m_setGenericProfileAction_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileAction : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileAction" l_genericProfileAction
    pure JV.null


def m_getGenericProfileActionScriptJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActionScriptJPanel")


def m_setGenericProfileActionScriptJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionScriptJPanel : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActionScriptJPanel" l_genericProfileActionScriptJPanel
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "genericProfileActionScriptJScrollPane" (<- JR.new "JScrollPane" #[])
    JR.setField this "blankProfileActionScriptJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "ifJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "newColorAtJButton" (<- JR.new "JButton" #[])
    JR.setField this "newTimeIntervalJButton" (<- JR.new "JButton" #[])
    JR.setField this "newAlwaysJButton" (<- JR.new "JButton" #[])
    let _ := (<- JR.callInherited this "GenericProfileActionJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 440), (JV.int 275)])])
    let _ := (<- JR.callInherited this "GenericProfileActionJPanel" "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 440), (JV.int 275)])])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionScriptJScrollPane") "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 474), (JV.int 270)])])
    let _ := (<- JR.call (<- JR.getField this "blankProfileActionScriptJPanel") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 400), (JV.int 200)])])
    let mut l_blankProfileActionScriptJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "blankProfileActionScriptJPanel")])
    let _ := (<- JR.call (<- JR.getField this "blankProfileActionScriptJPanel") "setLayout_1" #[l_blankProfileActionScriptJPanelLayout])
    let _ := (<- JR.call l_blankProfileActionScriptJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_blankProfileActionScriptJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 9996), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_blankProfileActionScriptJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_blankProfileActionScriptJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 9967), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionScriptJScrollPane") "setViewportView_1" #[(<- JR.getField this "blankProfileActionScriptJPanel")])
    let _ := (<- JR.call (<- JR.getField this "ifJLabel") "setText_1" #[(JV.str "Conditions:")])
    let _ := (<- JR.call (<- JR.getField this "newColorAtJButton") "setText_1" #[(JV.str "Color Range At")])
    let _ := (<- JR.call (<- JR.getField this "newColorAtJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "newTimeIntervalJButton") "setText_1" #[(JV.str "Time Interval")])
    let _ := (<- JR.call (<- JR.getField this "newTimeIntervalJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "newAlwaysJButton") "setText_1" #[(JV.str "Always On/Off")])
    let _ := (<- JR.call (<- JR.getField this "newAlwaysJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionJPanel_jAnon3" this #[] #[])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "GenericProfileActionJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "ifJLabel")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "newColorAtJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "newTimeIntervalJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "newAlwaysJButton")]) "addContainerGap_2" #[(JV.int 61), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addComponent_4" #[(<- JR.getField this "genericProfileActionScriptJScrollPane"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 440), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "ifJLabel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 14), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "newColorAtJButton")]) "addComponent_1" #[(<- JR.getField this "newTimeIntervalJButton")]) "addComponent_1" #[(<- JR.getField this "newAlwaysJButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "genericProfileActionScriptJScrollPane"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 246), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def m_newTimeIntervalJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New Time Interval Action Condition"), this, (JV.str "newTimeIntervalJButtonActionPerformed")])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getGenericProfileAction_0" #[]) "getGenericProfileActionScript_0" #[]) "addCondition_1" #[(<- JR.new "TimeIntervalActionScriptCondition" #[])])
    let _ := (<- JR.call this "updateProfileActionUI_0" #[])
    pure JV.null


def m_newAlwaysJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New EveryTime Action Condition"), this, (JV.str "newEveryTimeJButtonActionPerformed")])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getGenericProfileAction_0" #[]) "getGenericProfileActionScript_0" #[]) "addCondition_1" #[(<- JR.new "AlwaysActionScriptCondition" #[])])
    let _ := (<- JR.call this "updateProfileActionUI_0" #[])
    pure JV.null


def m_newColorAtJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New Color At Action Condition"), this, (JV.str "newColorAtJButtonActionPerformed")])
    let _ := (<- JR.call (<- JR.call (<- JR.call this "getGenericProfileAction_0" #[]) "getGenericProfileActionScript_0" #[]) "addCondition_1" #[(<- JR.new "ColorAtActionScriptCondition" #[])])
    let _ := (<- JR.call this "updateProfileActionUI_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("genericProfileAction", JV.null), ("genericProfileActionScriptJPanel", JV.null), ("blankProfileActionScriptJPanel", JV.null), ("genericProfileActionScriptJScrollPane", JV.null), ("ifJLabel", JV.null), ("newAlwaysJButton", JV.null), ("newColorAtJButton", JV.null), ("newTimeIntervalJButton", JV.null)],
    statics := #[],
    methods := #[
        ("updateProfileActionUI_0", #[], false, m_updateProfileActionUI_0), 
        ("getGenericProfileAction_0", #[], false, m_getGenericProfileAction_0), 
        ("setGenericProfileAction_1", #["GenericProfileAction"], false, m_setGenericProfileAction_1), 
        ("getGenericProfileActionScriptJPanel_0", #[], false, m_getGenericProfileActionScriptJPanel_0), 
        ("setGenericProfileActionScriptJPanel_1", #["GenericProfileActionScriptJPanel"], false, m_setGenericProfileActionScriptJPanel_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("newTimeIntervalJButtonActionPerformed_1", #["ActionEvent"], false, m_newTimeIntervalJButtonActionPerformed_1), 
        ("newAlwaysJButtonActionPerformed_1", #["ActionEvent"], false, m_newAlwaysJButtonActionPerformed_1), 
        ("newColorAtJButtonActionPerformed_1", #["ActionEvent"], false, m_newColorAtJButtonActionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionJPanel


namespace jclass_GenericProfileActionJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newColorAtJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$1",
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

end jclass_GenericProfileActionJPanel_jAnon1


namespace jclass_GenericProfileActionJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newTimeIntervalJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$2",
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

end jclass_GenericProfileActionJPanel_jAnon2


namespace jclass_GenericProfileActionJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newAlwaysJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel$3",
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

end jclass_GenericProfileActionJPanel_jAnon3


