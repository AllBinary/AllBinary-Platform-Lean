-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageActionScriptOutputJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setImageTypeJlistModel_0" #[])
    let mut l_imageTypes : JV := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "getImageTypes_0" #[])
    let mut l_vector : JV := (<- JR.call l_imageTypes "getVector_0" #[])
    let mut l_selectedArray : JV := (<- JR.newArray "I" 1 #[(<- JR.call l_vector "size_0" #[])])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_imageType : JV := (<- JR.call l_vector "get_1" #[l_index])
            let jtemp1 : JV := l_index
            l_index := (JR.inc jtemp1)
            JR.aset l_selectedArray jtemp1 (JR.asI (<- JR.call l_imageType "getIndex_0" #[]))
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "itemTypesJList") "setSelectedIndices_1" #[l_selectedArray])
    if JR.truth (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "isSaved_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "saveJCheckBox") "setSelected_1" #[(JV.bool true)])
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "isSaved_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "displayJCheckBox") "setSelected_1" #[(JV.bool true)])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "log_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (<- JR.call (<- JR.getField this "itemTypesJList") "getSelectedValues_0" #[])
    let mut l_imageTypes : JV := (<- JR.callStatic "ImageTypes" "valueOf_1" #[l_anyType])
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "setImageTypes_1" #[l_imageTypes])
    if JR.truth (<- JR.call (<- JR.getField this "saveJCheckBox") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "setSaved_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "setSaved_1" #[(JV.bool false)])
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "displayJCheckBox") "isSelected_0" #[]) then
        let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "setDisplay_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "setDisplay_1" #[(JV.bool false)])
        pure ()
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionScriptOutputInterface") "log_0" #[])
    pure JV.null


def m_setImageTypeJlistModel_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultListModel : JV := (<- JR.new "DefaultListModel" #[])
    let mut l_vector : JV := (<- JR.callStatic "InputImageType" "getAllAsVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_imageType : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call l_defaultListModel "addElement_1" #[(<- JR.call l_imageType "getName_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "itemTypesJList") "setModel_1" #[l_defaultListModel])
    pure JV.null


def m_getCapturedImageActionJDialog_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "capturedImageActionJDialog")


def m_setCapturedImageActionJDialog_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_capturedImageActionJDialog : JV := (JR.arg jargs 0)
    JR.setField this "capturedImageActionJDialog" l_capturedImageActionJDialog
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "capturedImageActionJDialog" (<- JR.new "JDialog" #[])
    JR.setField this "titleJLabel" (<- JR.new "JLabel" #[])
    JR.setField this "okJButton" (<- JR.new "JButton" #[])
    JR.setField this "saveJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "displayJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "jScrollPane1" (<- JR.new "JScrollPane" #[])
    JR.setField this "itemTypesJList" (<- JR.new "JList" #[])
    JR.setField this "capturedImageActionJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionJDialog") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 250), (JV.int 250)])])
    let _ := (<- JR.call (<- JR.getField this "titleJLabel") "setText_1" #[(JV.str "Image Output Options")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "setText_1" #[(JV.str "OK")])
    let _ := (<- JR.call (<- JR.getField this "okJButton") "addActionListener_1" #[(<- JR.newWith "ImageActionScriptOutputJPanel_jAnon1" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "saveJCheckBox") "setText_1" #[(JV.str "Save To File")])
    let _ := (<- JR.call (<- JR.getField this "saveJCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "saveJCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "displayJCheckBox") "setText_1" #[(JV.str "Display")])
    let _ := (<- JR.call (<- JR.getField this "displayJCheckBox") "setBorder_1" #[(<- JR.callStatic "BorderFactory" "createEmptyBorder_4" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "displayJCheckBox") "setMargin_1" #[(<- JR.new "Insets" #[(JV.int 0), (JV.int 0), (JV.int 0), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "displayJCheckBox") "addActionListener_1" #[(<- JR.newWith "ImageActionScriptOutputJPanel_jAnon2" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "itemTypesJList") "setModel_1" #[(<- JR.newWith "ImageActionScriptOutputJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jScrollPane1") "setViewportView_1" #[(<- JR.getField this "itemTypesJList")])
    let mut l_capturedImageActionJDialogLayout : JV := (<- JR.new "GroupLayout" #[(<- JR.call (<- JR.getField this "capturedImageActionJDialog") "getContentPane_0" #[])])
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "capturedImageActionJDialog") "getContentPane_0" #[]) "setLayout_1" #[l_capturedImageActionJDialogLayout])
    let _ := (<- JR.call l_capturedImageActionJDialogLayout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 61), (JV.int 61), (JV.int 61)]) "addComponent_1" #[(<- JR.getField this "titleJLabel")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "displayJCheckBox")]) "addComponent_2" #[(<- JR.getField this "saveJCheckBox"), (<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 84), (JV.int 84), (JV.int 84)]) "addComponent_1" #[(<- JR.getField this "okJButton")])])])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_4" #[(<- JR.getField this "jScrollPane1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 216), (<- JR.getStatic "Short" "MAX_VALUE")])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_capturedImageActionJDialogLayout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_capturedImageActionJDialogLayout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "titleJLabel")]) "addGap_3" #[(JV.int 5), (JV.int 5), (JV.int 5)]) "addComponent_4" #[(<- JR.getField this "jScrollPane1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (JV.int 105), (<- JR.getStatic "Short" "MAX_VALUE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "saveJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "displayJCheckBox")]) "addGap_3" #[(JV.int 9), (JV.int 9), (JV.int 9)]) "addComponent_1" #[(<- JR.getField this "okJButton")]) "addContainerGap_0" #[])])])
    let _ := (<- JR.callInherited this "ImageActionScriptOutputJPanel" "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 100), (JV.int 0)])])
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionJButton") "setText_1" #[(JV.str "Edit")])
    let _ := (<- JR.call (<- JR.getField this "capturedImageActionJButton") "addActionListener_1" #[(<- JR.newWith "ImageActionScriptOutputJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Capture Image:")])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ImageActionScriptOutputJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addPreferredGap_3" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "capturedImageActionJButton")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "capturedImageActionJButton")])])])
    pure JV.null


def m_displayJCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_okJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "update_0" #[])
    let _ := (<- JR.call (<- JR.call this "getCapturedImageActionJDialog_0" #[]) "setVisible_1" #[(JV.bool false)])
    pure JV.null


def m_capturedImageActionJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getCapturedImageActionJDialog_0" #[]) "setVisible_1" #[(JV.bool true)])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_capturedImageActionScriptOutputInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "capturedImageActionScriptOutputInterface" l_capturedImageActionScriptOutputInterface
    let _ := (<- JR.call this "set_0" #[])
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputJPanel",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("capturedImageActionScriptOutputInterface", JV.null), ("capturedImageActionJButton", JV.null), ("capturedImageActionJDialog", JV.null), ("displayJCheckBox", JV.null), ("itemTypesJList", JV.null), ("jLabel1", JV.null), ("jScrollPane1", JV.null), ("okJButton", JV.null), ("saveJCheckBox", JV.null), ("titleJLabel", JV.null)],
    statics := #[],
    methods := #[
        ("set_0", #[], false, m_set_0), 
        ("update_0", #[], false, m_update_0), 
        ("setImageTypeJlistModel_0", #[], false, m_setImageTypeJlistModel_0), 
        ("getCapturedImageActionJDialog_0", #[], false, m_getCapturedImageActionJDialog_0), 
        ("setCapturedImageActionJDialog_1", #["JDialog"], false, m_setCapturedImageActionJDialog_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("displayJCheckBoxActionPerformed_1", #["ActionEvent"], false, m_displayJCheckBoxActionPerformed_1), 
        ("okJButtonActionPerformed_1", #["ActionEvent"], false, m_okJButtonActionPerformed_1), 
        ("capturedImageActionJButtonActionPerformed_1", #["ActionEvent"], false, m_capturedImageActionJButtonActionPerformed_1), 
        ("jinit_1", #["ImageActionScriptOutputInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageActionScriptOutputJPanel


namespace jclass_ImageActionScriptOutputJPanel_jAnon1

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
    name := "ImageActionScriptOutputJPanel_jAnon1",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$1",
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

end jclass_ImageActionScriptOutputJPanel_jAnon1


namespace jclass_ImageActionScriptOutputJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "displayJCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputJPanel_jAnon2",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$2",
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

end jclass_ImageActionScriptOutputJPanel_jAnon2


namespace jclass_ImageActionScriptOutputJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    JR.setField this "strings" (<- JR.arrayOf "L" #[(JV.str "Item 1"), (JV.str "Item 2"), (JV.str "Item 3"), (JV.str "Item 4"), (JV.str "Item 5")])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.alen (<- JR.getField this "strings")))


def m_getElementAt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_i : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.aget (<- JR.getField this "strings") l_i)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "AbstractListModel" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputJPanel_jAnon3",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$3",
    super := "AbstractListModel",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("strings", JV.null)],
    statics := #[],
    methods := #[
        ("getSize_0", #[], false, m_getSize_0), 
        ("getElementAt_1", #["int"], false, m_getElementAt_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageActionScriptOutputJPanel_jAnon3


namespace jclass_ImageActionScriptOutputJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "capturedImageActionJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageActionScriptOutputJPanel_jAnon4",
    javaName := "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel$4",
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

end jclass_ImageActionScriptOutputJPanel_jAnon4


