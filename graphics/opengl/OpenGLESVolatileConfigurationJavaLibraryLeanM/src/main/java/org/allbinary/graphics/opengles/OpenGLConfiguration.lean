-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLConfiguration

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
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


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "ChangedGameFeatureListener" "getInstance_0" #[]) "isChangedFeature_1" #[(<- JR.getField (<- JR.callStatic "MainFeatureFactory" "getInstance_0" #[]) "STATIC")]) then
        if JR.truth (<- JR.call this "isOpenGL_0" #[]) then
            if JR.truth (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Turning on OpenGL"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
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
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "OpenGL is Off"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.cand (<- JR.call this "isOpenGL_0" #[]) (do pure (JR.not (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")])))) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT")])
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
    pure this

initialize JR.registerClass {
    name := "OpenGLConfiguration",
    javaName := "org.allbinary.graphics.opengles.OpenGLConfiguration",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("opengl", (JV.bool false)), ("type", JV.null), ("imageColor", JV.null), ("color", JV.null), ("versionSelector", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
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


