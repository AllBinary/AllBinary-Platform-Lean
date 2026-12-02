-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "role" l_value
    let _ := (<- JR.call (<- JR.callInherited this "UserTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "UserRoleData" "NAME"), (<- JR.getField this "role")])
    pure JV.null


def m_setEnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "enable" l_value
    let _ := (<- JR.call (<- JR.callInherited this "UserTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enable")])
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "UserTag" "isEnabled_0" #[]) then
            return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
        return (JR.asI (<- JR.getInherited this "UserTag" "SKIP_BODY"))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "UserTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "UserTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "UserTag" "setTagHelperFactory_1" #[(<- JR.new "UserHelperFactory" #[])])
    let _ := (<- JR.callInherited this "UserTag" "setTagRequestHelperFactory_1" #[(<- JR.new "UserHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "UserTag",
    javaName := "admin.tags.UserTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("role", JV.null), ("enable", JV.null)],
    statics := #[],
    methods := #[
        ("setRole_1", #["String"], false, m_setRole_1), 
        ("setEnable_1", #["String"], false, m_setEnable_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserTag


