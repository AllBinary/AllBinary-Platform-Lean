-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "FILE" (JV.str "OpenGLConfiguration.dat")
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "tsUtil" (<- JR.callStatic "TsUtil" "getInstance_0" #[])
    JR.setField this "opengl" (JV.bool false)
    JR.setField this "type" (<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL_AS_GAME_THREAD")
    JR.setField this "imageColor" (<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "IMAGE_COLOR_DEPTH_4444")
    JR.setField this "color" (<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "IMAGE_COLOR_DEPTH_4444")
    JR.setField this "versionSelector" (<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL_AUTO_SELECT")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLConfiguration" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "OpenGLConfiguration" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "OpenGLConfiguration" "instance" (<- JR.new "OpenGLConfiguration" #[])
        pure ()
    return (<- JR.getStatic "OpenGLConfiguration" "instance")


def m_read_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    let mut l_fileInputStreamFactory : JV := (<- JR.callStatic "FileStreamFactory" "getInstance_0" #[])
    let mut l_fileInputStream : JV := (<- JR.call l_fileInputStreamFactory "getFileInputStreamInstance_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField this "FILE")])
    let mut l_dataInputStream : JV := (<- JR.new "DataInputStream" #[l_fileInputStream])
    let mut l_openGLValue : JV := (JR.asI (<- JR.call l_dataInputStream "readInt_0" #[]))
    if JR.truth (<- JR.eq l_openGLValue (JV.int 0)) then
        let _ := (<- JR.call this "setOpenGL_1" #[(JV.bool false)])
        pure ()
    else
        if JR.truth (<- JR.eq l_openGLValue (JV.int 1)) then
            let _ := (<- JR.call this "setOpenGL_1" #[(JV.bool true)])
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "Invalid OpenGL Setting")])
    let mut l_version : JV := (<- JR.call l_dataInputStream "readUTF_0" #[])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_version, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_AUTO_SELECT") "getName_0" #[])]) (JV.int 0)) then
        let _ := (<- JR.call this "setVersionSelector_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_AUTO_SELECT")])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_version, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_MINIMUM") "getName_0" #[])]) (JV.int 0)) then
            let _ := (<- JR.call this "setVersionSelector_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_MINIMUM")])
            pure ()
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "OpenGLConfiguration: Error reading version selector: ") l_version)])
    let mut l_type : JV := (<- JR.call l_dataInputStream "readUTF_0" #[])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_type, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_AS_GAME_THREAD") "getName_0" #[])]) (JV.int 0)) then
        let _ := (<- JR.call this "setType_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_AS_GAME_THREAD")])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_type, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS") "getName_0" #[])]) (JV.int 0)) then
            let _ := (<- JR.call this "setType_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS")])
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "OpenGLConfiguration: Error reading image color")])
    let mut l_imageColor : JV := (<- JR.call l_dataInputStream "readUTF_0" #[])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_imageColor, (<- JR.call (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444") "getName_0" #[])]) (JV.int 0)) then
        let _ := (<- JR.call this "setImageColor_1" #[(<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444")])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_imageColor, (<- JR.call (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444") "getName_0" #[])]) (JV.int 0)) then
            let _ := (<- JR.call this "setImageColor_1" #[(<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444")])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_imageColor, (<- JR.call (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444") "getName_0" #[])]) (JV.int 0)) then
                let _ := (<- JR.call this "setImageColor_1" #[(<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444")])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "OpenGLConfiguration: Error reading image color: ") l_imageColor)])
    let mut l_color : JV := (<- JR.call l_dataInputStream "readUTF_0" #[])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_color, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_4444") "getName_0" #[])]) (JV.int 0)) then
        let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_4444")])
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_color, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_565") "getName_0" #[])]) (JV.int 0)) then
            let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_565")])
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "tsUtil") "compareTo_2" #[l_color, (<- JR.call (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_8888") "getName_0" #[])]) (JV.int 0)) then
                let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_8888")])
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "OpenGLConfiguration: Error reading color: ") l_color)])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Read Configuration: ") (<- JR.call this "toString_0" #[])), this, (JV.str "read")])
    pure JV.null


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_closeable : JV := (<- JR.getStatic "NullCloseable" "NULL_CLOSEABLE")
    try
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Write Configuration: ") (<- JR.call this "toString_0" #[])), this, (JV.str "write")])
        let mut l_fileInputStreamFactory : JV := (<- JR.callStatic "FileStreamFactory" "getInstance_0" #[])
        let mut l_fileOutputStream : JV := (<- JR.call l_fileInputStreamFactory "getFileOutputStreamInstance_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField this "FILE")])
        let mut l_dataOutputStream : JV := (<- JR.new "AbDataOutputStream" #[l_fileOutputStream])
        l_closeable := l_dataOutputStream
        if JR.truth (<- JR.call this "isOpenGL_0" #[]) then
            let _ := (<- JR.call l_dataOutputStream "writeInt_1" #[(JV.int 1)])
            pure ()
        else
            let _ := (<- JR.call l_dataOutputStream "writeInt_1" #[(JV.int 0)])
            pure ()
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.call (<- JR.call this "getVersionSelector_0" #[]) "getName_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.call (<- JR.call this "getType_0" #[]) "getName_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.call (<- JR.call this "getImageColor_0" #[]) "getName_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "writeUTF_1" #[(<- JR.call (<- JR.call this "getColor_0" #[]) "getName_0" #[])])
        let _ := (<- JR.call l_dataOutputStream "flush_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            throw l_e
        else
            throw jex1
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_closeable])
        pure ()
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "isChangedFeature_1" #[(<- JR.getField (<- JR.callStatic "MainFeatureFactory" "getInstance_0" #[]) "STATIC")]) then
        let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
        if JR.truth (<- JR.call this "isOpenGL_0" #[]) then
            if JR.truth (<- JR.cor (<- JR.cor (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D")]) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_3D")]))) (do pure (<- JR.call l_features "isFeature_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_2D_AND_3D")]))) then
                if JR.truth (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Turning on OpenGL as Default"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                    let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Using OpenGL Type Feature: ") (<- JR.call this "getType_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                    let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.call this "getType_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Using OpenGL ImageColor Feature: ") (<- JR.call this "getImageColor_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                    let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.call this "getImageColor_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Using OpenGL Color Feature: ") (<- JR.call this "getColor_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                    let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.call this "getColor_0" #[])])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Using OpenGL Version Selector Feature: ") (<- JR.call this "getVersionSelector_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                    let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.call this "getVersionSelector_0" #[])])
                    pure ()
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
                pure ()
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "OpenGL is Off"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call this "isOpenGL_0" #[]) (do pure (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
            pure ()
        pure ()
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call this "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
    pure JV.null


def m_update_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameFeature : JV := (JR.arg jargs 0)
    let mut l_colorLocked : JV := (JR.arg jargs 1)
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_openGLFeatureFactory : JV := (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[])
    let mut l_modified : JV := (JV.bool false)
    if JR.truth (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL")) then
        if JR.truth (<- JR.call l_features "isFeature_1" #[l_gameFeature]) then
            if JR.truth (JR.not (<- JR.call this "isOpenGL_0" #[])) then
                let _ := (<- JR.call this "setOpenGL_1" #[(JV.bool true)])
                l_modified := (JV.bool true)
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call this "isOpenGL_0" #[]) then
                let _ := (<- JR.call this "setOpenGL_1" #[(JV.bool false)])
                l_modified := (JV.bool true)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS")) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_AS_GAME_THREAD")))) then
        if JR.truth (<- JR.call l_features "isFeature_1" #[l_gameFeature]) then
            if JR.truth (<- JR.ne l_gameFeature (<- JR.call this "getType_0" #[])) then
                let _ := (<- JR.call this "setType_1" #[l_gameFeature])
                l_modified := (JV.bool true)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444")) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_565")))) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_8888")))) then
        if JR.truth (<- JR.call l_features "isFeature_1" #[l_gameFeature]) then
            if JR.truth (<- JR.ne (<- JR.call this "getImageColor_0" #[]) l_gameFeature) then
                let _ := (<- JR.call this "setImageColor_1" #[l_gameFeature])
                if JR.truth l_colorLocked then
                    if JR.truth (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_4444")) then
                        let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_4444")])
                        pure ()
                    else
                        if JR.truth (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_565")) then
                            let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_565")])
                            pure ()
                        else
                            if JR.truth (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "IMAGE_COLOR_DEPTH_8888")) then
                                let _ := (<- JR.call this "setColor_1" #[(<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_8888")])
                                pure ()
                    pure ()
                l_modified := (JV.bool true)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_4444")) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_565")))) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_COLOR_DEPTH_8888")))) then
        if JR.truth (<- JR.call l_features "isFeature_1" #[l_gameFeature]) then
            if JR.truth (<- JR.ne (<- JR.call this "getColor_0" #[]) l_gameFeature) then
                let _ := (<- JR.call this "setColor_1" #[l_gameFeature])
                l_modified := (JV.bool true)
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.cor (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_AUTO_SELECT")) (do pure (<- JR.eq l_gameFeature (<- JR.getField l_openGLFeatureFactory "OPENGL_MINIMUM")))) then
        if JR.truth (<- JR.call l_features "isFeature_1" #[l_gameFeature]) then
            let _ := (<- JR.call this "setVersionSelector_1" #[l_gameFeature])
            pure ()
        l_modified := (JV.bool true)
        pure ()
    if JR.truth l_modified then
        let _ := (<- JR.call this "write_0" #[])
        pure ()
    pure JV.null


def m_setOpenGL_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_opengl : JV := (JR.arg jargs 0)
    JR.setField this "opengl" l_opengl
    pure JV.null


def m_isOpenGL_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "opengl")


def m_setImageColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageColor : JV := (JR.arg jargs 0)
    JR.setField this "imageColor" l_imageColor
    pure JV.null


def m_getImageColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageColor")


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    JR.setField this "color" l_color
    pure JV.null


def m_getColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "color")


def m_setVersionSelector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_versionSelector : JV := (JR.arg jargs 0)
    JR.setField this "versionSelector" l_versionSelector
    pure JV.null


def m_getVersionSelector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "versionSelector")


def m_setType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    JR.setField this "type" l_type
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "type")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " isOpenGL: ")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isOpenGL_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " VersionSelector: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.call this "getVersionSelector_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Type: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.call this "getType_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Image Color: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.call this "getImageColor_0" #[])])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Color: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_stringUtil "toString_1" #[(<- JR.call this "getColor_0" #[])])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        if JR.truth (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "isFile_1" #[(<- JR.getField this "FILE")]) then
            let _ := (<- JR.call this "read_0" #[])
            pure ()
        else
            let _ := (<- JR.call this "write_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "OpenGLConfiguration",
    javaName := "org.allbinary.graphics.opengles.OpenGLConfiguration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("FILE", JV.null), ("commonStrings", JV.null), ("tsUtil", JV.null), ("opengl", (JV.bool false)), ("type", JV.null), ("imageColor", JV.null), ("color", JV.null), ("versionSelector", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("read_0", #[], false, m_read_0), 
        ("write_0", #[], false, m_write_0), 
        ("init_0", #[], false, m_init_0), 
        ("update_2", #["Feature", "boolean"], false, m_update_2), 
        ("setOpenGL_1", #["boolean"], false, m_setOpenGL_1), 
        ("isOpenGL_0", #[], false, m_isOpenGL_0), 
        ("setImageColor_1", #["OpenGLFeature"], false, m_setImageColor_1), 
        ("getImageColor_0", #[], false, m_getImageColor_0), 
        ("setColor_1", #["OpenGLFeature"], false, m_setColor_1), 
        ("getColor_0", #[], false, m_getColor_0), 
        ("setVersionSelector_1", #["OpenGLFeature"], false, m_setVersionSelector_1), 
        ("getVersionSelector_0", #[], false, m_getVersionSelector_0), 
        ("setType_1", #["OpenGLFeature"], false, m_setType_1), 
        ("getType_0", #[], false, m_getType_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLConfiguration


