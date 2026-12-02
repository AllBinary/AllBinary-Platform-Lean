-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESImage

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageProcessor" (<- JR.callStatic "OpenGLESImageProcessor" "getInstance_0" #[])
    JR.setField this "openGLESImageTranslate" (<- JR.callStatic "OpenGLESImageTranslate" "getInstance_0" #[])
    JR.setField this "openGLESImageProperties" (<- JR.new "OpenGLESImageProperties" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLESImage" "NULL_OPENGL_IMAGE" (<- JR.new "OpenGLESImage" #[(<- JR.getStatic "NullImage" "NULL_IMAGE"), (<- JR.getStatic "PlatformBitmapBaseFactory" "NULL_PLATFORM_BITMAP_BASE_FACTORY"), (<- JR.getStatic "PlatformTextureBaseFactory" "NULL_PLATFORM_TEXTURE_BASE_FACTORY")])
    JR.setStatic "OpenGLESImage" "texture2dList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "openGLBitmap") "getHeight_0" #[]) (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleY2")))))


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JR.toI ((<- JR.mul (<- JR.call (<- JR.getField this "openGLBitmap") "getWidth_0" #[]) (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleX2")))))


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED")])


def m_initTexture_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    if JR.truth (JR.not (<- JR.call (<- JR.getStatic "OpenGLESImage" "texture2dList") "contains_1" #[this])) then
        let _ := (<- JR.call (<- JR.getStatic "OpenGLESImage" "texture2dList") "add_1" #[this])
        let mut l_textures : JV := (<- JR.newArray "I" 1 #[(JV.int 1)])
        let _ := (<- JR.call l_gl "glEnable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
        if JR.truth (<- JR.ne (<- JR.getField (<- JR.getField this "openGLESImageProperties") "textureID") (JV.int (-1))) then
            JR.aset l_textures (JV.int 0) (JR.asI (<- JR.getField (<- JR.getField this "openGLESImageProperties") "textureID"))
            let _ := (<- JR.call l_gl "glDeleteTextures_3" #[(JV.int 1), l_textures, (JV.int 0)])
            pure ()
        let _ := (<- JR.call l_gl "glGenTextures_3" #[(JV.int 1), l_textures, (JV.int 0)])
        JR.setField (<- JR.getField this "openGLESImageProperties") "textureID" (JR.asI (<- JR.aget l_textures (JV.int 0)))
        let _ := (<- JR.call l_gl "glBindTexture_2" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "textureID")])
        let _ := (<- JR.call l_gl "glTexParameterf_3" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getStatic "GL10" "GL_TEXTURE_MIN_FILTER"), (<- JR.getStatic "GL10" "GL_NEAREST")])
        let _ := (<- JR.call l_gl "glTexParameterf_3" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getStatic "GL10" "GL_TEXTURE_WRAP_S"), (<- JR.getStatic "GL10" "GL_CLAMP_TO_EDGE")])
        let _ := (<- JR.call l_gl "glTexParameterf_3" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getStatic "GL10" "GL_TEXTURE_WRAP_T"), (<- JR.getStatic "GL10" "GL_CLAMP_TO_EDGE")])
        return (JV.bool true)
    return (JV.bool false)


def m_drawRegion_9 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_viewHeight : JV := (JR.asI (JR.arg jargs 1))
    let mut l_x_src : JV := (JR.asF (JR.arg jargs 2))
    let mut l_y_src : JV := (JR.asF (JR.arg jargs 3))
    let mut l_width : JV := (JR.asF (JR.arg jargs 4))
    let mut l_height : JV := (JR.asF (JR.arg jargs 5))
    let mut l_x : JV := (JR.asI (JR.arg jargs 6))
    let mut l_y : JV := (JR.asI (JR.arg jargs 7))
    let mut l_z : JV := (JR.asI (JR.arg jargs 8))
    pure JV.null


def m_draw_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getStatic "OpenGLESImage" "TYPE"))


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphicsStrings : JV := (<- JR.callStatic "GraphicsStrings" "getInstance_0" #[])
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.callInherited this "OpenGLESImage" "getName_0" #[])]) "append_1" #[(<- JR.callSuper "Image" this "toString_0" #[])]) "append_1" #[(<- JR.getField l_graphicsStrings "OPACITY")]) "appendfloat_1" #[(<- JR.getField (<- JR.getField this "openGLESImageProperties") "alphaf")]) "toString_0" #[])


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_bitmapFactory : JV := (JR.arg jargs 1)
    let mut l_textureFactory : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Image" this #[(<- JR.call l_image "getName_0" #[]), (<- JR.getStatic "PostLoadImageProcessor" "NULL_POST_LOAD_IMAGE_PROCESSOR")]
    let _ <- jfields this
    JR.setField this "openGLBitmap" (<- JR.call l_bitmapFactory "createBitmap_1" #[l_image])
    JR.setField this "textureFactory" l_textureFactory
    let _ := (<- JR.call (<- JR.callStatic "OpenGLImageCacheFactory" "getInstance_0" #[]) "init_1" #[this])
    JR.setInherited this "OpenGLESImage" "platformImage" (<- JR.callStatic "OpenGLESPostLoadPlatformImage" "getInstance_0" #[])
    pure this

initialize JR.registerClass {
    name := "OpenGLESImage",
    javaName := "org.allbinary.image.opengles.OpenGLESImage",
    super := "Image",
    interfaces := #["OpenGLSurfaceChangedInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("textureFactory", JV.null), ("openGLBitmap", JV.null), ("imageProcessor", JV.null), ("openGLESImageTranslate", JV.null), ("openGLESImageProperties", JV.null)],
    statics := #[("NULL_OPENGL_IMAGE", JV.null), ("texture2dList", JV.null), ("TYPE", (JR.asI (JV.int 4)))],
    methods := #[
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("set_1", #["GL"], false, m_set_1), 
        ("initTexture_1", #["GL10"], false, m_initTexture_1), 
        ("drawRegion_9", #["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], false, m_drawRegion_9), 
        ("draw_4", #["GL10", "int", "int", "int"], false, m_draw_4), 
        ("getType_0", #[], false, m_getType_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_3", #["Image", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESImage


