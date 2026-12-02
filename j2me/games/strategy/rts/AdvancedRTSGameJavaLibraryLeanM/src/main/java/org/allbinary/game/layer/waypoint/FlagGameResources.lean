-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FlagGameResources

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "RESOURCE_ICON_ANIMATION" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "RESOURCE_ICON_BUILD" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "RESOURCE_ICON" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "ICON_SIZE" (JV.str "_64_by_64.png")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FlagGameResources" "ICON_BUILD" (<- JR.concat (JV.str "_icon") (<- JR.getStatic "FlagGameResources" "BUILD"))
    pure JV.null


def m_append_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ROOT : JV := (JR.arg jargs 0)
    let mut l_sizeString : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "BasicGameResources" this "append_2" #[l_ROOT, l_sizeString])
    let mut l_string : JV := (<- JR.call (<- JR.callStatic "GameGraphicsResourceUtil" "getInstance_0" #[]) "getName_0" #[])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "length_0" #[])])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_ROOT])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getStatic "FlagGameResources" "DESTROY")])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_string])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_sizeString])
    JR.setInherited this "FlagGameResources" "RESOURCE_DESTROY" (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "toString_0" #[])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "length_0" #[])])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getStatic "FlagGameResources" "ICON")])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_ROOT])
    JR.setField this "RESOURCE_ICON_ANIMATION" (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "toString_0" #[])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "length_0" #[])])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_ROOT])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getStatic "FlagGameResources" "ICON")])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_string])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getField this "ICON_SIZE")])
    JR.setField this "RESOURCE_ICON" (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "toString_0" #[])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "delete_2" #[(JV.int 0), (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "length_0" #[])])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_ROOT])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getStatic "FlagGameResources" "ICON_BUILD")])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[l_string])
    let _ := (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "append_1" #[(<- JR.getField this "ICON_SIZE")])
    JR.setField this "RESOURCE_ICON_BUILD" (<- JR.call (<- JR.getStatic "BasicGameResources" "stringBuffer") "toString_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicGameResources" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FlagGameResources",
    javaName := "org.allbinary.game.layer.waypoint.FlagGameResources",
    super := "BasicGameResources",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("RESOURCE_ICON_ANIMATION", JV.null), ("RESOURCE_ICON_BUILD", JV.null), ("RESOURCE_ICON", JV.null), ("ICON_SIZE", JV.null)],
    statics := #[("ICON", (JV.str "_icon")), ("BUILD", (JV.str "_build")), ("DESTROY", (JV.str "_destroy")), ("ICON_BUILD", JV.null)],
    methods := #[
        ("append_2", #["String", "String"], false, m_append_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FlagGameResources


