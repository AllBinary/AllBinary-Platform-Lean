-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESGL10Image

def jfields (this : JV) : JM JV := do
    JR.setField this "textureVertexFloatBuffer" (<- JR.call (<- JR.call (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (<- JR.mul (JV.int 4) (JV.int 4)) (JV.int 2))]) "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])]) "asFloatBuffer_0" #[])
    JR.setField this "realOpenGLESImageDraw" (<- JR.newWith "OpenGLESGL10Image_jAnon1" this #[] #[])
    JR.setField this "openGLESImageDraw" (<- JR.callStatic "OpenGLESImageDraw" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initVertices_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 0.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 1.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 1.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 1.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 0.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 0.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 1.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(JV.float 0.0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "rewind_0" #[])
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_gl10 : JV := l_gl
    if JR.truth (<- JR.callSuper "OpenGLESImage" this "initTexture_1" #[l_gl10]) then
        let _ := (<- JR.call (<- JR.getInherited this "OpenGLESGL10Image" "textureFactory") "load_6" #[l_gl10, (<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (JV.int 0), this, (JV.int 0), (JV.bool true)])
        let _ := (<- JR.call l_gl10 "glDisable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
        JR.setField this "openGLESImageDraw" (<- JR.getField this "realOpenGLESImageDraw")
        let _ := (<- JR.call (<- JR.callStatic "OpenGLLogUtil" "getInstance_0" #[]) "logError_2" #[l_gl10, this])
        pure ()
    pure JV.null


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
    let _ := (<- JR.call (<- JR.getField this "openGLESImageDraw") "drawRegion_9" #[l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z])
    pure JV.null


def m_draw_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call (<- JR.getField this "openGLESImageDraw") "draw_4" #[l_gl, l_x, l_y, l_z])
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_bitmapFactory : JV := (JR.arg jargs 1)
    let mut l_textureFactory : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "OpenGLESImage" this #[l_image, l_bitmapFactory, l_textureFactory]
    let _ <- jfields this
    let _ := (<- JR.call this "initVertices_0" #[])
    pure this

initialize JR.registerClass {
    name := "OpenGLESGL10Image",
    javaName := "org.allbinary.image.opengles.OpenGLESGL10Image",
    super := "OpenGLESImage",
    interfaces := #[],
    isInterface := false,
    fields := #[("textureVertexFloatBuffer", JV.null), ("realOpenGLESImageDraw", JV.null), ("openGLESImageDraw", JV.null)],
    statics := #[],
    methods := #[
        ("initVertices_0", #[], false, m_initVertices_0), 
        ("set_1", #["GL"], false, m_set_1), 
        ("drawRegion_9", #["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], false, m_drawRegion_9), 
        ("draw_4", #["GL10", "int", "int", "int"], false, m_draw_4), 
        ("jinit_3", #["Image", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESGL10Image


namespace jclass_OpenGLESGL10Image_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "glUtil" (<- JR.callStatic "GLUtil" "getInstance_0" #[])
    JR.setField this "displayInfoSingleton" (<- JR.callStatic "DisplayInfoSingleton" "getInstance_0" #[])
    JR.setField this "textureVertexFloatBuffer" (<- JR.getField (<- JR.outer this 1) "textureVertexFloatBuffer")
    JR.setField this "regionTextureRectangleFloatArray" (<- JR.newArray "F" 1 #[(JV.int 8)])
    JR.setField this "regionTextureVertexFloatBuffer" (<- JR.call (<- JR.call (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (<- JR.mul (JV.int 4) (JV.int 4)) (JV.int 2))]) "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])]) "asFloatBuffer_0" #[])
    JR.setField this "regionRectangleFloatArray" (<- JR.arrayOf "F" #[(JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0), (JV.float 0.0)])
    JR.setField this "regionRectangleVertexFloatBuffer" (<- JR.call (<- JR.call (<- JR.callStatic "ByteBuffer" "allocateDirect_1" #[(<- JR.mul (<- JR.mul (JV.int 4) (JV.int 4)) (JV.int 3))]) "order_1" #[(<- JR.callStatic "ByteOrder" "nativeOrder_0" #[])]) "asFloatBuffer_0" #[])
    JR.setField this "openGLESImageProperties" (<- JR.getField (<- JR.outer this 1) "openGLESImageProperties")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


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
    let mut l_imageWidth : JV := (JR.asI (<- JR.call (<- JR.outer this 1) "getWidth_0" #[]))
    let mut l_imageHeight : JV := (JR.asI (<- JR.call (<- JR.outer this 1) "getHeight_0" #[]))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 7) (JR.toF l_viewHeight)
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 1) (<- JR.sub (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 7)) l_height)
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 3) l_width
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 4) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 1))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 9) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 3))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 10) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 7))
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 0) (<- JR.div l_x_src l_imageWidth)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 1) (<- JR.div ((<- JR.add l_y_src l_height)) l_imageHeight)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 2) (<- JR.div ((<- JR.add l_x_src l_width)) l_imageWidth)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 3) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 1))
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 4) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 0))
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 5) (<- JR.div l_y_src l_imageHeight)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 6) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 2))
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 7) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 5))
    let mut l_u_center : JV := (JR.asF (<- JR.div ((<- JR.add (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 0)) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 2)))) (JV.float 2.0)))
    let mut l_v_center : JV := (JR.asF (<- JR.div ((<- JR.add (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 5)) (<- JR.aget (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 1)))) (JV.float 2.0)))
    let _ := (<- JR.call (<- JR.getField this "glUtil") "rotateUVs_4" #[(<- JR.getField this "regionTextureRectangleFloatArray"), (JR.toF (JR.neg (<- JR.getField (<- JR.getField this "openGLESImageProperties") "angle"))), l_u_center, l_v_center])
    let _ := (<- JR.call l_gl "glPushMatrix_0" #[])
    let mut l_imageProcessor : JV := (<- JR.getField (<- JR.outer this 1) "imageProcessor")
    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "openGLESImageTranslate") "translate_4" #[l_gl, (<- JR.outer this 1), (JR.toF l_x), (JR.toF (JR.neg l_y))])
    let _ := (<- JR.call l_imageProcessor "scale_3" #[l_gl, (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleX"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleY")])
    let _ := (<- JR.call l_imageProcessor "colorMask_5" #[l_gl, (<- JR.getField (<- JR.getField this "openGLESImageProperties") "redf"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "greenf"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "bluef"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "alphaf")])
    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "openGLESImageTranslate") "translate2_2" #[l_gl, (<- JR.outer this 1)])
    let _ := (<- JR.call (<- JR.getField this "regionRectangleVertexFloatBuffer") "put_1" #[(<- JR.getField this "regionRectangleFloatArray")])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "position_2" #[(<- JR.getField this "regionRectangleVertexFloatBuffer"), (JV.int 0)])
    let _ := (<- JR.call l_gl "glVertexPointer_4" #[(JV.int 3), (<- JR.getStatic "GL10" "GL_FLOAT"), (JV.int 0), (<- JR.getField this "regionRectangleVertexFloatBuffer")])
    let _ := (<- JR.call l_gl "glEnableClientState_1" #[(<- JR.getStatic "GL10" "GL_VERTEX_ARRAY")])
    let _ := (<- JR.call l_gl "glEnable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    let _ := (<- JR.call l_gl "glBindTexture_2" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "textureID")])
    let _ := (<- JR.call l_gl "glEnableClientState_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_COORD_ARRAY")])
    let _ := (<- JR.call (<- JR.getField this "regionTextureVertexFloatBuffer") "put_1" #[(<- JR.getField this "regionTextureRectangleFloatArray")])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "position_2" #[(<- JR.getField this "regionTextureVertexFloatBuffer"), (JV.int 0)])
    let _ := (<- JR.call l_gl "glTexCoordPointer_4" #[(JV.int 2), (<- JR.getStatic "GL10" "GL_FLOAT"), (JV.int 0), (<- JR.getField this "regionTextureVertexFloatBuffer")])
    let _ := (<- JR.call l_gl "glDrawArrays_3" #[(<- JR.getStatic "GL10" "GL_TRIANGLE_STRIP"), (JV.int 0), (JV.int 4)])
    let _ := (<- JR.call l_gl "glDisableClientState_1" #[(<- JR.getStatic "GL10" "GL_VERTEX_ARRAY")])
    let _ := (<- JR.call l_gl "glDisableClientState_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_COORD_ARRAY")])
    let _ := (<- JR.call l_gl "glDisable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    let _ := (<- JR.call l_gl "glPopMatrix_0" #[])
    pure JV.null


def m_draw_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    let mut l_z : JV := (JR.asI (JR.arg jargs 3))
    let mut l_width : JV := (JR.asI (<- JR.call (<- JR.outer this 1) "getWidth_0" #[]))
    let mut l_height : JV := (JR.asI (<- JR.call (<- JR.outer this 1) "getHeight_0" #[]))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 7) (JR.toF (<- JR.call (<- JR.getField this "displayInfoSingleton") "getLastHeight_0" #[]))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 1) (<- JR.sub (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 7)) l_height)
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 3) (JR.toF l_width)
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 4) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 1))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 9) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 3))
    JR.aset (<- JR.getField this "regionRectangleFloatArray") (JV.int 10) (<- JR.aget (<- JR.getField this "regionRectangleFloatArray") (JV.int 7))
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 0) (JV.float 0.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 1) (JV.float 1.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 2) (JV.float 1.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 3) (JV.float 1.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 4) (JV.float 0.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 5) (JV.float 0.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 6) (JV.float 1.0)
    JR.aset (<- JR.getField this "regionTextureRectangleFloatArray") (JV.int 7) (JV.float 0.0)
    let _ := (<- JR.call l_gl "glPushMatrix_0" #[])
    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "openGLESImageTranslate") "translate_4" #[l_gl, (<- JR.outer this 1), (JR.toF l_x), (JR.toF (JR.neg l_y))])
    let mut l_imageProcessor : JV := (<- JR.getField (<- JR.outer this 1) "imageProcessor")
    let _ := (<- JR.call l_imageProcessor "scale_3" #[l_gl, (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleX"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "scaleY")])
    let _ := (<- JR.call l_imageProcessor "colorMask_5" #[l_gl, (<- JR.getField (<- JR.getField this "openGLESImageProperties") "redf"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "greenf"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "bluef"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "alphaf")])
    let _ := (<- JR.call (<- JR.getField (<- JR.outer this 1) "openGLESImageTranslate") "translate2_2" #[l_gl, (<- JR.outer this 1)])
    let _ := (<- JR.call (<- JR.getField this "regionRectangleVertexFloatBuffer") "put_1" #[(<- JR.getField this "regionRectangleFloatArray")])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "position_2" #[(<- JR.getField this "regionRectangleVertexFloatBuffer"), (JV.int 0)])
    let _ := (<- JR.call l_gl "glVertexPointer_4" #[(JV.int 3), (<- JR.getStatic "GL10" "GL_FLOAT"), (JV.int 0), (<- JR.getField this "regionRectangleVertexFloatBuffer")])
    let _ := (<- JR.call l_gl "glEnableClientState_1" #[(<- JR.getStatic "GL10" "GL_VERTEX_ARRAY")])
    let _ := (<- JR.call l_gl "glEnable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    let _ := (<- JR.call l_gl "glBindTexture_2" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D"), (<- JR.getField (<- JR.getField this "openGLESImageProperties") "textureID")])
    let _ := (<- JR.call l_gl "glEnableClientState_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_COORD_ARRAY")])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "rotateUVs_4" #[(<- JR.getField this "regionTextureRectangleFloatArray"), (JR.toF (JR.neg (<- JR.getField (<- JR.getField this "openGLESImageProperties") "angle"))), (JV.float 0.5), (JV.float 0.5)])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "position_2" #[(<- JR.getField this "textureVertexFloatBuffer"), (JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "textureVertexFloatBuffer") "put_1" #[(<- JR.getField this "regionTextureRectangleFloatArray")])
    let _ := (<- JR.call (<- JR.getField this "glUtil") "position_2" #[(<- JR.getField this "textureVertexFloatBuffer"), (JV.int 0)])
    let _ := (<- JR.call l_gl "glTexCoordPointer_4" #[(JV.int 2), (<- JR.getStatic "GL10" "GL_FLOAT"), (JV.int 0), (<- JR.getField this "textureVertexFloatBuffer")])
    let _ := (<- JR.call l_gl "glDrawArrays_3" #[(<- JR.getStatic "GL10" "GL_TRIANGLE_STRIP"), (JV.int 0), (JV.int 4)])
    let _ := (<- JR.call l_gl "glDisableClientState_1" #[(<- JR.getStatic "GL10" "GL_VERTEX_ARRAY")])
    let _ := (<- JR.call l_gl "glDisableClientState_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_COORD_ARRAY")])
    let _ := (<- JR.call l_gl "glDisable_1" #[(<- JR.getStatic "GL10" "GL_TEXTURE_2D")])
    let _ := (<- JR.call l_gl "glPopMatrix_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "OpenGLESImageDraw" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLESGL10Image_jAnon1",
    javaName := "org.allbinary.image.opengles.OpenGLESGL10Image$1",
    super := "OpenGLESImageDraw",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("glUtil", JV.null), ("displayInfoSingleton", JV.null), ("textureVertexFloatBuffer", JV.null), ("regionTextureRectangleFloatArray", JV.null), ("regionTextureVertexFloatBuffer", JV.null), ("regionRectangleFloatArray", JV.null), ("regionRectangleVertexFloatBuffer", JV.null), ("openGLESImageProperties", JV.null)],
    statics := #[],
    methods := #[
        ("drawRegion_9", #["GL10", "int", "float", "float", "float", "float", "int", "int", "int"], false, m_drawRegion_9), 
        ("draw_4", #["GL10", "int", "int", "int"], false, m_draw_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESGL10Image_jAnon1


