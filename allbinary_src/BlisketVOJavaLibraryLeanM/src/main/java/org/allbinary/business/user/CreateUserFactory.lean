-- Generated Code Do Not Modify
-- package org.allbinary.business.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CreateUserFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_hashMap JV.null) then
        let mut l_roleString : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[])])
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_roleString])) then
            let mut l_role : JV := (<- JR.callStatic "UserRoleB" "getRole_1" #[l_roleString])
            return (<- JR.call (<- JR.call l_role "getUserFactory_0" #[]) "getInstance_1" #[l_hashMap])
        else
            throw (<- JR.new "Exception" #[(JV.str "No Role Specified")])
        pure ()
    else
        throw (<- JR.new "Exception" #[(JV.str "Null HashMap")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CreateUserFactory",
    javaName := "org.allbinary.business.user.CreateUserFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["HashMap"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CreateUserFactory


