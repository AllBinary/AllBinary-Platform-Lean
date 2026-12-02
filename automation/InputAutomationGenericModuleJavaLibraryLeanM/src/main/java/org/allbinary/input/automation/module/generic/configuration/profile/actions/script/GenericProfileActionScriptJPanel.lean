-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionScriptJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "defaultMutableTreeNode" (<- JR.new "DefaultMutableTreeNode" #[(JV.str "Root")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_updateJTree_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultTreeModel : JV := (<- JR.new "DefaultTreeModel" #[(<- JR.call this "getGenericProfileActionScript_0" #[])])
    let _ := (<- JR.call (<- JR.call this "getActionScriptJTree_0" #[]) "setModel_1" #[l_defaultTreeModel])
    let _ := (<- JR.callInherited this "GenericProfileActionScriptJPanel" "repaint_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Updated UI"), this, (JV.str "updateJTree")])
    pure JV.null


def m_getGenericProfileActionScript_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActionScript")


def m_setGenericProfileActionScript_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionScript : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActionScript" l_genericProfileActionScript
    pure JV.null


def m_getActionScriptJTree_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "actionScriptJTree")


def m_setActionScriptJTree_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_actionScriptJTree : JV := (JR.arg jargs 0)
    JR.setField this "actionScriptJTree" l_actionScriptJTree
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jScrollPane1" (<- JR.new "JScrollPane" #[])
    JR.setField this "actionScriptJTree" (<- JR.new "JTree" #[])
    let _ := (<- JR.callInherited this "GenericProfileActionScriptJPanel" "setLayout_1" #[(<- JR.new "GridLayout" #[(JV.int 1), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "actionScriptJTree") "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 500), (JV.int 500)])])
    let _ := (<- JR.call (<- JR.getField this "actionScriptJTree") "addMouseListener_1" #[(<- JR.newWith "GenericProfileActionScriptJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jScrollPane1") "setViewportView_1" #[(<- JR.getField this "actionScriptJTree")])
    let _ := (<- JR.callInherited this "GenericProfileActionScriptJPanel" "add_1" #[(<- JR.getField this "jScrollPane1")])
    pure JV.null


def m_actionScriptJTreeMouseReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let mut l_button : JV := (JR.asI (<- JR.call l_evt "getButton_0" #[]))
    if JR.truth (<- JR.eq l_button (<- JR.getStatic "MouseEvent" "BUTTON3")) then
        let mut l_treePath : JV := (<- JR.call (<- JR.call this "getActionScriptJTree_0" #[]) "getSelectionPath_0" #[])
        if JR.truth (<- JR.ne l_treePath JV.null) then
            let mut l_anyType : JV := (<- JR.call l_treePath "getLastPathComponent_0" #[])
            if JR.truth (<- JR.instanceOf l_anyType "CustomTreeNodeInterface") then
                let mut l_customTreeNodeInterface : JV := l_anyType
                let mut l_jPopupMenu : JV := (<- JR.call l_customTreeNodeInterface "getJPopupMenu_0" #[])
                let _ := (<- JR.call l_jPopupMenu "show_3" #[(<- JR.call l_evt "getSource_0" #[]), (<- JR.call l_evt "getX_0" #[]), (<- JR.call l_evt "getY_0" #[])])
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_actionScriptJTreeMouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionScriptJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel",
    super := "JPanel",
    interfaces := #["JTreeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("defaultMutableTreeNode", JV.null), ("genericProfileActionScript", JV.null), ("actionScriptJTree", JV.null), ("jScrollPane1", JV.null)],
    statics := #[],
    methods := #[
        ("updateJTree_0", #[], false, m_updateJTree_0), 
        ("getGenericProfileActionScript_0", #[], false, m_getGenericProfileActionScript_0), 
        ("setGenericProfileActionScript_1", #["GenericProfileActionScript"], false, m_setGenericProfileActionScript_1), 
        ("getActionScriptJTree_0", #[], false, m_getActionScriptJTree_0), 
        ("setActionScriptJTree_1", #["JTree"], false, m_setActionScriptJTree_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("actionScriptJTreeMouseReleased_1", #["MouseEvent"], false, m_actionScriptJTreeMouseReleased_1), 
        ("actionScriptJTreeMouseClicked_1", #["MouseEvent"], false, m_actionScriptJTreeMouseClicked_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionScriptJPanel


namespace jclass_GenericProfileActionScriptJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mouseClicked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "actionScriptJTreeMouseClicked_1" #[l_evt])
    pure JV.null


def m_mouseReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "actionScriptJTreeMouseReleased_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MouseAdapter" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionScriptJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel$1",
    super := "MouseAdapter",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("mouseClicked_1", #["MouseEvent"], false, m_mouseClicked_1), 
        ("mouseReleased_1", #["MouseEvent"], false, m_mouseReleased_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionScriptJPanel_jAnon1


