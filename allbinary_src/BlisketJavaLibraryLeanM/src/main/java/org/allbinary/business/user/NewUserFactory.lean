-- Generated Code Do Not Modify
-- package org.allbinary.business.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NewUserFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "User" #[])


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
    let mut l_httpServletRequest : JV := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[]) "getRequest_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[l_httpServletRequest]) "toHashMap_0" #[])
    let mut l_role : JV := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[]), l_role])
    return (<- JR.callStatic "CreateUserFactory" "getInstance_1" #[l_hashMap])


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.ne l_propertiesHashMap JV.null) then
        let mut l_requestHashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[l_httpServletRequest]) "toHashMap_0" #[])
        let mut l_roleString : JV := (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[])])
        let _ := (<- JR.call l_requestHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserRoleData" "NAME") "toString_0" #[]), l_roleString])
        return (<- JR.callStatic "CreateUserFactory" "getInstance_1" #[l_requestHashMap])
    else
        throw (<- JR.new "Exception" #[(JV.str "Null HashMap")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NewUserFactory",
    javaName := "org.allbinary.business.user.NewUserFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["TransformInfoInterface"], true, m_getInstance_1), 
        ("getInstance_2", #["HttpServletRequest", "HashMap"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NewUserFactory


