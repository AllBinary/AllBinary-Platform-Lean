-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESGL11ExtImageFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_bitmapFactory : JV := (JR.arg jargs 1)
    let mut l_textureFactory : JV := (JR.arg jargs 2)
    return (<- JR.new "OpenGLESGL11ExtImage" #[l_image, l_bitmapFactory, l_textureFactory])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "OpenGLImageFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLESGL11ExtImageFactory",
    javaName := "org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory",
    super := "OpenGLImageFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_3", #["Image", "PlatformBitmapBaseFactory", "PlatformTextureBaseFactory"], false, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESGL11ExtImageFactory


