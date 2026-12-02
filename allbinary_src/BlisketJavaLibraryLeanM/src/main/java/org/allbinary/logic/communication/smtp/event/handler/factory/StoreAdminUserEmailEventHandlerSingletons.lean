-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event.handler.factory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreAdminUserEmailEventHandlerSingletons

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "userEmailEventHandlerHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreAdminUserEmailEventHandlerSingletons" "instance" (<- JR.new "StoreAdminUserEmailEventHandlerSingletons" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreAdminUserEmailEventHandlerSingletons" "instance")


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventNameData : JV := (JR.arg jargs 0)
    let mut l_abeClientInformation : JV := (JR.arg jargs 1)
    let mut l_storeFrontInterface : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
        pure ()
    let mut l_userEmailEventHandler : JV := (<- JR.call (<- JR.getField this "userEmailEventHandlerHashMap") "get_1" #[l_userEmailEventNameData])
    if JR.truth (<- JR.eq l_userEmailEventHandler JV.null) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Creating New Named UserEmailEventHandler"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        let mut l_userVector : JV := (<- JR.call (<- JR.callStatic "UserEntityFactory" "getInstance_0" #[]) "getStoreManagers_1" #[l_storeFrontInterface])
        let mut l_newUserEmailEventHandler : JV := (<- JR.call (<- JR.callStatic "EmailEventHandlerUtil" "getInstance_0" #[]) "getEventHandler_3" #[l_abeClientInformation, l_userEmailEventNameData, l_userVector])
        let _ := (<- JR.call (<- JR.getField this "userEmailEventHandlerHashMap") "put_2" #[l_userEmailEventNameData, l_newUserEmailEventHandler])
        return l_newUserEmailEventHandler
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Returning existing UserEmailEventHandler"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        return l_userEmailEventHandler
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "EMAILLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreAdminUserEmailEventHandlerSingletons",
    javaName := "org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("userEmailEventHandlerHashMap", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_3", #["UserEmailEventNameData", "AbeClientInformationInterface", "StoreFrontInterface"], false, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreAdminUserEmailEventHandlerSingletons


