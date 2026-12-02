-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ProfileActionScriptItem

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setJPopupMenu_1" #[(<- JR.new "JPopupMenu" #[])])
    let mut l_jMenuItemEdit : JV := (<- JR.new "JMenuItem" #[(<- JR.getStatic "ProfileActionScriptItem" "EDIT")])
    let mut l_jMenuItemDelete : JV := (<- JR.new "JMenuItem" #[(<- JR.getStatic "ProfileActionScriptItem" "DELETE")])
    let _ := (<- JR.call l_jMenuItemEdit "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenuItemDelete "addActionListener_1" #[this])
    let _ := (<- JR.call (<- JR.call this "getJPopupMenu_0" #[]) "add_1" #[l_jMenuItemEdit])
    let _ := (<- JR.call (<- JR.call this "getJPopupMenu_0" #[]) "add_1" #[l_jMenuItemDelete])
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getJPopupMenu_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "jPopupMenu")


def m_showDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_actionEvent : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "ProfileActionScriptItem" "EDIT")]) (JV.int 0)) then
        let _ := (<- JR.call this "showDialog_0" #[])
        pure ()
    pure JV.null


def m_setJPopupMenu_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jPopupMenu : JV := (JR.arg jargs 0)
    JR.setField this "jPopupMenu" l_jPopupMenu
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "DefaultMutableTreeNode" this #[l_label]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Label: ") l_label), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DefaultMutableTreeNode" this #[l_label]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Label: ") l_label), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "ProfileActionScriptItem",
    javaName := "org.allbinary.input.automation.actions.script.ProfileActionScriptItem",
    super := "DefaultMutableTreeNode",
    interfaces := #["ProfileActionScriptItemInterface", "ActionListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("jPopupMenu", JV.null)],
    statics := #[("EDIT", (JV.str "Edit")), ("DELETE", (JV.str "Delete")), ("NEW_CONDITION", (JV.str "New Condition")), ("NEW_INPUT", (JV.str "New Input")), ("NEW_OUTPUT", (JV.str "New Output")), ("NEW_COLOR_AT", (JV.str "Color At")), ("NEW_TIME_INTERVAL", (JV.str "Time Interval")), ("NEW_ALWAYS", (JV.str "Always On/Off")), ("NEW_KEY_INPUT", (JV.str "Key")), ("NEW_MOUSE_INPUT", (JV.str "Mouse")), ("NEW_JOYSTICK_INPUT", (JV.str "Joystick")), ("NEW_IMAGE_OUTPUT", (JV.str "Image"))],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("process_1", #["Long"], false, m_process_1), 
        ("getJPopupMenu_0", #[], false, m_getJPopupMenu_0), 
        ("showDialog_0", #[], false, m_showDialog_0), 
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("setJPopupMenu_1", #["JPopupMenu"], false, m_setJPopupMenu_1), 
        ("jinit_2", #["String", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ProfileActionScriptItem


