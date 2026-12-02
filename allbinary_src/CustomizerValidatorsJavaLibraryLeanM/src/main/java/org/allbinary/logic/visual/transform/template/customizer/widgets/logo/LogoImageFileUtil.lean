-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogoImageFileUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_saveFiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileItem : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.getField this "fileName") JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "Image File Name Was Null")])
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "directory") "create_1" #[(<- JR.getField this "imageFileAbPath")])) then
        throw (<- JR.new "Exception" #[(JV.str "Unable to save file to non creatable directory")])
    let mut l_originalImageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat (<- JR.call (<- JR.getField this "imageFileAbPath") "toString_0" #[]) (<- JR.getField this "fileName"))])
    let _ := (<- JR.call l_originalImageFile "createNewFile_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "write_2" #[(<- JR.new "ByteArrayInputStream" #[(<- JR.call l_fileItem "get_0" #[])]), l_originalImageFile])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageAbPath : JV := (JR.arg jargs 0)
    let mut l_imageFile : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "fileName" l_imageFile
    JR.setField this "imageFileAbPath" l_imageAbPath
    pure this

initialize JR.registerClass {
    name := "LogoImageFileUtil",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("directory", JV.null), ("fileName", JV.null), ("imageFileAbPath", JV.null)],
    statics := #[],
    methods := #[
        ("saveFiles_1", #["FileItem"], false, m_saveFiles_1), 
        ("jinit_2", #["AbPath", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogoImageFileUtil


