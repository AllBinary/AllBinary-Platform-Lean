-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CanvasImageJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "imageStrings" (<- JR.callStatic "ImageStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "CanvasImageJPanel_jAnon1" this #[] #[]) "start_0" #[])
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "writeOverOriginalJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "jPanel1" (<- JR.newWith "CanvasImageJPanel_jAnon2" this #[] #[])
    JR.setField this "generateJButton" (<- JR.new "JButton" #[])
    JR.setField this "jLabel4" (<- JR.new "JLabel" #[])
    JR.setField this "jPanel2" (<- JR.new "JPanel" #[])
    JR.setField this "jLabel5" (<- JR.new "JLabel" #[])
    JR.setField this "widthReductionTextField" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel6" (<- JR.new "JLabel" #[])
    JR.setField this "heightReductionTextField" (<- JR.new "JTextField" #[])
    JR.setField this "widthReductionTextField1" (<- JR.new "JTextField" #[])
    JR.setField this "jLabel7" (<- JR.new "JLabel" #[])
    JR.setField this "jLabel8" (<- JR.new "JLabel" #[])
    JR.setField this "heightReductionTextField1" (<- JR.new "JTextField" #[])
    let _ := (<- JR.call (<- JR.getField this "writeOverOriginalJCheckBox") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "writeOverOriginalJCheckBox") "setText_1" #[(JV.str "Write Over Original")])
    let _ := (<- JR.call (<- JR.getField this "writeOverOriginalJCheckBox") "addActionListener_1" #[(<- JR.newWith "CanvasImageJPanel_jAnon3" this #[] #[])])
    let mut l_jPanel1Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[l_jPanel1Layout])
    let _ := (<- JR.call l_jPanel1Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 0), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_jPanel1Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGap_3" #[(JV.int 0), (JV.int 196), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "generateJButton") "setText_1" #[(JV.str "Generate")])
    let _ := (<- JR.call (<- JR.getField this "generateJButton") "addActionListener_1" #[(<- JR.newWith "CanvasImageJPanel_jAnon4" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel4") "setText_1" #[(JV.str "Results:")])
    let _ := (<- JR.call (<- JR.getField this "jLabel5") "setText_1" #[(JV.str "Right:")])
    let _ := (<- JR.call (<- JR.getField this "widthReductionTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "widthReductionTextField") "addActionListener_1" #[(<- JR.newWith "CanvasImageJPanel_jAnon5" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel6") "setText_1" #[(JV.str "Bottom")])
    let _ := (<- JR.call (<- JR.getField this "heightReductionTextField") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "widthReductionTextField1") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let _ := (<- JR.call (<- JR.getField this "widthReductionTextField1") "addActionListener_1" #[(<- JR.newWith "CanvasImageJPanel_jAnon6" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "jLabel7") "setText_1" #[(JV.str "Top")])
    let _ := (<- JR.call (<- JR.getField this "jLabel8") "setText_1" #[(JV.str "Left:")])
    let _ := (<- JR.call (<- JR.getField this "heightReductionTextField1") "setText_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
    let mut l_jPanel2Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel2")])
    let _ := (<- JR.call (<- JR.getField this "jPanel2") "setLayout_1" #[l_jPanel2Layout])
    let _ := (<- JR.call l_jPanel2Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "jLabel8")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "widthReductionTextField1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 41), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "widthReductionTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 41), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel7")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "heightReductionTextField1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 46), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "heightReductionTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 46), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addContainerGap_2" #[(JV.int 140), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_jPanel2Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_2" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createSequentialGroup_0" #[]) "addGap_3" #[(JV.int 0), (JV.int 16), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel6")]) "addComponent_4" #[(<- JR.getField this "heightReductionTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel8")]) "addComponent_4" #[(<- JR.getField this "widthReductionTextField1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 22), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addComponent_1" #[(<- JR.getField this "jLabel7")]) "addComponent_4" #[(<- JR.getField this "heightReductionTextField1"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "BASELINE")]) "addComponent_1" #[(<- JR.getField this "jLabel5")]) "addComponent_4" #[(<- JR.getField this "widthReductionTextField"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (JV.int 22), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")])])])])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "CanvasImageJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "jPanel2"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addGap_3" #[(JV.int 78), (JV.int 78), (JV.int 78)])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "writeOverOriginalJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "generateJButton")])])]) "addGap_3" #[(JV.int 0), (JV.int 0), (<- JR.getStatic "Short" "MAX_VALUE")])])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_4" #[(<- JR.getField this "jPanel2"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addComponent_1" #[(<- JR.getField this "generateJButton")]) "addComponent_1" #[(<- JR.getField this "writeOverOriginalJCheckBox")])]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_1" #[(<- JR.getField this "jLabel4")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getStatic "LayoutStyle" "ComponentPlacement") "RELATED")]) "addComponent_4" #[(<- JR.getField this "jPanel1"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "GroupLayout" "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def m_writeOverOriginalJCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_generateJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "process_0" #[])
    pure JV.null


def m_widthReductionTextFieldActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_widthReductionTextField1ActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_getImageProcessorInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageProcessorInput")


def m_setImageProcessorInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure JV.null


def m_visit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_generatedBufferedImage : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "VISIT"), this, (<- JR.getField (<- JR.getField this "commonStrings") "VISIT")])
    JR.setField this "result" l_generatedBufferedImage
    let _ := (<- JR.call (<- JR.callInherited this "CanvasImageJPanel" "getParent_0" #[]) "repaint_0" #[])
    let mut l_file : JV := (<- JR.aget (<- JR.call (<- JR.getField this "imageProcessorInput") "getFiles_0" #[]) l_index)
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "writeOverOriginalJCheckBox") "isSelected_0" #[])) then
        let mut l_filePath : JV := (<- JR.call l_file "getAbsolutePath_0" #[])
        let mut l_extensionIndex : JV := (JR.asI (<- JR.call l_filePath "indexOf_1" #[(<- JR.getField (<- JR.getField this "imageStrings") "PNG_EXTENSION")]))
        l_filePath := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call l_filePath "substring_2" #[(JV.int 0), l_extensionIndex])]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")]) "append_1" #[l_name]) "append_1" #[(<- JR.getField (<- JR.getField this "imageStrings") "PNG_EXTENSION")]) "toString_0" #[])
        l_file := (<- JR.new "File" #[l_filePath])
        pure ()
    let mut l_isWritten : JV := (<- JR.callStatic "ImageIO" "write_3" #[(<- JR.getField this "result"), (<- JR.getField (<- JR.getField this "imageStrings") "PNG"), l_file])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "File: ")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_file])]) "append_1" #[(JV.str " Wrote: ")]) "appendboolean_1" #[l_isWritten]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel",
    super := "JPanel",
    interfaces := #["ImageProcessedVisitor"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonSeps", JV.null), ("imageStrings", JV.null), ("imageProcessorInput", JV.null), ("result", JV.null), ("generateJButton", JV.null), ("heightReductionTextField", JV.null), ("heightReductionTextField1", JV.null), ("jLabel4", JV.null), ("jLabel5", JV.null), ("jLabel6", JV.null), ("jLabel7", JV.null), ("jLabel8", JV.null), ("jPanel1", JV.null), ("jPanel2", JV.null), ("widthReductionTextField", JV.null), ("widthReductionTextField1", JV.null), ("writeOverOriginalJCheckBox", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("writeOverOriginalJCheckBoxActionPerformed_1", #["ActionEvent"], false, m_writeOverOriginalJCheckBoxActionPerformed_1), 
        ("generateJButtonActionPerformed_1", #["ActionEvent"], false, m_generateJButtonActionPerformed_1), 
        ("widthReductionTextFieldActionPerformed_1", #["ActionEvent"], false, m_widthReductionTextFieldActionPerformed_1), 
        ("widthReductionTextField1ActionPerformed_1", #["ActionEvent"], false, m_widthReductionTextField1ActionPerformed_1), 
        ("getImageProcessorInput_0", #[], false, m_getImageProcessorInput_0), 
        ("setImageProcessorInput_1", #["ImageProcessorInput"], false, m_setImageProcessorInput_1), 
        ("visit_3", #["BufferedImage", "String", "int"], false, m_visit_3), 
        ("jinit_1", #["ImageProcessorInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasImageJPanel


namespace jclass_CanvasImageJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_canvasTrimUtil : JV := (<- JR.callStatic "CanvasTrimUtil" "getInstance_0" #[])
        let mut l_canvasExpandUtil : JV := (<- JR.callStatic "CanvasExpandUtil" "getInstance_0" #[])
        let mut l_leftReduction : JV := (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "widthReductionTextField1") "getText_0" #[])]))
        let mut l_topReduction : JV := (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "heightReductionTextField1") "getText_0" #[])]))
        let mut l_widthReduction : JV := (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "widthReductionTextField") "getText_0" #[])]))
        let mut l_heightReduction : JV := (JR.asI (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.call (<- JR.getField (<- JR.outer this 1) "heightReductionTextField") "getText_0" #[])]))
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.le l_leftReduction (JV.int 0)) (do pure (<- JR.le l_topReduction (JV.int 0)))) (do pure (<- JR.le l_widthReduction (JV.int 0)))) (do pure (<- JR.le l_heightReduction (JV.int 0)))) then
            let _ := (<- JR.call l_canvasTrimUtil "process_6" #[(<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[]), (JR.neg l_leftReduction), (JR.neg l_topReduction), (JR.neg l_widthReduction), (JR.neg l_heightReduction), (<- JR.outer this 1)])
            pure ()
        else
            let _ := (<- JR.call l_canvasExpandUtil "process_4" #[(<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[]), l_leftReduction, l_topReduction, (<- JR.outer this 1)])
            pure ()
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
    name := "CanvasImageJPanel_jAnon1",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$1",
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

end jclass_CanvasImageJPanel_jAnon1


namespace jclass_CanvasImageJPanel_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_paint_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne (<- JR.getField (<- JR.outer this 1) "result") JV.null) then
        let _ := (<- JR.call l_graphics "drawImage_6" #[(<- JR.getField (<- JR.outer this 1) "result"), (JV.int 0), (JV.int 0), (<- JR.call (<- JR.getField (<- JR.outer this 1) "result") "getWidth_1" #[JV.null]), (<- JR.call (<- JR.getField (<- JR.outer this 1) "result") "getHeight_1" #[JV.null]), JV.null])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "JPanel" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel_jAnon2",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$2",
    super := "JPanel",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("paint_1", #["Graphics"], false, m_paint_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CanvasImageJPanel_jAnon2


namespace jclass_CanvasImageJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "writeOverOriginalJCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel_jAnon3",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$3",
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

end jclass_CanvasImageJPanel_jAnon3


namespace jclass_CanvasImageJPanel_jAnon4

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "generateJButtonActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel_jAnon4",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$4",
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

end jclass_CanvasImageJPanel_jAnon4


namespace jclass_CanvasImageJPanel_jAnon5

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "widthReductionTextFieldActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel_jAnon5",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$5",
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

end jclass_CanvasImageJPanel_jAnon5


namespace jclass_CanvasImageJPanel_jAnon6

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "widthReductionTextField1ActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CanvasImageJPanel_jAnon6",
    javaName := "org.allbinary.image.gui.CanvasImageJPanel$6",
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

end jclass_CanvasImageJPanel_jAnon6


