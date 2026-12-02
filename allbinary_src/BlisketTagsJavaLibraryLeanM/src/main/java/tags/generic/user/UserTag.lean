-- Generated Code Do Not Modify
-- package tags.generic.user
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


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.ne (<- JR.callInherited this "UserTag" "getCommand_0" #[]) JV.null) then
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.concat (<- JR.getStatic "GLOBALS2" "EDIT") (<- JR.getStatic "GLOBALS2" "EDIT"))]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Edit Session Validation User View - i.e. User Profile Edit")])
                let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.EditValidationView")])
                pure ()
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "NEW")]) (JV.int 0)) then
                let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "New User View")])
                let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.NewUserView")])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserTag" "commonStrings") "INSERT")]) (JV.int 0)) then
                    let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Add Validation User View")])
                    let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.AddValidationUserView")])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "VIEW")]) (JV.int 0)) then
                        let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Validation User View")])
                        let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.ViewValidationUserView")])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "EDIT")]) (JV.int 0)) then
                            let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Validation User View")])
                            let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.EditValidationUserView")])
                            pure ()
                        else
                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserTag" "commonStrings") "UPDATE")]) (JV.int 0)) then
                                let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Update Validation User View")])
                                let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.UpdateValidationUserView")])
                                pure ()
                            else
                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserTag" "commonStrings") "DELETE")]) (JV.int 0)) then
                                    let _ := (<- JR.callInherited this "UserTag" "setName_1" #[(JV.str "Delete Validation User View")])
                                    let _ := (<- JR.callInherited this "UserTag" "setObjectFile_1" #[(JV.str "views.generic.user.DeleteValidationUserView")])
                                    pure ()
                                else
                                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) then
                                        throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                    else
                                        if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)) then
                                            throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                        else
                                            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserTag" "commonStrings") "DROP")]) (JV.int 0)) then
                                                throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                            else
                                                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "UserTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "UserTag" "commonStrings") "CREATE")]) (JV.int 0)) then
                                                    throw (<- JR.new "Exception" #[(JV.str "View not implemented")])
                                                else
                                                    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View Command: ") (<- JR.callInherited this "UserTag" "getCommand_0" #[]))])
            return (JR.asI (<- JR.callSuper "StoreValidationTransformTag" this "doStartTag_0" #[]))
        throw (<- JR.new "Exception" #[(JV.str "Command Null")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "UserTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "UserTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreValidationTransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserTag",
    javaName := "tags.generic.user.UserTag",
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

end jclass_UserTag


