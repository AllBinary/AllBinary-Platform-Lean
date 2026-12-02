-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ParentInventoryTagHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ParentInventoryTagHelper" "instance" (<- JR.new "ParentInventoryTagHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ParentInventoryTagHelper" "instance")


def m_isValid_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagClass : JV := (JR.arg jargs 0)
    let mut l_parentTag : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.eq l_parentTag JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "Must have parent tag.")])
    else
        if JR.truth (JR.not ((<- JR.instanceOf l_parentTag "HelperTag"))) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Must have at least a ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "tags.HelperTag")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " as parent")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "and not: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_parentTag "getClass_0" #[]) "getName_0" #[])])
            throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ParentInventoryTagHelper",
    javaName := "admin.tags.ParentInventoryTagHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isValid_2", #["Any", "Tag"], false, m_isValid_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ParentInventoryTagHelper


