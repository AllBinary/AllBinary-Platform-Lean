-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.actions.script.condition
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicProfileActionScriptCondition

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicProfileActionScriptCondition" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addProcessorNodes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_processorActionItemNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_processorActionItemNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "NAME")]) (JV.int 0)) then
                let _ := (<- JR.call this "addProcessor_1" #[(<- JR.callStatic "ProfileActionScriptInputFactory" "getInstance_1" #[l_processorActionItemNode])])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_processorActionItemNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileActionScriptOutputData" "NAME")]) (JV.int 0)) then
                    let _ := (<- JR.call this "addProcessor_1" #[(<- JR.callStatic "ProfileActionScriptOutputFactory" "getInstance_1" #[l_processorActionItemNode])])
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setProfileActionProcessorInterfaceVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    let _ := (<- JR.call this "setProfileActionConditionInterfaceVector_1" #[(<- JR.new "BasicArrayListD" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "BasicProfileActionScriptCondition" "getJPopupMenu_0" #[]) "add_1" #[(<- JR.call this "getConditionJPopupMenu_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "BasicProfileActionScriptCondition" "getJPopupMenu_0" #[]) "add_1" #[(<- JR.call this "getInputJPopupMenu_0" #[])])
    let _ := (<- JR.call (<- JR.callInherited this "BasicProfileActionScriptCondition" "getJPopupMenu_0" #[]) "add_1" #[(<- JR.call this "getOutputJPopupMenu_0" #[])])
    pure JV.null


def m_getConditionJPopupMenu_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jMenu : JV := (<- JR.new "JMenu" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_CONDITION")])
    let mut l_jMenuItemColorAt : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_COLOR_AT")])
    let mut l_jMenuItemAlways : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_ALWAYS")])
    let mut l_jMenuItemTimeInterval : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_TIME_INTERVAL")])
    let _ := (<- JR.call l_jMenuItemColorAt "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenuItemAlways "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenuItemTimeInterval "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemColorAt])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemAlways])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemTimeInterval])
    return l_jMenu


def m_getInputJPopupMenu_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jMenu : JV := (<- JR.new "JMenu" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_INPUT")])
    let mut l_jMenuItemKey : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_KEY_INPUT")])
    let mut l_jMenuItemMouse : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_MOUSE_INPUT")])
    let mut l_jMenuItemJoystick : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_JOYSTICK_INPUT")])
    let _ := (<- JR.call l_jMenuItemKey "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenuItemMouse "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenuItemJoystick "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemKey])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemMouse])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemJoystick])
    return l_jMenu


def m_getOutputJPopupMenu_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jMenu : JV := (<- JR.new "JMenu" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_OUTPUT")])
    let mut l_jMenuItemImage : JV := (<- JR.new "JMenuItem" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_IMAGE_OUTPUT")])
    let _ := (<- JR.call l_jMenuItemImage "addActionListener_1" #[this])
    let _ := (<- JR.call l_jMenu "add_1" #[l_jMenuItemImage])
    return l_jMenu


def m_addProcessor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionProcessorInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptCondition" "commonStrings") "START"), this, (JV.str "addInput")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionProcessorInterfaceVector_0" #[]) "add_1" #[l_profileActionProcessorInterface])
    let _ := (<- JR.callInherited this "BasicProfileActionScriptCondition" "add_1" #[l_profileActionProcessorInterface])
    pure JV.null


def m_removeProcessor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionProcessorInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptCondition" "commonStrings") "START"), this, (JV.str "removeInput")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionProcessorInterfaceVector_0" #[]) "remove_1" #[l_profileActionProcessorInterface])
    let _ := (<- JR.callInherited this "BasicProfileActionScriptCondition" "remove_1" #[l_profileActionProcessorInterface])
    pure JV.null


def m_removeCondition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionScriptNodeInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptCondition" "commonStrings") "START"), this, (JV.str "removeCondition")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[]) "remove_1" #[l_profileActionScriptNodeInterface])
    let _ := (<- JR.callInherited this "BasicProfileActionScriptCondition" "remove_1" #[l_profileActionScriptNodeInterface])
    pure JV.null


def m_addCondition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionScriptNodeInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptCondition" "commonStrings") "START"), this, (JV.str "addCondition")])
    let _ := (<- JR.call (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[]) "add_1" #[l_profileActionScriptNodeInterface])
    let _ := (<- JR.callInherited this "BasicProfileActionScriptCondition" "add_1" #[l_profileActionScriptNodeInterface])
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "GenericProfileActionScriptConditionData" "NAME")])
    let mut l_profileActionConditionInterfaceVector : JV := (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_profileActionConditionInterfaceVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_profileActionConditionInterface : JV := (<- JR.call l_profileActionConditionInterfaceVector "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_profileActionConditionInterface "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_profileActionProcessorInterfaceVector : JV := (<- JR.call this "getProfileActionProcessorInterfaceVector_0" #[])
    let mut l_size2 : JV := (JR.asI (<- JR.call l_profileActionProcessorInterfaceVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let mut l_profileActionProcessorInterface : JV := (<- JR.call l_profileActionProcessorInterfaceVector "get_1" #[l_index])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_profileActionProcessorInterface "toXmlNode_1" #[l_document])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_getProfileActionConditionInterfaceVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "profileActionConditionInterfaceVector")


def m_setProfileActionConditionInterfaceVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionConditionInterfaceVector : JV := (JR.arg jargs 0)
    JR.setField this "profileActionConditionInterfaceVector" l_profileActionConditionInterfaceVector
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_actionEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callSuper "ProfileActionScriptItem" this "actionPerformed_1" #[l_actionEvent])
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "DELETE")]) (JV.int 0)) then
            if JR.truth (<- JR.instanceOf (<- JR.callInherited this "BasicProfileActionScriptCondition" "getParent_0" #[]) "ProfileActionScriptNodeInterface") then
                let mut l_profileActionScriptNodeInterface : JV := (<- JR.callInherited this "BasicProfileActionScriptCondition" "getParent_0" #[])
                let _ := (<- JR.call l_profileActionScriptNodeInterface "removeCondition_1" #[this])
                let _ := (<- JR.call (<- JR.call (<- JR.callStatic "JTreeInterfaceFactory" "getInstance_0" #[]) "getJTreeInterface_0" #[]) "updateJTree_0" #[])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_COLOR_AT")]) (JV.int 0)) then
                let _ := (<- JR.call this "addCondition_1" #[(<- JR.new "ColorAtActionScriptCondition" #[])])
                let _ := (<- JR.call this "updateTree_0" #[])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_ALWAYS")]) (JV.int 0)) then
                    let _ := (<- JR.call this "addCondition_1" #[(<- JR.new "AlwaysActionScriptCondition" #[])])
                    let _ := (<- JR.call this "updateTree_0" #[])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_TIME_INTERVAL")]) (JV.int 0)) then
                        let _ := (<- JR.call this "addCondition_1" #[(<- JR.new "TimeIntervalActionScriptCondition" #[])])
                        let _ := (<- JR.call this "updateTree_0" #[])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_KEY_INPUT")]) (JV.int 0)) then
                            let _ := (<- JR.call this "addProcessor_1" #[(<- JR.new "KeyboardActionScriptInput" #[])])
                            let _ := (<- JR.call this "updateTree_0" #[])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_MOUSE_INPUT")]) (JV.int 0)) then
                                let _ := (<- JR.call this "addProcessor_1" #[(<- JR.new "MouseActionScriptInput" #[])])
                                let _ := (<- JR.call this "updateTree_0" #[])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionEvent "getActionCommand_0" #[]) "compareTo_1" #[(<- JR.getInherited this "BasicProfileActionScriptCondition" "NEW_IMAGE_OUTPUT")]) (JV.int 0)) then
                                    let _ := (<- JR.call this "addProcessor_1" #[(<- JR.new "ImageActionScriptOutput" #[])])
                                    let _ := (<- JR.call this "updateTree_0" #[])
                                    pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "put_4" #[(JV.str "Error"), this, (JV.str "actionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getProfileActionProcessorInterfaceVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "profileActionProcessorInterfaceVector")


def m_setProfileActionProcessorInterfaceVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionProcessorInterfaceVector : JV := (JR.arg jargs 0)
    JR.setField this "profileActionProcessorInterfaceVector" l_profileActionProcessorInterfaceVector
    pure JV.null


def m_updateTree_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.callStatic "JTreeInterfaceFactory" "getInstance_0" #[]) "getJTreeInterface_0" #[]) "updateJTree_0" #[])
    let mut l_treePath : JV := (<- JR.new "TreePath" #[this])
    let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.callStatic "JTreeInterfaceFactory" "getInstance_0" #[]) "getJTreeInterface_0" #[]) "getActionScriptJTree_0" #[]) "expandPath_1" #[l_treePath])
    pure JV.null


def m_shouldProcess_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let mut l_profileActionConditionInterfaceVector : JV := (<- JR.call this "getProfileActionConditionInterfaceVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_profileActionConditionInterfaceVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_profileActionScriptConditionInterface : JV := (<- JR.call l_profileActionConditionInterfaceVector "get_1" #[l_index])
            if JR.truth (JR.not (<- JR.call l_profileActionScriptConditionInterface "shouldProcess_1" #[l_frame])) then
                return (JV.bool false)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool true)


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil_BasicProfileActionScriptCondition") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Start - Processing ")]) "appendint_1" #[(<- JR.call (<- JR.call this "getProfileActionProcessorInterfaceVector_0" #[]) "size_0" #[])]) "append_1" #[(JV.str " inputs")]) "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "BasicProfileActionScriptCondition" "commonStrings") "PROCESS")])
    let mut l_profileActionProcessorInterfaceVector : JV := (<- JR.call this "getProfileActionProcessorInterfaceVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_profileActionProcessorInterfaceVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_profileActionScriptProcessorInterface : JV := (<- JR.call l_profileActionProcessorInterfaceVector "get_1" #[l_index])
            let _ := (<- JR.call l_profileActionScriptProcessorInterface "process_1" #[l_frame])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ProfileActionScriptItem" this #[l_label, l_node]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    let mut l_nodeList : JV := (<- JR.call l_node "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_actionItemNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call l_actionItemNode "getNodeType_0" #[]) (<- JR.getStatic "Node" "ELEMENT_NODE")) then
                if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionItemNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileActionScriptConditionData" "NAME")]) (JV.int 0)) then
                    let _ := (<- JR.call this "addCondition_1" #[(<- JR.callStatic "ProfileActionScriptConditionFactory" "getInstance_1" #[l_actionItemNode])])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionItemNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileActionScriptInputData" "NAME")]) (JV.int 0)) then
                        let _ := (<- JR.call this "addProcessor_1" #[(<- JR.callStatic "ProfileActionScriptInputFactory" "getInstance_1" #[l_actionItemNode])])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_actionItemNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getStatic "GenericProfileActionScriptOutputData" "NAME")]) (JV.int 0)) then
                            let _ := (<- JR.call this "addProcessor_1" #[(<- JR.callStatic "ProfileActionScriptOutputFactory" "getInstance_1" #[l_actionItemNode])])
                            pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_label : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ProfileActionScriptItem" this #[l_label]
    let _ <- jfields this
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "BasicProfileActionScriptCondition",
    javaName := "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition",
    super := "ProfileActionScriptItem",
    interfaces := #["ProfileActionScriptConditionInterface"],
    isInterface := false,
    fields := #[("logUtil_BasicProfileActionScriptCondition", JV.null), ("profileActionProcessorInterfaceVector", JV.null), ("profileActionConditionInterfaceVector", JV.null)],
    statics := #[],
    methods := #[
        ("addProcessorNodes_1", #["Node"], false, m_addProcessorNodes_1), 
        ("init_0", #[], false, m_init_0), 
        ("getConditionJPopupMenu_0", #[], false, m_getConditionJPopupMenu_0), 
        ("getInputJPopupMenu_0", #[], false, m_getInputJPopupMenu_0), 
        ("getOutputJPopupMenu_0", #[], false, m_getOutputJPopupMenu_0), 
        ("addProcessor_1", #["ProfileActionScriptProcessorInterface"], false, m_addProcessor_1), 
        ("removeProcessor_1", #["ProfileActionScriptProcessorInterface"], false, m_removeProcessor_1), 
        ("removeCondition_1", #["ProfileActionScriptNodeInterface"], false, m_removeCondition_1), 
        ("addCondition_1", #["ProfileActionScriptNodeInterface"], false, m_addCondition_1), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("getProfileActionConditionInterfaceVector_0", #[], false, m_getProfileActionConditionInterfaceVector_0), 
        ("setProfileActionConditionInterfaceVector_1", #["BasicArrayList"], false, m_setProfileActionConditionInterfaceVector_1), 
        ("actionPerformed_1", #["ActionEvent"], false, m_actionPerformed_1), 
        ("getProfileActionProcessorInterfaceVector_0", #[], false, m_getProfileActionProcessorInterfaceVector_0), 
        ("setProfileActionProcessorInterfaceVector_1", #["BasicArrayList"], false, m_setProfileActionProcessorInterfaceVector_1), 
        ("updateTree_0", #[], false, m_updateTree_0), 
        ("shouldProcess_1", #["Long"], false, m_shouldProcess_1), 
        ("process_1", #["Long"], false, m_process_1), 
        ("jinit_2", #["String", "Node"], false, jinit_2), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicProfileActionScriptCondition


