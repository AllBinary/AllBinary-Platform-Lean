-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActionScriptItemJPanel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNewActionScriptInputJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "newActionScriptInputJPanel")


def m_setNewActionScriptInputJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newActionScriptInputJPanel : JV := (JR.arg jargs 0)
    JR.setField this "newActionScriptInputJPanel" l_newActionScriptInputJPanel
    pure JV.null


def m_getRemoveJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "removeJPanel")


def m_setRemoveJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_removeJPanel : JV := (JR.arg jargs 0)
    JR.setField this "removeJPanel" l_removeJPanel
    pure JV.null


def m_getScriptItemJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "scriptItemJPanel")


def m_setScriptItemJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scriptItemJPanel : JV := (JR.arg jargs 0)
    JR.setField this "scriptItemJPanel" l_scriptItemJPanel
    pure JV.null


def m_getNewActionScriptConditionJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "newActionScriptConditionJPanel")


def m_setNewActionScriptConditionJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_newActionScriptConditionJPanel : JV := (JR.arg jargs 0)
    JR.setField this "newActionScriptConditionJPanel" l_newActionScriptConditionJPanel
    pure JV.null


def m_getChildActionScriptConditionJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "childActionScriptConditionJPanel")


def m_setChildActionScriptConditionJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_childActionScriptConditionJPanel : JV := (JR.arg jargs 0)
    JR.setField this "childActionScriptConditionJPanel" l_childActionScriptConditionJPanel
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "newActionScriptInputJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "childActionScriptConditionJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "newActionScriptConditionJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "scriptItemJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "removeJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.call (<- JR.getField this "newActionScriptInputJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let mut l_childActionScriptConditionJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "childActionScriptConditionJPanel")])
    let _ := (<- JR.call (<- JR.getField this "childActionScriptConditionJPanel") "setLayout_1" #[l_childActionScriptConditionJPanelLayout])
    let _ := (<- JR.call l_childActionScriptConditionJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_childActionScriptConditionJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 229), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_childActionScriptConditionJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_childActionScriptConditionJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 8), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "newActionScriptConditionJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "scriptItemJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "removeJPanel") "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 1)])])
    let _ := (<- JR.call (<- JR.getField this "removeJPanel") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 30), (JV.int 20)])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ActionScriptItemJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "scriptItemJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 167), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "removeJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 56), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addComponent_4" #[(<- JR.getField this "newActionScriptInputJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 229), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "newActionScriptConditionJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 229), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "childActionScriptConditionJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "scriptItemJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 31), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_5" #[(<- JR.getField this "removeJPanel"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 31), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "childActionScriptConditionJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "newActionScriptConditionJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 28), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "newActionScriptInputJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 30), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "ActionScriptItemJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("childActionScriptConditionJPanel", JV.null), ("newActionScriptConditionJPanel", JV.null), ("newActionScriptInputJPanel", JV.null), ("removeJPanel", JV.null), ("scriptItemJPanel", JV.null)],
    statics := #[],
    methods := #[
        ("getNewActionScriptInputJPanel_0", #[], false, m_getNewActionScriptInputJPanel_0), 
        ("setNewActionScriptInputJPanel_1", #["JPanel"], false, m_setNewActionScriptInputJPanel_1), 
        ("getRemoveJPanel_0", #[], false, m_getRemoveJPanel_0), 
        ("setRemoveJPanel_1", #["JPanel"], false, m_setRemoveJPanel_1), 
        ("getScriptItemJPanel_0", #[], false, m_getScriptItemJPanel_0), 
        ("setScriptItemJPanel_1", #["JPanel"], false, m_setScriptItemJPanel_1), 
        ("getNewActionScriptConditionJPanel_0", #[], false, m_getNewActionScriptConditionJPanel_0), 
        ("setNewActionScriptConditionJPanel_1", #["JPanel"], false, m_setNewActionScriptConditionJPanel_1), 
        ("getChildActionScriptConditionJPanel_0", #[], false, m_getChildActionScriptConditionJPanel_0), 
        ("setChildActionScriptConditionJPanel_1", #["JPanel"], false, m_setChildActionScriptConditionJPanel_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActionScriptItemJPanel


