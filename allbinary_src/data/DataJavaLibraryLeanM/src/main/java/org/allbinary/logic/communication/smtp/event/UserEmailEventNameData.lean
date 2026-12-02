-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.smtp.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserEmailEventNameData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UserEmailEventNameData" "userNameEvenNameHashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    JR.setStatic "UserEmailEventNameData" "INSTALLER" (<- JR.new "UserEmailEventNameData" #[(JV.str "Installer")])
    JR.setStatic "UserEmailEventNameData" "EXCEPTION" (<- JR.new "UserEmailEventNameData" #[(JV.str "Exception")])
    JR.setStatic "UserEmailEventNameData" "LOGGEDEXCEPTION" (<- JR.new "UserEmailEventNameData" #[(JV.str "Logged Exception")])
    JR.setStatic "UserEmailEventNameData" "ERROR" (<- JR.new "UserEmailEventNameData" #[(JV.str "Error")])
    JR.setStatic "UserEmailEventNameData" "OUTOFMEMORY" (<- JR.new "UserEmailEventNameData" #[(JV.str "Out Of Memory Error")])
    JR.setStatic "UserEmailEventNameData" "ADMINGENERATINGSTATICPAGES" (<- JR.new "UserEmailEventNameData" #[(JV.str "Admin Generating Static Pages")])
    JR.setStatic "UserEmailEventNameData" "STOREERROROCCURRED" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Error Occurred")])
    JR.setStatic "UserEmailEventNameData" "STOREOUTOFMEMORY" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Out Of Memory Error")])
    JR.setStatic "UserEmailEventNameData" "STORECREATED" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Created")])
    JR.setStatic "UserEmailEventNameData" "STOREOPENED" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Opened")])
    JR.setStatic "UserEmailEventNameData" "STORECLOSED" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Closed")])
    JR.setStatic "UserEmailEventNameData" "STOREGENERATINGSTATICPAGES" (<- JR.new "UserEmailEventNameData" #[(JV.str "Store Generating Static Pages")])
    JR.setStatic "UserEmailEventNameData" "PRODUCTISOUT" (<- JR.new "UserEmailEventNameData" #[(JV.str "Product Is Out")])
    JR.setStatic "UserEmailEventNameData" "PRODUCTISAVAILABLE" (<- JR.new "UserEmailEventNameData" #[(JV.str "Product Is Available")])
    JR.setStatic "UserEmailEventNameData" "PRODUCTISOLD" (<- JR.new "UserEmailEventNameData" #[(JV.str "Product Is Old")])
    JR.setStatic "UserEmailEventNameData" "PRODUCTISONSALE" (<- JR.new "UserEmailEventNameData" #[(JV.str "Product Is On Sale")])
    JR.setStatic "UserEmailEventNameData" "PRODUCTSALEISOVER" (<- JR.new "UserEmailEventNameData" #[(JV.str "Product Sale Is Over")])
    JR.setStatic "UserEmailEventNameData" "ORDERPREPROCESSING" (<- JR.new "UserEmailEventNameData" #[(<- JR.getStatic "OrderHistoryData" "PREPROCESSING")])
    JR.setStatic "UserEmailEventNameData" "ORDERPROCESSING" (<- JR.new "UserEmailEventNameData" #[(<- JR.getStatic "OrderHistoryData" "PROCESSING")])
    JR.setStatic "UserEmailEventNameData" "ORDERCANCELLED" (<- JR.new "UserEmailEventNameData" #[(<- JR.getStatic "OrderHistoryData" "CANCELLED")])
    JR.setStatic "UserEmailEventNameData" "ORDERPARTIALLYSHIPPED" (<- JR.new "UserEmailEventNameData" #[(<- JR.getStatic "OrderHistoryData" "PARTIALLYSHIPPED")])
    JR.setStatic "UserEmailEventNameData" "ORDERSHIPPED" (<- JR.new "UserEmailEventNameData" #[(<- JR.getStatic "OrderHistoryData" "SHIPPED")])
    JR.setStatic "UserEmailEventNameData" "QUOTEREQUEST" (<- JR.new "UserEmailEventNameData" #[(JV.str "Quote Request")])
    JR.setStatic "UserEmailEventNameData" "NEWPASSWORD" (<- JR.new "UserEmailEventNameData" #[(JV.str "New Password")])
    pure JV.null


def m_initNextId_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "eventNameId" (JR.asI (<- JR.getStatic "UserEmailEventNameData" "nextId"))
    JR.setStatic "UserEmailEventNameData" "nextId" (JR.inc (<- JR.getStatic "UserEmailEventNameData" "nextId"))
    pure JV.null


def m_isEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventNameString : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getStatic "UserEmailEventNameData" "userNameEvenNameHashMap") "containsKey_1" #[l_userEmailEventNameString])


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userEmailEventNameString : JV := (JR.arg jargs 0)
    let mut l_userEmailEventNameData : JV := (<- JR.call (<- JR.getStatic "UserEmailEventNameData" "userNameEvenNameHashMap") "get_1" #[l_userEmailEventNameString])
    if JR.truth (<- JR.eq l_userEmailEventNameData JV.null) then
        throw (<- JR.new "Exception" #[])
    else
        return l_userEmailEventNameData
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "eventHandlerName")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventHandlerName : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "eventHandlerName" l_eventHandlerName
    let _ := (<- JR.call this "initNextId_0" #[])
    let _ := (<- JR.call (<- JR.getStatic "UserEmailEventNameData" "userNameEvenNameHashMap") "put_2" #[(<- JR.getField this "eventHandlerName"), this])
    pure this

initialize JR.registerClass {
    name := "UserEmailEventNameData",
    javaName := "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("eventNameId", (JV.int 0)), ("eventHandlerName", JV.null)],
    statics := #[("userNameEvenNameHashMap", JV.null), ("nextId", (JR.asI (JV.int 0))), ("INSTALLER", JV.null), ("EXCEPTION", JV.null), ("LOGGEDEXCEPTION", JV.null), ("ERROR", JV.null), ("OUTOFMEMORY", JV.null), ("ADMINGENERATINGSTATICPAGES", JV.null), ("STOREERROROCCURRED", JV.null), ("STOREOUTOFMEMORY", JV.null), ("STORECREATED", JV.null), ("STOREOPENED", JV.null), ("STORECLOSED", JV.null), ("STOREGENERATINGSTATICPAGES", JV.null), ("PRODUCTISOUT", JV.null), ("PRODUCTISAVAILABLE", JV.null), ("PRODUCTISOLD", JV.null), ("PRODUCTISONSALE", JV.null), ("PRODUCTSALEISOVER", JV.null), ("ORDERPREPROCESSING", JV.null), ("ORDERPROCESSING", JV.null), ("ORDERCANCELLED", JV.null), ("ORDERPARTIALLYSHIPPED", JV.null), ("ORDERSHIPPED", JV.null), ("QUOTEREQUEST", JV.null), ("NEWPASSWORD", JV.null)],
    methods := #[
        ("initNextId_0", #[], false, m_initNextId_0), 
        ("isEvent_1", #["String"], false, m_isEvent_1), 
        ("getInstance_1", #["String"], true, m_getInstance_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserEmailEventNameData


