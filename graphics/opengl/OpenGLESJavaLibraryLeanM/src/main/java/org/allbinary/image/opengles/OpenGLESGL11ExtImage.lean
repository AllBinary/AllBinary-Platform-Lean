-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESGL11ExtImage

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_OpenGLESGL11ExtImage" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onDisplayChangeEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_displayChangeEvent : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_OpenGLESGL11ExtImage") "putF_3" #[(<- JR.getField (<- JR.getInherited this "OpenGLESGL11ExtImage" "commonStrings") "START"), this, (JV.str "onResize")])
        JR.setField this "a" (JR.asI (<- JR.sub (<- JR.call (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[]) "getLastHeight_0" #[]) (<- JR.callInherited this "OpenGLESGL11ExtImage" "getHeight_0" #[])))
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_OpenGLESGL11ExtImage") "put_4" #[(<- JR.getField (<- JR.getInherited this "OpenGLESGL11ExtImage" "commonStrings") "EXCEPTION"), this, (JV.str "onResize"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onDisplayChangeEvent_1" #[(<- JR.getField (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[]) "displayChangeEvent")])
    let mut l_gl11 : JV := l_gl
    if JR.truth (<- JR.callSuper "OpenGLESImage" this "initTexture_1" #[l_gl11]) then
        let _ := (<- JR.call (<- JR.getInherited this "OpenGLESGL11ExtImage" "textureFactory") "load_6" #[l_gl11, (<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (JV.int 0), this, (JV.int 0), (JV.bool true)])
        let _ := (<- JR.call l_gl11 "glTexParameteriv_4" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getStatic "GL11Ext" "GL_TEXTURE_CROP_RECT_OES"), (<- JR.getField this "rectangle"), (JV.int 0)])
        let _ := (<- JR.call l_gl11 "glDisable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
        let _ := (<- JR.call (<- JR.callStatic "OpenGLLogUtil" "getInstance_0" #[]) "logError_2" #[l_gl11, this])
        pure ()
    pure JV.null


def m_draw_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call l_gl "glEnable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    let _ := (<- JR.call l_gl "glBindTexture_2" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getField (<- JR.getInherited this "OpenGLESGL11ExtImage" "openGLESImageProperties") "textureID")])
    let mut l_gl11Ext : JV := l_gl
    let _ := (<- JR.call l_gl11Ext "glDrawTexfOES_5" #[(JR.toF l_x), (JR.toF ((<- JR.sub (<- JR.getField this "a") l_y))), (JR.toF l_z), (JR.toF (<- JR.callInherited this "OpenGLESGL11ExtImage" "getWidth_0" #[])), (JR.toF (<- JR.callInherited this "OpenGLESGL11ExtImage" "getHeight_0" #[]))])
    let _ := (<- JR.call l_gl "glDisable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_bitmapFactory : JV := (JR.arg jargs 1)
    let mut l_textureFactory : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "OpenGLESImage" this #[l_image, l_bitmapFactory, l_textureFactory]
    let _ <- jfields this
    let _ := (<- JR.call this "onDisplayChangeEvent_1" #[(<- JR.getField (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[]) "displayChangeEvent")])
    JR.setField this "rectangle" (<- JR.arrayOf "I" #[(JV.int 0), (<- JR.callInherited this "OpenGLESGL11ExtImage" "getHeight_0" #[]), (<- JR.callInherited this "OpenGLESGL11ExtImage" "getWidth_0" #[]), (JR.neg (<- JR.callInherited this "OpenGLESGL11ExtImage" "getHeight_0" #[]))])
    pure this

initialize JR.registerClass {
    name := "OpenGLESGL11ExtImage",
    javaName := "org.allbinary.image.opengles.OpenGLESGL11ExtImage",
    super := "OpenGLESImage",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_OpenGLESGL11ExtImage", JV.null), ("a", (JV.int 0)), ("rectangle", JV.null)],
    statics := #[],
    methods := #[
        ("onDisplayChangeEvent_1", #["DisplayChangeEvent"], false, m_onDisplayChangeEvent_1), 
        ("set_1", #["GL"], false, m_set_1), 
        ("draw_4", #["GL10", "int", "int", "int"], false, m_draw_4), 
        ("jinit_3", #["Image", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESGL11ExtImage


