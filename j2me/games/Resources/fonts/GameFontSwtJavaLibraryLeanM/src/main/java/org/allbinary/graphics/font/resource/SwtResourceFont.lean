-- Generated Code Do Not Modify
-- package org.allbinary.graphics.font.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SwtResourceFont

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "INSTALL" (JV.str "install")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SwtResourceFont" "instance" (<- JR.new "SwtResourceFont" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SwtResourceFont" "instance")


def m_install_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_resource : JV := (JR.arg jargs 1)
    try
        let mut l_path : JV := (<- JR.call (<- JR.call this "getFile_1" #[l_resource]) "getPath_0" #[])
        let mut l_loaded : JV := (<- JR.arrayOf "Z" #[(JV.bool false)])
        let _ := (<- JR.callStatic "SwtDeviceComponent" "syncExec_1" #[(<- JR.newWith "SwtResourceFont_jAnon1" this #[("jc_loaded", l_loaded), ("jc_path", l_path)] #[])])
        if JR.truth (JR.not (<- JR.aget l_loaded (JV.int 0))) then
            throw (<- JR.new "Exception" #[l_path])
        let _ := (<- JR.callStatic "SwtFontManager" "setFaceName_1" #[l_name])
        let _ := (<- JR.call (<- JR.callStatic "MyFontProcessor" "getInstance_0" #[]) "setFontLoaded_1" #[(JV.bool true)])
        let _ := (<- JR.call ((<- JR.call (<- JR.callStatic "DeviceFactory" "getDevice_0" #[]) "getFontManager_0" #[])) "init_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "EXCEPTION"), this, (<- JR.getField this "INSTALL"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_getFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[])
    let mut l_inputStream : JV := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceAsStream_1" #[l_resource])
    try
        let mut l_buffer : JV := (<- JR.newArray "B" 1 #[(JV.int 8192)])
        let mut l_size : JV := (JR.asI (<- JR.call l_inputStream "read_1" #[l_buffer]))
        repeat
            if !(JR.truth (<- JR.gt l_size (JV.int 0))) then break
            let _ := (<- JR.call l_outputStream "write_3" #[l_buffer, (JV.int 0), l_size])
            l_size := (JR.asI (<- JR.call l_inputStream "read_1" #[l_buffer]))
            pure ()
        pure ()
    finally
        let _ := (<- JR.call l_inputStream "close_0" #[])
        pure ()
    let mut l_fontAsBytes : JV := (<- JR.call l_outputStream "toByteArray_0" #[])
    let mut l_file : JV := (<- JR.new "File" #[(<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.io.tmpdir")]), (<- JR.concat (<- JR.concat (JV.str "allbinary_") (<- JR.call l_resource "substring_1" #[(JV.int 1)])) (JV.str ".ttf"))])
    if JR.truth (<- JR.ne (<- JR.call l_file "length_0" #[]) (<- JR.alen l_fontAsBytes)) then
        let mut l_fileOutputStream : JV := (<- JR.new "FileOutputStream" #[l_file])
        try
            let _ := (<- JR.call l_fileOutputStream "write_1" #[l_fontAsBytes])
            pure ()
        finally
            let _ := (<- JR.call l_fileOutputStream "close_0" #[])
            pure ()
        pure ()
    return l_file


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SwtResourceFont",
    javaName := "org.allbinary.graphics.font.resource.SwtResourceFont",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("INSTALL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("install_2", #["String", "String"], false, m_install_2), 
        ("getFile_1", #["String"], false, m_getFile_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SwtResourceFont


namespace jclass_SwtResourceFont_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.aset (<- JR.getField this "jc_loaded") (JV.int 0) (<- JR.call (<- JR.callStatic "EclipseDisplay" "getCurrent_0" #[]) "loadFont_1" #[(<- JR.getField this "jc_path")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Runnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SwtResourceFont_jAnon1",
    javaName := "org.allbinary.graphics.font.resource.SwtResourceFont$1",
    super := "Runnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_loaded", JV.null), ("jc_path", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SwtResourceFont_jAnon1


