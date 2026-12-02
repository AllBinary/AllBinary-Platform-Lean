-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MirrorSpriteImageJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageStrings" (<- JR.callStatic "ImageStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "MirrorSpriteImageJPanel_jAnon1" this #[] #[]) "start_0" #[])
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "jLayeredPane1" (<- JR.new "JLayeredPane" #[])
    JR.setField this "jPanel1" (<- JR.newWith "MirrorSpriteImageJPanel_jAnon2" this #[] #[])
    JR.setField this "jPanel2" (<- JR.new "JPanel" #[])
    JR.setField this "imageHeightIsFrameSizeJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "horizontalJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "verticleJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "writeOverOriginalJCheckBox" (<- JR.new "JCheckBox" #[])
    JR.setField this "generateJButton" (<- JR.new "JButton" #[])
    JR.setField this "jPanel3" (<- JR.new "JPanel" #[])
    JR.setField this "jLabel2" (<- JR.new "JLabel" #[])
    let mut l_jPanel1Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel1")])
    let _ := (<- JR.call (<- JR.getField this "jPanel1") "setLayout_1" #[l_jPanel1Layout])
    let _ := (<- JR.call l_jPanel1Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_3" #[(JV.int 0), (JV.int 507), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call l_jPanel1Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel1Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_3" #[(JV.int 0), (JV.int 230), (<- JR.getStatic "Short" "MAX_VALUE")])])
    let _ := (<- JR.call (<- JR.getField this "imageHeightIsFrameSizeJCheckBox") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "imageHeightIsFrameSizeJCheckBox") "setText_1" #[(JV.str "Image Height Is Frame Size")])
    let _ := (<- JR.call (<- JR.getField this "imageHeightIsFrameSizeJCheckBox") "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "imageHeightIsFrameSizeJCheckBox") "addActionListener_1" #[(<- JR.newWith "MirrorSpriteImageJPanel_jAnon3" this #[] #[])])
    let _ := (<- JR.call (<- JR.getField this "horizontalJCheckBox") "setSelected_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "horizontalJCheckBox") "setText_1" #[(JV.str "Horizontal")])
    let _ := (<- JR.call (<- JR.getField this "horizontalJCheckBox") "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "verticleJCheckBox") "setText_1" #[(JV.str "Verticle")])
    let _ := (<- JR.call (<- JR.getField this "verticleJCheckBox") "setEnabled_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "writeOverOriginalJCheckBox") "setText_1" #[(JV.str "Write Over Original")])
    let _ := (<- JR.call (<- JR.getField this "generateJButton") "setText_1" #[(JV.str "Generate")])
    let _ := (<- JR.call (<- JR.getField this "generateJButton") "addActionListener_1" #[(<- JR.newWith "MirrorSpriteImageJPanel_jAnon4" this #[] #[])])
    let mut l_jPanel2Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel2")])
    let _ := (<- JR.call (<- JR.getField this "jPanel2") "setLayout_1" #[l_jPanel2Layout])
    let _ := (<- JR.call l_jPanel2Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createSequentialGroup_0" #[]) "addContainerGap_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_1" #[(<- JR.getField this "verticleJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "UNRELATED")]) "add_1" #[(<- JR.getField this "horizontalJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.getField this "imageHeightIsFrameSizeJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.getField this "writeOverOriginalJCheckBox")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_1" #[(<- JR.getField this "generateJButton")])])])
    let _ := (<- JR.call l_jPanel2Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_jPanel2Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "BASELINE")]) "add_4" #[(<- JR.getField this "imageHeightIsFrameSizeJCheckBox"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_1" #[(<- JR.getField this "horizontalJCheckBox")]) "add_1" #[(<- JR.getField this "verticleJCheckBox")]) "add_1" #[(<- JR.getField this "writeOverOriginalJCheckBox")]) "add_4" #[(<- JR.getField this "generateJButton"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (JV.int 25), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")])]) "addContainerGap_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "jLabel2") "setText_1" #[(JV.str "Results:")])
    let mut l_jPanel3Layout : JV := (<- JR.new "GroupLayout" #[(<- JR.getField this "jPanel3")])
    let _ := (<- JR.call (<- JR.getField this "jPanel3") "setLayout_1" #[l_jPanel3Layout])
    let _ := (<- JR.call l_jPanel3Layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_jPanel3Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_jPanel3Layout "createSequentialGroup_0" #[]) "add_1" #[(<- JR.getField this "jLabel2")]) "addContainerGap_2" #[(JV.int 448), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_jPanel3Layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_jPanel3Layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.getField this "jLabel2")])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "MirrorSpriteImageJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "TRAILING"), (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "add_4" #[(<- JR.getField this "jPanel3"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "addContainerGap_0" #[])]) "add_4" #[(<- JR.getField this "jPanel1"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "add_4" #[(<- JR.getField this "jPanel2"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "addContainerGap_2" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "LEADING")]) "add_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "add_4" #[(<- JR.getField this "jPanel2"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (JV.int 25), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_4" #[(<- JR.getField this "jPanel3"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "PREFERRED_SIZE")]) "addPreferredGap_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "LayoutStyle") "RELATED")]) "add_4" #[(<- JR.getField this "jPanel1"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getStatic "org" "jdesktop") "layout") "GroupLayout") "DEFAULT_SIZE"), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def m_generateJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "process_0" #[])
    pure JV.null


def m_imageHeightIsFrameSizeJCheckBoxActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    pure JV.null


def m_getImageProcessorInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageProcessorInput")


def m_setImageProcessorInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "JPanel" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Starting"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "initComponents_0" #[])
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure this

initialize JR.registerClass {
    name := "MirrorSpriteImageJPanel",
    javaName := "org.allbinary.image.gui.MirrorSpriteImageJPanel",
    super := "JPanel",
    interfaces := #["ImageProcessorInputCompositeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageStrings", JV.null), ("imageProcessorInput", JV.null), ("result", JV.null), ("generateJButton", JV.null), ("horizontalJCheckBox", JV.null), ("imageHeightIsFrameSizeJCheckBox", JV.null), ("jLabel2", JV.null), ("jLayeredPane1", JV.null), ("jPanel1", JV.null), ("jPanel2", JV.null), ("jPanel3", JV.null), ("verticleJCheckBox", JV.null), ("writeOverOriginalJCheckBox", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("generateJButtonActionPerformed_1", #["ActionEvent"], false, m_generateJButtonActionPerformed_1), 
        ("imageHeightIsFrameSizeJCheckBoxActionPerformed_1", #["ActionEvent"], false, m_imageHeightIsFrameSizeJCheckBoxActionPerformed_1), 
        ("getImageProcessorInput_0", #[], false, m_getImageProcessorInput_0), 
        ("setImageProcessorInput_1", #["ImageProcessorInput"], false, m_setImageProcessorInput_1), 
        ("jinit_1", #["ImageProcessorInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MirrorSpriteImageJPanel


namespace jclass_MirrorSpriteImageJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_generatedBufferedImageArray : JV := JV.null
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_bufferedImageArray : JV := (<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImageArray))) then break
                l_generatedBufferedImageArray := (<- JR.call (<- JR.callStatic "MirrorImageUtil" "getInstance_0" #[]) "getImages_3" #[(<- JR.aget l_bufferedImageArray l_index), (<- JR.call (<- JR.getField (<- JR.outer this 1) "verticleJCheckBox") "isSelected_0" #[]), (<- JR.call (<- JR.getField (<- JR.outer this 1) "horizontalJCheckBox") "isSelected_0" #[])])
                JR.setField (<- JR.outer this 1) "result" (<- JR.call (<- JR.callStatic "BufferedImageUtil2" "getInstance_0" #[]) "createSpriteImage_1" #[l_generatedBufferedImageArray])
                let _ := (<- JR.call (<- JR.call (<- JR.outer this 1) "getParent_0" #[]) "repaint_0" #[])
                let mut l_file : JV := (<- JR.aget (<- JR.call l_imageProcessorInput "getFiles_0" #[]) l_index)
                if JR.truth (JR.not (<- JR.call (<- JR.getField (<- JR.outer this 1) "writeOverOriginalJCheckBox") "isSelected_0" #[])) then
                    let mut l_filePath : JV := (<- JR.call l_file "getAbsolutePath_0" #[])
                    let mut l_extensionIndex : JV := (JR.asI (<- JR.call l_filePath "indexOf_1" #[(<- JR.getField (<- JR.getField (<- JR.outer this 1) "imageStrings") "PNG_EXTENSION")]))
                    l_filePath := (<- JR.concat (<- JR.concat (<- JR.call l_filePath "substring_2" #[(JV.int 0), l_extensionIndex]) (JV.str "_mirror")) (<- JR.getField (<- JR.getField (<- JR.outer this 1) "imageStrings") "PNG_EXTENSION"))
                    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (JV.str "Renamed File: ") l_filePath), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN")])
                    l_file := (<- JR.new "File" #[l_filePath])
                    pure ()
                let mut l_isWritten : JV := (<- JR.callStatic "ImageIO" "write_3" #[(<- JR.getField (<- JR.outer this 1) "result"), (<- JR.getField (<- JR.getField (<- JR.outer this 1) "imageStrings") "PNG"), l_file])
                let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "File: ") l_file) (JV.str " Wrote: ")) l_isWritten), this, (<- JR.getField (<- JR.getField (<- JR.outer this 1) "commonStrings") "RUN")])
                l_index := (JR.inc l_index)
                pure ()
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
    name := "MirrorSpriteImageJPanel_jAnon1",
    javaName := "org.allbinary.image.gui.MirrorSpriteImageJPanel$1",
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

end jclass_MirrorSpriteImageJPanel_jAnon1


namespace jclass_MirrorSpriteImageJPanel_jAnon2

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
    name := "MirrorSpriteImageJPanel_jAnon2",
    javaName := "org.allbinary.image.gui.MirrorSpriteImageJPanel$2",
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

end jclass_MirrorSpriteImageJPanel_jAnon2


namespace jclass_MirrorSpriteImageJPanel_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_actionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.outer this 1) "imageHeightIsFrameSizeJCheckBoxActionPerformed_1" #[l_evt])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActionListener" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MirrorSpriteImageJPanel_jAnon3",
    javaName := "org.allbinary.image.gui.MirrorSpriteImageJPanel$3",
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

end jclass_MirrorSpriteImageJPanel_jAnon3


namespace jclass_MirrorSpriteImageJPanel_jAnon4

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
    name := "MirrorSpriteImageJPanel_jAnon4",
    javaName := "org.allbinary.image.gui.MirrorSpriteImageJPanel$4",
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

end jclass_MirrorSpriteImageJPanel_jAnon4


