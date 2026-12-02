-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Unit3DecalGameResources

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Unit3DecalGameResources" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "Unit3DecalGameResources" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "Unit3DecalGameResources" "instance" (<- JR.new "Unit3DecalGameResources" #[])
        pure ()
    return (<- JR.getStatic "Unit3DecalGameResources" "instance")


def m_append_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ROOT : JV := (JR.arg jargs 0)
    let mut l_sizeString : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "BasicGameResources" this "append_2" #[l_ROOT, l_sizeString])
    pure JV.null


def m_getString_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.callStatic "AndroidUtil" "isAndroid_0" #[]) then
        return (<- JR.call (<- JR.callStatic "GameGraphicsResourceUtil" "getInstance_0" #[]) "getStringForFeature_1" #[(<- JR.getField (<- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[]) "SPRITE_QUARTER_ROTATION_GRAPHICS")])
    else
        return (<- JR.callSuper "BasicGameResources" this "getString_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicGameResources" this #[]
    let _ <- jfields this
    let mut l_ROOT : JV := (JV.str "/unit_decal")
    let mut l_SMALL : JV := (JV.str "_40_by_40.png")
    let mut l_MEDIUM : JV := l_SMALL
    let mut l_SIZE_FOUR : JV := l_SMALL
    let mut l_SIZE_FIVE : JV := l_SMALL
    let mut l_SIZE_SIX : JV := l_SMALL
    let mut l_SIZE : JV := (<- JR.arrayOf "L" #[l_SMALL, l_MEDIUM, l_SIZE_FOUR, l_SIZE_FIVE, l_SIZE_SIX])
    let _ := (<- JR.callSuper "BasicGameResources" this "init_2" #[l_ROOT, l_SIZE])
    pure this

initialize JR.registerClass {
    name := "Unit3DecalGameResources",
    javaName := "org.allbinary.game.layer.unit.Unit3DecalGameResources",
    super := "BasicGameResources",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("append_2", #["String", "String"], false, m_append_2), 
        ("getString_0", #[], false, m_getString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Unit3DecalGameResources


