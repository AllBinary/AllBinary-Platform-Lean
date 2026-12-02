-- Generated Code Do Not Modify
-- package org.allbinary.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ChoiceGroupImageUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ChoiceGroupImageUtil" "instance" (<- JR.new "ChoiceGroupImageUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ChoiceGroupImageUtil" "instance")


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_choiceGroupFactory : JV := (<- JR.callStatic "ChoiceGroupImageFactory" "getInstance_0" #[])
    let mut l_imageArray : JV := (<- JR.call l_choiceGroupFactory "getImageArray_0" #[])
    if JR.truth (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        let mut l_preResourceImageUtil : JV := (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_imageArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                JR.aset l_imageArray l_index (<- JR.call l_preResourceImageUtil "encapsulate_1" #[(<- JR.aget l_imageArray l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_choiceGroupFactory "init_1" #[l_imageArray])
        pure ()
    pure JV.null


def m_update_1_GL (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_choiceGroupFactory : JV := (<- JR.callStatic "ChoiceGroupImageFactory" "getInstance_0" #[])
    let mut l_imageArray : JV := (<- JR.call l_choiceGroupFactory "getImageArray_0" #[])
    if JR.truth (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        let mut l_preResourceImageUtil : JV := (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_imageArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_preResourceImageUtil "updateGL_2" #[l_gl, (<- JR.aget l_imageArray l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_choiceGroupFactory "init_1" #[l_imageArray])
    pure JV.null


def m_update_1_Graphics (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_graphics : JV := (JR.arg jargs 0)
    let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
    let mut l_choiceGroupFactory : JV := (<- JR.callStatic "ChoiceGroupImageFactory" "getInstance_0" #[])
    let mut l_imageArray : JV := (<- JR.call l_choiceGroupFactory "getImageArray_0" #[])
    if JR.truth (<- JR.call l_features "isDefault_1" #[(<- JR.getField (<- JR.callStatic "OpenGLFeatureFactory" "getInstance_0" #[]) "OPENGL")]) then
        let mut l_preResourceImageUtil : JV := (<- JR.callStatic "PreResourceImageUtil" "getInstance_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_imageArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_preResourceImageUtil "update_2" #[l_graphics, (<- JR.aget l_imageArray l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    let _ := (<- JR.call l_choiceGroupFactory "init_1" #[l_imageArray])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ChoiceGroupImageUtil",
    javaName := "org.allbinary.image.ChoiceGroupImageUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_0", #[], false, m_init_0), 
        ("update_1", #["GL"], false, m_update_1_GL), 
        ("update_1", #["Graphics"], false, m_update_1_Graphics), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ChoiceGroupImageUtil


