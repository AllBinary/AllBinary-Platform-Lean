-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RemoveActionScriptItemJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "removeJButton" (<- JR.new "JButton" #[])
    let _ := (<- JR.callInherited this "RemoveActionScriptItemJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[])])
    let _ := (<- JR.call (<- JR.getField this "removeJButton") "setText_1" #[(JV.str "Remove")])
    let _ := (<- JR.call (<- JR.getField this "removeJButton") "addActionListener_1" #[(<- JR.newWith "RemoveActionScriptItemJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.callInherited this "RemoveActionScriptItemJPanel" "add_1" #[(<- JR.getField this "removeJButton")])
    pure JV.null


def m_removeJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_genericProfileAction : JV := (<- JR.call (<- JR.getField this "genericProfileActionJPanel") "getGenericProfileAction_0" #[])
    if JR.truth (<- JR.eq l_genericProfileAction JV.null) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "GenericProfileAction was null"), this, (JV.str "removeJButtonActionPerformed")])
        return JV.null
    let _ := (<- JR.call (<- JR.call l_genericProfileAction "getGenericProfileActionScript_0" #[]) "removeCondition_1" #[(<- JR.getField this "profileActionScriptConditionInterface")])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionJPanel") "updateProfileActionUI_0" #[])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionJPanel : JV := (JR.arg jargs 0)
    let mut l_profileActionScriptConditionInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Panel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "genericProfileActionJPanel" l_genericProfileActionJPanel
    JR.setField this "profileActionScriptConditionInterface" l_profileActionScriptConditionInterface
    pure this

initialize JR.registerClass {
    name := "RemoveActionScriptItemJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel",
    super := "Panel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("genericProfileActionJPanel", JV.null), ("profileActionScriptConditionInterface", JV.null), ("removeJButton", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("removeJButtonActionPerformed_1", #["ActionEvent"], false, m_removeJButtonActionPerformed_1), 
        ("jinit_2", #["GenericProfileActionJPanel", "ProfileActionScriptConditionInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RemoveActionScriptItemJPanel


namespace jclass_RemoveActionScriptItemJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "removeJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RemoveActionScriptItemJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel$1",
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

end jclass_RemoveActionScriptItemJPanel_jAnon1


