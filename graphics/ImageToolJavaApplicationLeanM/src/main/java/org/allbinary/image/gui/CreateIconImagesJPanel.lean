-- Generated Code Do Not Modify
-- package org.allbinary.image.gui
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CreateIconImagesJPanel

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.newWith "CreateIconImagesJPanel_jAnon1" this #[] #[]) "start_0" #[])
    pure JV.null


def m_getImageProcessorInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageProcessorInput")


def m_setImageProcessorInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageProcessorInput : JV := (JR.arg jargs 0)
    JR.setField this "imageProcessorInput" l_imageProcessorInput
    pure JV.null


def m_initComponents_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "aboveJButton" (<- JR.new "JButton" #[])
    let _ := (<- JR.call (<- JR.getField this "aboveJButton") "setText_1" #[(JV.str "Process")])
    let _ := (<- JR.call (<- JR.getField this "aboveJButton") "addActionListener_1" #[(<- JR.newWith "CreateIconImagesJPanel_jAnon2" this #[] #[])])
    let mut l_layout : JV := (<- JR.new "GroupLayout" #[this])
    let _ := (<- JR.callInherited this "CreateIconImagesJPanel" "setLayout_1" #[l_layout])
    let _ := (<- JR.call l_layout "setHorizontalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addComponent_1" #[(<- JR.getField this "aboveJButton")]) "addGap_3" #[(JV.int 0), (JV.int 335), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    let _ := (<- JR.call l_layout "setVerticalGroup_1" #[(<- JR.call (<- JR.call l_layout "createParallelGroup_1" #[(<- JR.getField (<- JR.getStatic "GroupLayout" "Alignment") "LEADING")]) "addGroup_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call l_layout "createSequentialGroup_0" #[]) "addContainerGap_0" #[]) "addComponent_1" #[(<- JR.getField this "aboveJButton")]) "addContainerGap_2" #[(JV.int 286), (<- JR.getStatic "Short" "MAX_VALUE")])])])
    pure JV.null


def m_aboveJButtonActionPerformed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_evt : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "process_0" #[])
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
    let mut l_araster : JV := (<- JR.call (<- JR.aget (<- JR.call (<- JR.getField this "imageProcessorInput") "getBufferedImageArray_0" #[]) (JV.int 0)) "getAlphaRaster_0" #[])
    if JR.truth (<- JR.eq l_araster JV.null) then
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "there is no Alpha channel!!!!!!!!!")])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "Alpha channel found !")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "CreateIconImagesJPanel",
    javaName := "org.allbinary.image.gui.CreateIconImagesJPanel",
    super := "JPanel",
    interfaces := #["ImageProcessorInputCompositeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("imageProcessorInput", JV.null), ("aboveJButton", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("getImageProcessorInput_0", #[], false, m_getImageProcessorInput_0), 
        ("setImageProcessorInput_1", #["ImageProcessorInput"], false, m_setImageProcessorInput_1), 
        ("initComponents_0", #[], false, m_initComponents_0), 
        ("aboveJButtonActionPerformed_1", #["ActionEvent"], false, m_aboveJButtonActionPerformed_1), 
        ("jinit_1", #["ImageProcessorInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CreateIconImagesJPanel


namespace jclass_CreateIconImagesJPanel_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_imageUtil : JV := (<- JR.callStatic "ImageUtil" "getInstance_0" #[])
        let mut l_stringMaker : JV := (<- JR.new "StringMaker" #[])
        let mut l_imageProcessorInput : JV := (<- JR.call (<- JR.outer this 1) "getImageProcessorInput_0" #[])
        let mut l_files : JV := (<- JR.call l_imageProcessorInput "getFiles_0" #[])
        let mut l_iconWidthList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_iconHeightList : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_iconWidthList "add_1" #[(JV.int 864)])
        let _ := (<- JR.call l_iconHeightList "add_1" #[(JV.int 864)])
        let mut l_ANDROID : JV := (JV.str "android-icon-")
        let mut l_IOS : JV := (JV.str "ios-icon-")
        let mut l_size : JV := (JR.asI (<- JR.call l_iconWidthList "size_0" #[]))
        let mut l_width : JV := (JR.asI (JV.int 0))
        let mut l_height : JV := (JR.asI (JV.int 0))
        if true then
            let mut l_index2 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index2 l_size)) then break
                l_width := (JR.asI (<- JR.call ((<- JR.call l_iconWidthList "get_1" #[l_index2])) "intValue_0" #[]))
                l_height := (JR.asI (<- JR.call ((<- JR.call l_iconHeightList "get_1" #[l_index2])) "intValue_0" #[]))
                let mut l_generatedBufferedImageArray : JV := (<- JR.call l_imageUtil "createBufferedImage3_4" #[(<- JR.call l_imageProcessorInput "getBufferedImageArray_0" #[]), l_width, l_height, (JV.bool true)])
                let mut l_imagePersistanceUtil : JV := (<- JR.callStatic "ImagePersistanceUtil" "getInstance_0" #[])
                if true then
                    let mut l_index : JV := (JR.asI (JV.int 0))
                    repeat
                        if !(JR.truth (<- JR.lt l_index (<- JR.alen l_generatedBufferedImageArray))) then break
                        let mut l_filePath : JV := (<- JR.call (<- JR.aget l_files l_index) "getAbsolutePath_0" #[])
                        let mut l_endIndex : JV := (JR.asI (<- JR.call l_filePath "lastIndexOf_1" #[(JV.char 92)]))
                        let mut l_path : JV := (<- JR.call l_filePath "substring_2" #[(JV.int 0), (<- JR.add l_endIndex (JV.int 1))])
                        let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
                        let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[l_path]) "append_1" #[l_ANDROID]) "appendint_1" #[l_width]) "append_1" #[(<- JR.getField (<- JR.callStatic "CanvasStrings" "getInstance_0" #[]) "_PNG")])
                        let mut l_newFilePath : JV := (<- JR.call l_stringMaker "toString_0" #[])
                        let _ := (<- JR.call l_imagePersistanceUtil "saveWithBatik_2" #[(<- JR.callStatic "AbFile" "createAbFile_1" #[l_newFilePath]), (<- JR.aget l_generatedBufferedImageArray l_index)])
                        let _ := (<- JR.call l_stringMaker "delete_2" #[(JV.int 0), (<- JR.call l_stringMaker "length_0" #[])])
                        let _ := (<- JR.call (<- JR.call (<- JR.call (<- JR.call l_stringMaker "append_1" #[l_path]) "append_1" #[l_IOS]) "appendint_1" #[l_width]) "append_1" #[(<- JR.getField (<- JR.callStatic "CanvasStrings" "getInstance_0" #[]) "_PNG")])
                        l_newFilePath := (<- JR.call l_stringMaker "toString_0" #[])
                        let _ := (<- JR.call l_imagePersistanceUtil "saveWithBatik_2" #[(<- JR.callStatic "AbFile" "createAbFile_1" #[l_newFilePath]), (<- JR.aget l_generatedBufferedImageArray l_index)])
                        l_index := (JR.inc l_index)
                        pure ()
                    pure ()
                l_index2 := (JR.inc l_index2)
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
    name := "CreateIconImagesJPanel_jAnon1",
    javaName := "org.allbinary.image.gui.CreateIconImagesJPanel$1",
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

end jclass_CreateIconImagesJPanel_jAnon1


namespace jclass_CreateIconImagesJPanel_jAnon2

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
    name := "CreateIconImagesJPanel_jAnon2",
    javaName := "org.allbinary.image.gui.CreateIconImagesJPanel$2",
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

end jclass_CreateIconImagesJPanel_jAnon2


