-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLLogUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "MAX_TEXTURE" (JV.str " Max Texture Size: ")
    JR.setField this "LOG_ERROR" (JV.str "logError")
    JR.setField this "IMAGE" (JV.str " Image: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLLogUtil" "instance" (<- JR.new "OpenGLLogUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLLogUtil" "instance")


def m_logError_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_error : JV := (JR.asI (<- JR.call l_gl "glGetError_0" #[]))
    if JR.truth (<- JR.ne l_error (<- JR.getStatic "GL10" "GL_NO_ERROR")) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "OpenGLStrings" "getInstance_0" #[]) "GL_ERROR_LABEL")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_error])
        if JR.truth (<- JR.eq l_error (JV.int 1281)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "MAX_TEXTURE")])
            let mut l_maxTextureSize : JV := (<- JR.newArray "I" 1 #[(JV.int 1)])
            let _ := (<- JR.call l_gl "glGetIntegerv_3" #[(<- JR.getStatic "GL10" "GL_MAX_TEXTURE_SIZE"), l_maxTextureSize, (JV.int 0)])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.aget l_maxTextureSize (JV.int 0))])
            pure ()
        if JR.truth (<- JR.eq l_error (JV.int 1280)) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.callStatic "OpenGLStrings" "getInstance_0" #[]) "SET")])
            pure ()
        else
            let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.call l_stringBuffer "toString_0" #[]), this])
            pure ()
        pure ()
    pure JV.null


def m_logError_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    let mut l_error : JV := (JR.asI (<- JR.call l_gl "glGetError_0" #[]))
    if JR.truth (<- JR.ne l_error (<- JR.getStatic "GL10" "GL_NO_ERROR")) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "OpenGLStrings" "getInstance_0" #[]) "GL_ERROR_LABEL")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[l_error])
        if JR.truth (<- JR.eq l_error (JV.int 1281)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "MAX_TEXTURE")])
            let mut l_maxTextureSize : JV := (<- JR.newArray "I" 1 #[(JV.int 1)])
            let _ := (<- JR.call l_gl "glGetIntegerv_3" #[(<- JR.getStatic "GL10" "GL_MAX_TEXTURE_SIZE"), l_maxTextureSize, (JV.int 0)])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.aget l_maxTextureSize (JV.int 0))])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IMAGE")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_image "toString_0" #[])])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField this "LOG_ERROR")])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLLogUtil",
    javaName := "org.allbinary.graphics.opengles.OpenGLLogUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAX_TEXTURE", JV.null), ("LOG_ERROR", JV.null), ("IMAGE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("logError_1", #["GL10"], false, m_logError_1), 
        ("logError_2", #["GL10", "Image"], false, m_logError_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLLogUtil


