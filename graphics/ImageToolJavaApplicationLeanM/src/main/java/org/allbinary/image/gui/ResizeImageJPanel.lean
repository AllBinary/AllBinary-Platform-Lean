-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ResizeImageJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "ResizeImageJPanel_jAnon1" this #[] #[]) "start_0" #[])
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "ResizeImageJPanel_jAnon2" this #[] #[]) "start_0" #[])
    pure JV.null


def m_updateFor16Above_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "ResizeImageJPanel_jAnon3" this #[] #[]) "start_0" #[])
    pure JV.null


def m_updateFor16Below_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "ResizeImageJPanel_jAnon4" this #[] #[]) "start_0" #[])
    pure JV.null


def m_getImageProcessorInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageProcessorInput")


def m_setImageProcessorInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jLabel1" (<- JR.new "JLabel" #[])
    JR.setField this "jComboBox1" (<- JR.new "JComboBox" #[])
    JR.setField this "aboveJButton" (<- JR.new "JButton" #[])
    JR.setField this "jTextField1" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel3" (<- JR.new "JLabel" #[])
    JR.setField this "jTextField2" (<- JR.new "JTextField" #[])
    JR.setField this "updateJButton" (<- JR.new "JButton" #[])
    JR.setField this "floatPercentJTextField" (<- JR.new "JTextField" #[])
    JR.setField this "adjustFor16AboveJButton" (<- JR.new "JButton" #[])
    JR.setField this "adjustFor16BelowJButton" (<- JR.new "JButton" #[])
    let _ := (<- JR.call (<- JR.getField this "jLabel1") "setText_1" #[(JV.str "Percent:")])
    let _ := (<- JR.call (<- JR.getField this "jComboBox1") "setModel_1" #[(<- JR.new "DefaultComboBoxModel" #[(<- JR.arrayOf "L" #[(JV.str "Item 1"), (JV.str "Item 2"), (JV.str "Item 3"), (JV.str "Item 4")])])])
    let _ := (<- JR.call (<- JR.getField this "aboveJButton") "setText_1" #[(JV.str "Process")])
    let _ := (<- JR.call (<- JR.getField this "aboveJButton") "addActionListener_1" #[(<- JR.newWith "ResizeImageJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Width:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel3") "setText_1" #[(JV.str "Height:")])
    let _ := (<- JR.call (<- JR.getField this "updateJButton") "setText_1" #[(JV.str "Update")])
    let _ := (<- JR.call (<- JR.getField this "updateJButton") "addActionListener_1" #[(<- JR.newWith "ResizeImageJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "floatPercentJTextField") "setText_1" #[(JV.str "-1.000000")])
    let _ := (<- JR.call (<- JR.getField this "floatPercentJTextField") "setMinimumSize_1" #[(<- JR.new "Dimension" #[(JV.int 120), (JV.int 22)])])
    let _ := (<- JR.call (<- JR.getField this "adjustFor16AboveJButton") "setText_1" #[(JV.str "Adjust for 16 Above")])
    let _ := (<- JR.call (<- JR.getField this "adjustFor16AboveJButton") "addActionListener_1" #[(<- JR.newWith "ResizeImageJPanel_jAnon7" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "adjustFor16BelowJButton") "setText_1" #[(JV.str "Adjust for 16 Below")])
    let _ := (<- JR.call (<- JR.getField this "adjustFor16BelowJButton") "addActionListener_1" #[(<- JR.newWith "ResizeImageJPanel_jAnon8" this #[] #[])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "ResizeImageJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_1" #[(<- JR.getField this "jLabel3")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING"), (JV.bool false)]) "addComponent_4" #[(<- JR.getField this "jComboBox1"), (JV.int 0), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addComponent_1" #[(<- JR.getField this "jTextField1")]) "addComponent_1" #[(<- JR.getField this "jTextField2")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "UNRELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_4" #[(<- JR.getField this "floatPercentJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "adjustFor16AboveJButton")]) "addComponent_1" #[(<- JR.getField this "adjustFor16BelowJButton")])]) "addContainerGap_2" #[(<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "updateJButton")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "aboveJButton")]) "addGap_3" #[(JV.int 0), (JV.int 250), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel1")]) "addComponent_4" #[(<- JR.getField this "jComboBox1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_4" #[(<- JR.getField this "floatPercentJTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_4" #[(<- JR.getField this "jTextField1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel2")]) "addComponent_1" #[(<- JR.getField this "adjustFor16AboveJButton")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel3")]) "addComponent_4" #[(<- JR.getField this "jTextField2"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "adjustFor16BelowJButton")])]) "addGap_3" #[(JV.int 18), (JV.int 18), (JV.int 18)]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "aboveJButton")]) "addComponent_1" #[(<- JR.getField this "updateJButton")])]) "addContainerGap_2" #[(JV.int 175), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def m_aboveJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "process_0" #[])
    pure JV.null


def m_updateJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "update_0" #[])
    pure JV.null


def m_adjustFor16AboveJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateFor16Above_0" #[])
    pure JV.null


def m_adjustFor16BelowJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "updateFor16Below_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    let mut l_numberStringArray : JV := (<- JR.newArray "L" 1 #[(JV.int 101)])
    JR.aset l_numberStringArray (JV.int 0) (<- JR.callStatic "Integer" "toString_1" #[(JV.int (-1))])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index (JV.int 100))) then break
            JR.aset l_numberStringArray l_index (<- JR.callStatic "Integer" "toString_1" #[l_index])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "jComboBox1") "setModel_1" #[(<- JR.new "DefaultComboBoxModel" #[l_numberStringArray])])
    let mut l_araster : JV := (<- JR.call (<- JR.aget (<- JR.call (<- JR.getField this "imageProcessorInput") "getBufferedImageArray_0" #[]) (JV.int 0)) "getAlphaRaster_0" #[])
    if JR.truth (<- JR.eq l_araster JV.null) then
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "there is no Alpha channel!!!!!!!!!")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "Alpha channel found !")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel",
    super := "JPanel",
    interfaces := #["ImageProcessorInputCompositeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageProcessorInput", JV.null), ("aboveJButton", JV.null), ("adjustFor16AboveJButton", JV.null), ("adjustFor16BelowJButton", JV.null), ("floatPercentJTextField", JV.null), ("jComboBox1", JV.null), ("jLabel1", JV.null), ("jLabel2", JV.null), ("jLabel3", JV.null), ("jTextField1", JV.null), ("jTextField2", JV.null), ("updateJButton", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("update_0", #[], false, m_update_0), 
        ("updateFor16Above_0", #[], false, m_updateFor16Above_0), 
        ("updateFor16Below_0", #[], false, m_updateFor16Below_0), 
        ("getImageProcessorInput_0", #[], false, m_getImageProcessorInput_0), 
        ("setImageProcessorInput_1", #["ImageProcessorInput"], false, m_setImageProcessorInput_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("aboveJButtonActionPerformed_1", #["ActionEvent"], false, m_aboveJButtonActionPerformed_1), 
        ("updateJButtonActionPerformed_1", #["ActionEvent"], false, m_updateJButtonActionPerformed_1), 
        ("adjustFor16AboveJButtonActionPerformed_1", #["ActionEvent"], false, m_adjustFor16AboveJButtonActionPerformed_1), 
        ("adjustFor16BelowJButtonActionPerformed_1", #["ActionEvent"], false, m_adjustFor16BelowJButtonActionPerformed_1), 
        ("jinit_1", #["ImageProcessorInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResizeImageJPanel


namespace jclass_ResizeImageJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
        let mut l_percent : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "jComboBox1") "getSelectedItem_0" #[])])
        let mut l_percentAsFloat : JV := (<- JR.callStatic "Float" "parseFloat_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "floatPercentJTextField") "getText_0" #[])])
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_files : JV := (<- JR.call l_imageProcessorInput "getFiles_0" #[])
        let mut l_generatedBufferedImageArray : JV := JV.null
        if JR.truth (<- JR.ne (<- JR.call l_percentAsFloat "intValue_0" #[]) (JV.int (-1))) then
            l_generatedBufferedImageArray := (<- JR.call l_imageUtil "createBufferedImage2_3" #[(<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[]), l_percentAsFloat, (JV.bool true)])
            pure ()
        else
            if JR.truth (<- JR.ne (<- JR.call l_percent "intValue_0" #[]) (JV.int (-1))) then
                l_generatedBufferedImageArray := (<- JR.call l_imageUtil "createBufferedImageForResize_3" #[(<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[]), l_percent, (JV.bool true)])
                pure ()
            else
                let mut l_width : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField1") "getText_0" #[])])
                let mut l_height : JV := (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField2") "getText_0" #[])])
                l_generatedBufferedImageArray := (<- JR.call l_imageUtil "createBufferedImage3_4" #[(<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[]), l_width, l_height, (JV.bool true)])
                pure ()
        let mut l_araster : JV := (<- JR.call (<- JR.aget l_generatedBufferedImageArray (JV.int 0)) "getAlphaRaster_0" #[])
        if JR.truth (<- JR.eq l_araster JV.null) then
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "No Alpha Channel In Result")])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "Found Alpha Channel In Result")])
            pure ()
        let mut l_imagePersistanceUtil : JV := (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_generatedBufferedImageArray))) then break
                let _ := (<- JR.call l_imagePersistanceUtil "saveWithBatik_2" #[(<- JR.callStatic "FileWrapperUtil" "wrapFile_1" #[(<- JR.aget l_files l_index)]), (<- JR.aget l_generatedBufferedImageArray l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.outer this 1) "getParent_0" #[]) "repaint_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Thread" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon1",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$1",
    super := "Thread",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResizeImageJPanel_jAnon1


namespace jclass_ResizeImageJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])))
        let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
        let mut l_bufferedImage : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_bufferedImage := (<- JR.aget l_bufferedImageArray (JV.int 0))
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField1") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_bufferedImage "getWidth_0" #[])])])
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField2") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_bufferedImage "getHeight_0" #[])])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.outer this 1) "getParent_0" #[]) "repaint_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Thread" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon2",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$2",
    super := "Thread",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResizeImageJPanel_jAnon2


namespace jclass_ResizeImageJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])))
        let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
        let mut l_bufferedImage : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_bufferedImage := (<- JR.aget l_bufferedImageArray (JV.int 0))
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField1") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.mul (<- JR.div (<- JR.call l_bufferedImage "getWidth_0" #[]) (JV.int 16)) (JV.int 16))])])
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField2") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.mul (<- JR.div (<- JR.call l_bufferedImage "getHeight_0" #[]) (JV.int 16)) (JV.int 16))])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.outer this 1) "getParent_0" #[]) "repaint_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Thread" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon3",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$3",
    super := "Thread",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResizeImageJPanel_jAnon3


namespace jclass_ResizeImageJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])))
        let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
        let mut l_bufferedImage : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_bufferedImage := (<- JR.aget l_bufferedImageArray (JV.int 0))
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField1") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.mul ((<- JR.add ((<- JR.div (<- JR.call l_bufferedImage "getWidth_0" #[]) (JV.int 16))) (JV.int 1))) (JV.int 16))])])
                let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "jTextField2") "setText_1" #[(<- JR.callStatic "Integer" "toString_1" #[(<- JR.mul ((<- JR.add ((<- JR.div (<- JR.call l_bufferedImage "getHeight_0" #[]) (JV.int 16))) (JV.int 1))) (JV.int 16))])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.call (<- JR.outer this 1) "getParent_0" #[]) "repaint_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Thread" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon4",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$4",
    super := "Thread",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResizeImageJPanel_jAnon4


namespace jclass_ResizeImageJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "aboveJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon5",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$5",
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

end jclass_ResizeImageJPanel_jAnon5


namespace jclass_ResizeImageJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "updateJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon6",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$6",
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

end jclass_ResizeImageJPanel_jAnon6


namespace jclass_ResizeImageJPanel_jAnon7

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "adjustFor16AboveJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon7",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$7",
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

end jclass_ResizeImageJPanel_jAnon7


namespace jclass_ResizeImageJPanel_jAnon8

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "adjustFor16BelowJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResizeImageJPanel_jAnon8",
    javaName := "org.allbinary.image.gui.ResizeImageJPanel$8",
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

end jclass_ResizeImageJPanel_jAnon8


