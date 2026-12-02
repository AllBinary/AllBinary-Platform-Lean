-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration.profile.actions
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericProfileActionsJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "newProfileActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "newProfileActionJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "okNewProfileActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "newProfileActionJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "genericProfileActionsJPanel" (<- JR.new "JPanel" #[])
    JR.setField this "genericProfileActionsJScrollPane" (<- JR.new "JScrollPane" #[])
    JR.setField this "genericProfileActionsJList" (<- JR.new "JList" #[])
    JR.setField this "newActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "deleteActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "saveJButton" (<- JR.new "JButton" #[])
    JR.setField this "blankGenericProfileActionJPanel" (<- JR.new "JPanel" #[])
    let _ := (<- JR.call (<- JR.getField this "newProfileActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 250), (JV.int 150)])])
    let _ := (<- JR.call (<- JR.getField this "newProfileActionJDialog") "setResizable_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "newProfileActionJLabel") "setText_1" #[(JV.str "New Action Name")])
    let _ := (<- JR.call (<- JR.getField this "okNewProfileActionJButton") "setText_1" #[(JV.str "Ok")])
    let _ := (<- JR.call (<- JR.getField this "okNewProfileActionJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionsJPanel_jAnon1" this #[] #[])])
    let mut l_newProfileActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "newProfileActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "newProfileActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_newProfileActionJDialogLayout])
    let _ := (<- JR.call l_newProfileActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 93), (JV.int 93), (JV.int 93)]) "addComponent_1" #[(<- JR.getField this "okNewProfileActionJButton")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 75), (JV.int 75), (JV.int 75)]) "addComponent_1" #[(<- JR.getField this "newProfileActionJLabel")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 29), (JV.int 29), (JV.int 29)]) "addComponent_4" #[(<- JR.getField this "newProfileActionJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 178), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])]) "addContainerGap_2" #[(JV.int 34), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_newProfileActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_newProfileActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "newProfileActionJLabel")]) "addGap_3" #[(JV.int 21), (JV.int 21), (JV.int 21)]) "addComponent_4" #[(<- JR.getField this "newProfileActionJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (JV.int 20), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "okNewProfileActionJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJPanel") "setPreferredSize_1" #[(<- JR.new "Dimension" #[(JV.int 10000), (JV.int 10000)])])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "addListSelectionListener_1" #[(<- JR.newWith "GenericProfileActionsJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJScrollPane") "setViewportView_1" #[(<- JR.getField this "genericProfileActionsJList")])
    let _ := (<- JR.call (<- JR.getField this "newActionJButton") "setText_1" #[(JV.str "New")])
    let _ := (<- JR.call (<- JR.getField this "newActionJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionsJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "deleteActionJButton") "setText_1" #[(JV.str "Delete")])
    let _ := (<- JR.call (<- JR.getField this "deleteActionJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionsJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "saveJButton") "setText_1" #[(JV.str "Save")])
    let _ := (<- JR.call (<- JR.getField this "saveJButton") "addActionListener_1" #[(<- JR.newWith "GenericProfileActionsJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 500), (JV.int 300)])])
    let mut l_blankGenericProfileActionJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "blankGenericProfileActionJPanel")])
    let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "setLayout_1" #[l_blankGenericProfileActionJPanelLayout])
    let _ := (<- JR.call l_blankGenericProfileActionJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_blankGenericProfileActionJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 500), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_blankGenericProfileActionJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_blankGenericProfileActionJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 296), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let mut l_genericProfileActionsJPanelLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "genericProfileActionsJPanel")])
    let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJPanel") "setLayout_1" #[l_genericProfileActionsJPanelLayout])
    let _ := (<- JR.call l_genericProfileActionsJPanelLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "genericProfileActionsJScrollPane"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 95), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "blankGenericProfileActionJPanel"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "newActionJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "deleteActionJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "saveJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_genericProfileActionsJPanelLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "newActionJButton")]) "addComponent_1" #[(<- JR.getField this "deleteActionJButton")]) "addComponent_1" #[(<- JR.getField this "saveJButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_genericProfileActionsJPanelLayout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addComponent_4" #[(<- JR.getField this "blankGenericProfileActionJPanel"), (JV.int 0), (JV.int 296), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.getField this "genericProfileActionsJScrollPane"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 296), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addContainerGap_2" #[(<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "GenericProfileActionsJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "genericProfileActionsJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 596), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_2" #[(<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "genericProfileActionsJPanel"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 336), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
    pure JV.null


def m_setModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultListModelHelper : JV := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "getDefaultListModelHelper_0" #[])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.call l_defaultListModelHelper "getListModel_0" #[]) "getSize_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "setModel_1" #[(<- JR.call l_defaultListModelHelper "getListModel_0" #[])])
        pure ()
    pure JV.null


def m_saveJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "save_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "saveJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_updateProfileActionUI_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_profileActionNameString : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "removeAll_0" #[])
    if JR.truth (<- JR.ne l_profileActionNameString JV.null) then
        let mut l_genericProfileAction : JV := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "getAction_1" #[l_profileActionNameString])
        let _ := (<- JR.call this "setGenericProfileActionJPanel_1" #[(<- JR.new "GenericProfileActionJPanel" #[])])
        let _ := (<- JR.call (<- JR.call this "getGenericProfileActionJPanel_0" #[]) "setGenericProfileAction_1" #[l_genericProfileAction])
        let _ := (<- JR.call (<- JR.call this "getGenericProfileActionJPanel_0" #[]) "updateProfileActionUI_0" #[])
        let mut l_layout : JV := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "getLayout_0" #[])
        let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 395), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call this "getGenericProfileActionJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
        let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 256), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_4" #[(<- JR.call this "getGenericProfileActionJPanel_0" #[]), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Setting Configuration Profile Actions JPanel"), this, (JV.str "genericProfileActionsJListValueChanged")])
        pure ()
    pure JV.null


def m_genericProfileActionsJListValueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_profileActionNameString : JV := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "getSelectedValue_0" #[])
        let _ := (<- JR.call this "updateProfileActionUI_1" #[l_profileActionNameString])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "genericProfileActionsJListValueChanged"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_okNewProfileActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_newActionName : JV := (<- JR.call (<- JR.getField this "newProfileActionJTextField") "getText_0" #[])
        let _ := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "add_1" #[l_newActionName])
        let _ := (<- JR.call this "setModel_0" #[])
        let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "setSelectedValue_2" #[l_newActionName, (JV.bool true)])
        let _ := (<- JR.call (<- JR.getField this "newProfileActionJDialog") "setVisible_1" #[(JV.bool false)])
        let _ := (<- JR.call this "updateProfileActionUI_1" #[l_newActionName])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "okNewProfileActionJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_deleteActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "getSelectedValues_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_anyType))) then break
                let mut l_nextSelectedValueString : JV := (<- JR.aget l_anyType l_index)
                let _ := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "remove_1" #[l_nextSelectedValueString])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call this "selectFirstElement_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "deleteActionJButtonActionPerformed"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_selectFirstElement_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setModel_0" #[])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "genericProfileActionsJList") "getModel_0" #[]) "getSize_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "genericProfileActionsJList") "setSelectedValue_2" #[(<- JR.call (<- JR.call (<- JR.getField this "genericProfileActionsJList") "getModel_0" #[]) "getElementAt_1" #[(JV.int 0)]), (JV.bool true)])
        let _ := (<- JR.call this "updateProfileActionUI_1" #[(<- JR.call (<- JR.call (<- JR.getField this "genericProfileActionsJList") "getModel_0" #[]) "getElementAt_1" #[(JV.int 0)])])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "removeAll_0" #[])
        let _ := (<- JR.call (<- JR.getField this "blankGenericProfileActionJPanel") "repaint_0" #[])
        pure ()
    pure JV.null


def m_getGenericProfileActionJPanel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActionJPanel")


def m_setGenericProfileActionJPanel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActionJPanel : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActionJPanel" l_genericProfileActionJPanel
    pure JV.null


def m_getGenericProfileActions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActions")


def m_setGenericProfileActions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActions : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActions" l_genericProfileActions
    pure JV.null


def m_newActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "newProfileActionJDialog") "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("genericProfileActions", JV.null), ("genericProfileActionJPanel", JV.null), ("blankGenericProfileActionJPanel", JV.null), ("deleteActionJButton", JV.null), ("genericProfileActionsJList", JV.null), ("genericProfileActionsJPanel", JV.null), ("genericProfileActionsJScrollPane", JV.null), ("newActionJButton", JV.null), ("newProfileActionJDialog", JV.null), ("newProfileActionJLabel", JV.null), ("newProfileActionJTextField", JV.null), ("okNewProfileActionJButton", JV.null), ("saveJButton", JV.null)],
    statics := #[],
    methods := #[
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("setModel_0", #[], false, m_setModel_0), 
        ("saveJButtonActionPerformed_1", #["ActionEvent"], false, m_saveJButtonActionPerformed_1), 
        ("updateProfileActionUI_1", #["String"], false, m_updateProfileActionUI_1), 
        ("genericProfileActionsJListValueChanged_1", #["ListSelectionEvent"], false, m_genericProfileActionsJListValueChanged_1), 
        ("okNewProfileActionJButtonActionPerformed_1", #["ActionEvent"], false, m_okNewProfileActionJButtonActionPerformed_1), 
        ("deleteActionJButtonActionPerformed_1", #["ActionEvent"], false, m_deleteActionJButtonActionPerformed_1), 
        ("selectFirstElement_0", #[], false, m_selectFirstElement_0), 
        ("getGenericProfileActionJPanel_0", #[], false, m_getGenericProfileActionJPanel_0), 
        ("setGenericProfileActionJPanel_1", #["GenericProfileActionJPanel"], false, m_setGenericProfileActionJPanel_1), 
        ("getGenericProfileActions_0", #[], false, m_getGenericProfileActions_0), 
        ("setGenericProfileActions_1", #["GenericProfileActions"], false, m_setGenericProfileActions_1), 
        ("newActionJButtonActionPerformed_1", #["ActionEvent"], false, m_newActionJButtonActionPerformed_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionsJPanel


namespace jclass_GenericProfileActionsJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "okNewProfileActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$1",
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

end jclass_GenericProfileActionsJPanel_jAnon1


namespace jclass_GenericProfileActionsJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_valueChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "genericProfileActionsJListValueChanged_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ListSelectionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$2",
    super := "ListSelectionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("valueChanged_1", #["ListSelectionEvent"], false, m_valueChanged_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericProfileActionsJPanel_jAnon2


namespace jclass_GenericProfileActionsJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "newActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$3",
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

end jclass_GenericProfileActionsJPanel_jAnon3


namespace jclass_GenericProfileActionsJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "deleteActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel_jAnon4",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$4",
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

end jclass_GenericProfileActionsJPanel_jAnon4


namespace jclass_GenericProfileActionsJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "saveJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GenericProfileActionsJPanel_jAnon5",
    javaName := "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel$5",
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

end jclass_GenericProfileActionsJPanel_jAnon5


