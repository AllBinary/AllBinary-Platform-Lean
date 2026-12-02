-- Generated Code Do Not Modify
-- package org.allbinary.business.user.role
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserRoleB

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UserRoleB" "roleVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null


def m_getRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_role : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_role])) then
        let mut l_roleVector : JV := (<- JR.callStatic "UserRoleB" "getAll_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_roleVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_userRole : JV := (<- JR.call l_roleVector "get_1" #[l_index])
                if JR.truth (<- JR.eq (<- JR.call l_role "compareTo_1" #[(<- JR.call l_userRole "toString_0" #[])]) (JV.int 0)) then
                    return l_userRole
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unable to get role - Unknown Role = ") l_role)])


def m_getAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "UserRoleFactory" "getInstance_0" #[])
    return (<- JR.getStatic "UserRoleB" "roleVector")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aBasicUserRole : JV := (JR.arg jargs 0)
    let mut l_aUserFactoryInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "UserRole" this #[l_aBasicUserRole, l_aUserFactoryInterface]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getStatic "UserRoleB" "roleVector") "add_1" #[this])
    pure this

initialize JR.registerClass {
    name := "UserRoleB",
    javaName := "org.allbinary.business.user.role.UserRoleB",
    super := "UserRole",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("roleVector", JV.null)],
    methods := #[
        ("getRole_1", #["String"], true, m_getRole_1), 
        ("getAll_0", #[], true, m_getAll_0), 
        ("jinit_2", #["BasicUserRole", "UserFactoryInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserRoleB


