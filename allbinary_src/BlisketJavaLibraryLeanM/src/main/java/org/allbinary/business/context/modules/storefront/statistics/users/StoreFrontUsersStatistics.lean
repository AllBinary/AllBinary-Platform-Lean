-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront.statistics.users
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontUsersStatistics

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getNewTotal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userRole : JV := (JR.arg jargs 0)
    let mut l_numberOfUsersForRoleLong : JV := (<- JR.call (<- JR.getField this "totalUsersByRoleHashMap") "get_1" #[l_userRole])
    if JR.truth (<- JR.eq l_numberOfUsersForRoleLong JV.null) then
        l_numberOfUsersForRoleLong := (<- JR.new "Long" #[(JV.int 0)])
        pure ()
    return (<- JR.new "Long" #[(<- JR.add (<- JR.call l_numberOfUsersForRoleLong "longValue_0" #[]) (JV.long 1))])


def m_getNumberOfUsers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "totalNumberOfUsers")


def m_getNumberOfUsersByRole_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_role : JV := (JR.arg jargs 0)
    let mut l_totalForRole : JV := (<- JR.call (<- JR.getField this "totalUsersByRoleHashMap") "get_1" #[l_role])
    return l_totalForRole


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontUsersStatisticsData" "getInstance_0" #[]) "NUMBEROFUSERS"), (<- JR.call (<- JR.call this "getNumberOfUsers_0" #[]) "toString_0" #[])])
    let mut l_setOfUserRoles : JV := (<- JR.call (<- JR.getField this "totalUsersByRoleHashMap") "keySet_0" #[])
    let mut l_nextUserRole : JV := JV.null
    let mut l_userRoleArray : JV := (<- JR.call l_setOfUserRoles "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_userRoleArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextUserRole := (<- JR.aget l_userRoleArray l_index)
            let mut l_totalForRole : JV := (<- JR.call (<- JR.getField this "totalUsersByRoleHashMap") "get_1" #[l_nextUserRole])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.call l_nextUserRole "toString_0" #[]), (<- JR.call l_totalForRole "toString_0" #[])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "totalUsersByRoleHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_userEntityInterface : JV := (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[])
    let mut l_userVector : JV := (<- JR.call l_userEntityInterface "getCustomers_0" #[])
    JR.setField this "totalNumberOfUsers" (<- JR.new "Long" #[(<- JR.call l_userVector "size_0" #[])])
    let mut l_size : JV := (JR.asI (<- JR.call l_userVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_userInterface : JV := (<- JR.call l_userVector "get_1" #[l_index])
            let mut l_nextUserRole : JV := (<- JR.call l_userInterface "getRole_0" #[])
            let mut l_currentNumberOfUsersForRole : JV := (<- JR.call this "getNewTotal_1" #[l_nextUserRole])
            let _ := (<- JR.call (<- JR.getField this "totalUsersByRoleHashMap") "put_2" #[l_nextUserRole, l_currentNumberOfUsersForRole])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFrontUsersStatistics",
    javaName := "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics",
    super := "Object",
    interfaces := #["StoreFrontUsersStatisticsInterface"],
    isInterface := false,
    fields := #[("totalNumberOfUsers", JV.null), ("totalUsersByRoleHashMap", JV.null)],
    statics := #[],
    methods := #[
        ("getNewTotal_1", #["UserRole"], false, m_getNewTotal_1), 
        ("getNumberOfUsers_0", #[], false, m_getNumberOfUsers_0), 
        ("getNumberOfUsersByRole_1", #["String"], false, m_getNumberOfUsersByRole_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["StoreFrontInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontUsersStatistics


