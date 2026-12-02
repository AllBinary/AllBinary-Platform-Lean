-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESImageExclusionUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "EXCLUSION" (JV.str "font")
    JR.setField this "list" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OpenGLESImageExclusionUtil" "instance" (<- JR.new "OpenGLESImageExclusionUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OpenGLESImageExclusionUtil" "instance")


def m_isCustomScaling_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    let mut l_imageName : JV := (<- JR.call l_image "getName_0" #[])
    let mut l_isNormalScaling : JV := (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "list") "size_0" #[]) (JV.int 0)) (do pure (<- JR.call l_imageName "startsWith_1" #[(<- JR.getField this "EXCLUSION")])))
    if JR.truth l_isNormalScaling then
        return (JV.bool false)
    else
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getField this "list") "size_0" #[]))
        let mut l_name : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_name := (<- JR.call (<- JR.getField this "list") "get_1" #[l_index])
                if JR.truth (<- JR.call l_imageName "startsWith_1" #[l_name]) then
                    l_isNormalScaling := (JV.bool true)
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    if JR.truth l_isNormalScaling then
        return (JV.bool false)
    else
        return (JV.bool true)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLESImageExclusionUtil",
    javaName := "org.allbinary.image.opengles.OpenGLESImageExclusionUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("EXCLUSION", JV.null), ("list", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isCustomScaling_1", #["Image"], false, m_isCustomScaling_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESImageExclusionUtil


