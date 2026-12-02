-- Generated Code Do Not Modify
-- package tags.generic.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UsersTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "role" l_value
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "UsersTag" "setName_1" #[(JV.str "Generic Users View")])
        let _ := (<- JR.callInherited this "UsersTag" "setObjectFile_1" #[(JV.str "views.generic.user.UsersValidationView")])
        if JR.truth (<- JR.ne (<- JR.callInherited this "UsersTag" "getCommand_0" #[]) JV.null) then
            let _ := (<- JR.call (<- JR.callInherited this "UsersTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "UserRoleData" "NAME"), (<- JR.getField this "role")])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UsersTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                pure ()
            else
                throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "UsersTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "UsersTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "UsersTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UsersTag",
    javaName := "tags.generic.user.UsersTag",
    super := "StoreValidationTransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("role", JV.null)],
    statics := #[],
    methods := #[
        ("setRole_1", #["String"], false, m_setRole_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UsersTag


