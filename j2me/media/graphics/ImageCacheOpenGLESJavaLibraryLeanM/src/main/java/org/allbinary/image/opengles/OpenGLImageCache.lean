-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLImageCache

def jfields (this : JV) : JM JV := do
    JR.setField this "imageCache" (<- JR.callStatic "ImageCacheFactory" "getInstance_0" #[])
    JR.setField this "preResourceImageUtil" (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
    JR.setField this "gl" (<- JR.getStatic "NullGL10" "NULL_GL10")
    JR.setField this "lock_OpenGLImageCache" (<- JR.new "SynchObject" #[])
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "renderer" (<- JR.new "AllBinaryRendererBase3" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_renderer : JV := (JR.arg jargs 0)
    JR.setField this "renderer" l_renderer
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    JR.setField this "gl" l_gl
    if true then
        if true then
            let mut l_index : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "list") "size_0" #[]) (JV.int 1)))
            repeat
                if !(JR.truth (<- JR.ge l_index (JV.int 0))) then break
                let mut l_openGLESImage : JV := ((<- JR.aget (<- JR.getField (<- JR.getField this "list") "objectArray") l_index))
                if JR.truth (<- JR.ne l_openGLESImage (<- JR.getStatic "OpenGLESImage" "NULL_OPENGL_IMAGE")) then
                    let _ := (<- JR.call l_openGLESImage "set_1" #[l_gl])
                    pure ()
                l_index := (JR.dec l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def m_createImage_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_caller : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    let mut l_textureSize : JV := (JR.asI l_width)
    if JR.truth (<- JR.gt l_height l_width) then
        l_textureSize := (JR.asI l_height)
        pure ()
    repeat
        if !(JR.truth (<- JR.ne ((<- JR.rem l_textureSize (JV.int 4))) (JV.int 0))) then break
        l_textureSize := (JR.inc l_textureSize)
        pure ()
    l_width := (JR.asI l_textureSize)
    l_height := (JR.asI l_textureSize)
    let mut l_image2 : JV := (<- JR.call (<- JR.getField this "imageCache") "get_3" #[l_caller, l_width, l_height])
    let mut l_image : JV := (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_image2])
    if true then
        if JR.truth (<- JR.ne l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
            let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_image])
            pure ()
        pure ()
    return l_image


def m_createImageFromInputStream_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_inputStream : JV := (JR.arg jargs 1)
    let mut l_cachedImage : JV := (<- JR.call (<- JR.getField this "imageCache") "getWithKey_1" #[l_key])
    let mut l_image : JV := (<- JR.call (<- JR.getField this "preResourceImageUtil") "encapsulate_1" #[l_cachedImage])
    if true then
        if JR.truth (<- JR.ne l_image (<- JR.getStatic "NullImage" "NULL_IMAGE")) then
            let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_image])
            pure ()
        pure ()
    return l_image


def m_getGlP_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "gl")


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    try
        if true then
            if JR.truth (<- JR.call (<- JR.getField this "list") "contains_1" #[l_image]) then
                throw (<- JR.new "RuntimeException" #[])
            let _ := (<- JR.call (<- JR.getField this "list") "add_1" #[l_image])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "renderer") "add_1" #[l_image])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "OpenGLImageCache" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "OpenGLImageCache" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "OpenGLImageCache" "commonStrings") "INIT"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ImageCache" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLImageCache",
    javaName := "org.allbinary.image.opengles.OpenGLImageCache",
    super := "ImageCache",
    interfaces := #[],
    isInterface := false,
    fields := #[("imageCache", JV.null), ("preResourceImageUtil", JV.null), ("gl", JV.null), ("lock_OpenGLImageCache", JV.null), ("list", JV.null), ("renderer", JV.null)],
    statics := #[],
    methods := #[
        ("addListener_1", #["Any"], false, m_addListener_1), 
        ("update_1", #["GL10"], false, m_update_1), 
        ("createImage_3", #["String", "int", "int"], false, m_createImage_3), 
        ("createImageFromInputStream_2", #["Any", "InputStream"], false, m_createImageFromInputStream_2), 
        ("getGlP_0", #[], false, m_getGlP_0), 
        ("init_1", #["Image"], false, m_init_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLImageCache


