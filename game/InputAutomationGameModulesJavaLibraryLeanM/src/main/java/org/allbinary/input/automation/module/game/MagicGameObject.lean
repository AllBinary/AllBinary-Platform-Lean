-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MagicGameObject

def jfields (this : JV) : JM JV := do
    JR.setField this "MP_LABEL" (JV.str "MP:")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "MP_LABEL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "MeteredGameObject" this "toString_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_minX : JV := (JR.arg jargs 1)
    let mut l_maxX : JV := (JR.arg jargs 2)
    let mut l_y : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "MeteredGameObject" this #[l_bufferedImage, l_minX, l_maxX, l_y]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MagicGameObject",
    javaName := "org.allbinary.input.automation.module.game.MagicGameObject",
    super := "MeteredGameObject",
    interfaces := #["MagicGameObjectInterface"],
    isInterface := false,
    fields := #[("MP_LABEL", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_4", #["BufferedImageArr", "Integer", "Integer", "Integer"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MagicGameObject


