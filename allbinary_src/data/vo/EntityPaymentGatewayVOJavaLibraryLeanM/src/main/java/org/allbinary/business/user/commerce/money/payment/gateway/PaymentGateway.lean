-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGateway

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_empty : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "storeName" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[])])
    JR.setField this "name" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[])])
    JR.setField this "enable" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE") "toString_0" #[])])])
    JR.setField this "paymentMethod" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentData" "METHOD") "toString_0" #[])])])
    JR.setField this "mode" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "MODE") "toString_0" #[])])])
    JR.setField this "testProtocol" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPROTOCOL") "toString_0" #[])])])
    JR.setField this "testServer" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTSERVER") "toString_0" #[])])])
    JR.setField this "testPort" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPORT") "toString_0" #[])])])
    JR.setField this "testPath" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPATH") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "testPath") JV.null) then
        JR.setField this "testPath" l_empty
        pure ()
    JR.setField this "serverProtocol" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPROTOCOL") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "serverProtocol") JV.null) then
        JR.setField this "serverProtocol" l_empty
        pure ()
    JR.setField this "server" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVER") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "server") JV.null) then
        JR.setField this "server" l_empty
        pure ()
    JR.setField this "serverPort" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPORT") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "serverPort") JV.null) then
        JR.setField this "serverPort" l_empty
        pure ()
    JR.setField this "serverPath" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPATH") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "serverPath") JV.null) then
        JR.setField this "serverPath" l_empty
        pure ()
    JR.setField this "userName" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserData" "USERNAME") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "userName") JV.null) then
        JR.setField this "userName" l_empty
        pure ()
    JR.setField this "password" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "UserData" "PASSWORD") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "password") JV.null) then
        JR.setField this "password" l_empty
        pure ()
    JR.setField this "timeout" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TIMEOUT") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "timeout") JV.null) then
        JR.setField this "timeout" l_empty
        pure ()
    JR.setField this "proxyProtocol" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPROTOCOL") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyProtocol") JV.null) then
        JR.setField this "proxyProtocol" l_empty
        pure ()
    JR.setField this "proxyServer" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYSERVER") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyServer") JV.null) then
        JR.setField this "proxyServer" l_empty
        pure ()
    JR.setField this "proxyPort" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPORT") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyPort") JV.null) then
        JR.setField this "proxyPort" l_empty
        pure ()
    JR.setField this "proxyPath" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPATH") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyPath") JV.null) then
        JR.setField this "proxyPath" l_empty
        pure ()
    JR.setField this "proxyUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYUSERNAME") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyUserName") JV.null) then
        JR.setField this "proxyUserName" l_empty
        pure ()
    JR.setField this "proxyPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPASSWORD") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyPassword") JV.null) then
        JR.setField this "proxyPassword" l_empty
        pure ()
    JR.setField this "proxyTimeout" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYTIMEOUT") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "proxyTimeout") JV.null) then
        JR.setField this "proxyTimeout" l_empty
        pure ()
    JR.setField this "special1" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special1") JV.null) then
        JR.setField this "special1" l_empty
        pure ()
    JR.setField this "special2" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special2") JV.null) then
        JR.setField this "special2" l_empty
        pure ()
    JR.setField this "special3" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special3") JV.null) then
        JR.setField this "special3" l_empty
        pure ()
    JR.setField this "special4" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special4") JV.null) then
        JR.setField this "special4" l_empty
        pure ()
    JR.setField this "special5" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special5") JV.null) then
        JR.setField this "special5" l_empty
        pure ()
    JR.setField this "special6" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special6") JV.null) then
        JR.setField this "special6" l_empty
        pure ()
    JR.setField this "special7" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special7") JV.null) then
        JR.setField this "special7" l_empty
        pure ()
    JR.setField this "special8" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special8") JV.null) then
        JR.setField this "special8" l_empty
        pure ()
    JR.setField this "special9" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL9") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "special9") JV.null) then
        JR.setField this "special9" l_empty
        pure ()
    JR.setField this "lastModified" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "lastModified") JV.null) then
        JR.setField this "lastModified" l_empty
        pure ()
    JR.setField this "timeEntered" (<- JR.call l_hashMap "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "TIMECREATED") "toString_0" #[])])
    if JR.truth (<- JR.eq (<- JR.getField this "timeEntered") JV.null) then
        JR.setField this "timeEntered" l_empty
        pure ()
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getEnable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "enable")


def m_getPaymentMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "paymentMethod")


def m_getMode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mode")


def m_getTestProtocol_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testProtocol")


def m_getTestServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testServer")


def m_getTestPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testPort")


def m_getTestPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "testPath")


def m_getServerProtocol_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serverProtocol")


def m_getServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "server")


def m_getServerPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serverPort")


def m_getServerPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "serverPath")


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "password")


def m_getProxyProtocol_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyProtocol")


def m_getProxyServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyServer")


def m_getProxyPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyPath")


def m_getProxyPort_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyPort")


def m_getProxyUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyUserName")


def m_getProxyPassword_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyPassword")


def m_getTimeout_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeout")


def m_getProxyTimeout_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "proxyTimeout")


def m_getSpecial1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special1")


def m_getSpecial2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special2")


def m_getSpecial3_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special3")


def m_getSpecial4_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special4")


def m_getSpecial5_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special5")


def m_getSpecial6_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special6")


def m_getSpecial7_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special7")


def m_getSpecial8_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special8")


def m_getSpecial9_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "special9")


def m_getLastModified_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "lastModified")


def m_getTimeEntered_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeEntered")


def m_setEnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "enable" l_value
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setPaymentMethod_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "paymentMethod" l_value
    pure JV.null


def m_setMode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "mode" l_value
    pure JV.null


def m_setTestProtocol_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testProtocol" l_value
    pure JV.null


def m_setTestServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testServer" l_value
    pure JV.null


def m_setTestPort_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testPort" l_value
    pure JV.null


def m_setTestPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "testPath" l_value
    pure JV.null


def m_setServerProtocol_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "serverProtocol" l_value
    pure JV.null


def m_setServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "server" l_value
    pure JV.null


def m_setServerPort_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "serverPort" l_value
    pure JV.null


def m_setServerPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "serverPath" l_value
    pure JV.null


def m_setTimeout_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "timeout" l_value
    pure JV.null


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_value
    pure JV.null


def m_setPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "password" l_value
    pure JV.null


def m_setProxyProtocol_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyProtocol" l_value
    pure JV.null


def m_setProxyServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyServer" l_value
    pure JV.null


def m_setProxyPort_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyPort" l_value
    pure JV.null


def m_setProxyPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyPath" l_value
    pure JV.null


def m_setProxyUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyUserName" l_value
    pure JV.null


def m_setProxyPassword_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyPassword" l_value
    pure JV.null


def m_setProxyTimeout_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "proxyTimeout" l_value
    pure JV.null


def m_setSpecial1_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special1" l_value
    pure JV.null


def m_setSpecial2_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special2" l_value
    pure JV.null


def m_setSpecial3_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special3" l_value
    pure JV.null


def m_setSpecial4_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special4" l_value
    pure JV.null


def m_setSpecial5_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special5" l_value
    pure JV.null


def m_setSpecial6_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special6" l_value
    pure JV.null


def m_setSpecial7_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special7" l_value
    pure JV.null


def m_setSpecial8_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special8" l_value
    pure JV.null


def m_setSpecial9_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "special9" l_value
    pure JV.null


def m_setLastModified_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "lastModified" l_value
    pure JV.null


def m_setTimeEntered_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "timeEntered" l_value
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "toHashMap_1" #[(JV.bool true)])


def m_toHashMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isEncrypted : JV := (JR.arg jargs 0)
    let mut l_paymentGatewayHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "ENABLE"), (<- JR.getField this "enable")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME") "toString_0" #[]), (<- JR.getField this "storeName")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "NAME") "toString_0" #[]), (<- JR.call this "getName_0" #[])])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentData" "METHOD") "toString_0" #[]), (<- JR.getField this "paymentMethod")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "MODE") "toString_0" #[]), (<- JR.getField this "mode")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPROTOCOL") "toString_0" #[]), (<- JR.getField this "testProtocol")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTSERVER") "toString_0" #[]), (<- JR.getField this "testServer")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPORT") "toString_0" #[]), (<- JR.getField this "testPort")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TESTPATH") "toString_0" #[]), (<- JR.getField this "testPath")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPROTOCOL") "toString_0" #[]), (<- JR.getField this "serverProtocol")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVER") "toString_0" #[]), (<- JR.getField this "server")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPORT") "toString_0" #[]), (<- JR.getField this "serverPort")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SERVERPATH") "toString_0" #[]), (<- JR.getField this "serverPath")])
    if JR.truth l_isEncrypted then
        let mut l_superCrypt : JV := (<- JR.new "SuperCrypt" #[(<- JR.getStatic "PaymentGatewayData" "CRYPTNUM")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "USERNAME") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "userName")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "PASSWORD") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "password")])])
        pure ()
    else
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "USERNAME") "toString_0" #[]), (<- JR.getField this "userName")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "UserData" "PASSWORD") "toString_0" #[]), (<- JR.getField this "password")])
        pure ()
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "TIMEOUT") "toString_0" #[]), (<- JR.getField this "timeout")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPROTOCOL") "toString_0" #[]), (<- JR.getField this "proxyProtocol")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYSERVER") "toString_0" #[]), (<- JR.getField this "proxyServer")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPORT") "toString_0" #[]), (<- JR.getField this "proxyPort")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPATH") "toString_0" #[]), (<- JR.getField this "proxyPath")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYUSERNAME") "toString_0" #[]), (<- JR.getField this "proxyUserName")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYPASSWORD") "toString_0" #[]), (<- JR.getField this "proxyPassword")])
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "PROXYTIMEOUT") "toString_0" #[]), (<- JR.getField this "proxyTimeout")])
    if JR.truth l_isEncrypted then
        let mut l_superCrypt : JV := (<- JR.new "SuperCrypt" #[(<- JR.getStatic "PaymentGatewayData" "CRYPTNUM")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special1")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special2")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special3")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special4")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special5")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special6")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special7")])])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[]), (<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special8")])])
        pure ()
    else
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL1") "toString_0" #[]), (<- JR.getField this "special1")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL2") "toString_0" #[]), (<- JR.getField this "special2")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL3") "toString_0" #[]), (<- JR.getField this "special3")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL4") "toString_0" #[]), (<- JR.getField this "special4")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL5") "toString_0" #[]), (<- JR.getField this "special5")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL6") "toString_0" #[]), (<- JR.getField this "special6")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL7") "toString_0" #[]), (<- JR.getField this "special7")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL8") "toString_0" #[]), (<- JR.getField this "special8")])
        let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getStatic "PaymentGatewayData" "SPECIAL9") "toString_0" #[]), (<- JR.getField this "special9")])
        pure ()
    let _ := (<- JR.call l_paymentGatewayHashMap "put_2" #[(<- JR.call (<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED") "toString_0" #[]), (<- JR.getField this "lastModified")])
    return l_paymentGatewayHashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "toVector_1" #[(JV.bool true)])


def m_toVector_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isEncrypted : JV := (JR.arg jargs 0)
    let mut l_updateVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "enable")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "storeName")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call this "getName_0" #[])])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "paymentMethod")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "mode")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "testProtocol")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "testServer")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "testPort")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "testPath")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "serverProtocol")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "server")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "serverPort")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "serverPath")])
    if JR.truth l_isEncrypted then
        let mut l_superCrypt : JV := (<- JR.new "SuperCrypt" #[(<- JR.getStatic "PaymentGatewayData" "CRYPTNUM")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "userName")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "password")])])
        pure ()
    else
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "userName")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "password")])
        pure ()
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "timeout")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyProtocol")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyServer")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyPort")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyPath")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyUserName")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyPassword")])
    let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "proxyTimeout")])
    if JR.truth l_isEncrypted then
        let mut l_superCrypt : JV := (<- JR.new "SuperCrypt" #[(<- JR.getStatic "PaymentGatewayData" "CRYPTNUM")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special1")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special2")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special3")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special4")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special5")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special6")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special7")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special8")])])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.call l_superCrypt "encrypt_1" #[(<- JR.getField this "special9")])])
        pure ()
    else
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special1")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special2")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special3")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special4")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special5")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special6")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special7")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special8")])
        let _ := (<- JR.call l_updateVector "add_1" #[(<- JR.getField this "special9")])
        pure ()
    return l_updateVector


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "PaymentGatewayPrimaryKey" #[(<- JR.call this "getStoreName_0" #[]), (<- JR.call this "getName_0" #[])])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "PaymentGateway",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway",
    super := "Object",
    interfaces := #["PaymentGatewayInterface"],
    isInterface := false,
    fields := #[("storeName", JV.null), ("name", JV.null), ("enable", JV.null), ("paymentMethod", JV.null), ("mode", JV.null), ("testProtocol", JV.null), ("testServer", JV.null), ("testPort", JV.null), ("testPath", JV.null), ("serverProtocol", JV.null), ("server", JV.null), ("serverPort", JV.null), ("serverPath", JV.null), ("timeout", JV.null), ("userName", JV.null), ("password", JV.null), ("proxyProtocol", JV.null), ("proxyServer", JV.null), ("proxyPort", JV.null), ("proxyPath", JV.null), ("proxyUserName", JV.null), ("proxyPassword", JV.null), ("proxyTimeout", JV.null), ("special1", JV.null), ("special2", JV.null), ("special3", JV.null), ("special4", JV.null), ("special5", JV.null), ("special6", JV.null), ("special7", JV.null), ("special8", JV.null), ("special9", JV.null), ("lastModified", JV.null), ("timeEntered", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getEnable_0", #[], false, m_getEnable_0), 
        ("getPaymentMethod_0", #[], false, m_getPaymentMethod_0), 
        ("getMode_0", #[], false, m_getMode_0), 
        ("getTestProtocol_0", #[], false, m_getTestProtocol_0), 
        ("getTestServer_0", #[], false, m_getTestServer_0), 
        ("getTestPort_0", #[], false, m_getTestPort_0), 
        ("getTestPath_0", #[], false, m_getTestPath_0), 
        ("getServerProtocol_0", #[], false, m_getServerProtocol_0), 
        ("getServer_0", #[], false, m_getServer_0), 
        ("getServerPort_0", #[], false, m_getServerPort_0), 
        ("getServerPath_0", #[], false, m_getServerPath_0), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getPassword_0", #[], false, m_getPassword_0), 
        ("getProxyProtocol_0", #[], false, m_getProxyProtocol_0), 
        ("getProxyServer_0", #[], false, m_getProxyServer_0), 
        ("getProxyPath_0", #[], false, m_getProxyPath_0), 
        ("getProxyPort_0", #[], false, m_getProxyPort_0), 
        ("getProxyUserName_0", #[], false, m_getProxyUserName_0), 
        ("getProxyPassword_0", #[], false, m_getProxyPassword_0), 
        ("getTimeout_0", #[], false, m_getTimeout_0), 
        ("getProxyTimeout_0", #[], false, m_getProxyTimeout_0), 
        ("getSpecial1_0", #[], false, m_getSpecial1_0), 
        ("getSpecial2_0", #[], false, m_getSpecial2_0), 
        ("getSpecial3_0", #[], false, m_getSpecial3_0), 
        ("getSpecial4_0", #[], false, m_getSpecial4_0), 
        ("getSpecial5_0", #[], false, m_getSpecial5_0), 
        ("getSpecial6_0", #[], false, m_getSpecial6_0), 
        ("getSpecial7_0", #[], false, m_getSpecial7_0), 
        ("getSpecial8_0", #[], false, m_getSpecial8_0), 
        ("getSpecial9_0", #[], false, m_getSpecial9_0), 
        ("getLastModified_0", #[], false, m_getLastModified_0), 
        ("getTimeEntered_0", #[], false, m_getTimeEntered_0), 
        ("setEnable_1", #["String"], false, m_setEnable_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setPaymentMethod_1", #["String"], false, m_setPaymentMethod_1), 
        ("setMode_1", #["String"], false, m_setMode_1), 
        ("setTestProtocol_1", #["String"], false, m_setTestProtocol_1), 
        ("setTestServer_1", #["String"], false, m_setTestServer_1), 
        ("setTestPort_1", #["String"], false, m_setTestPort_1), 
        ("setTestPath_1", #["String"], false, m_setTestPath_1), 
        ("setServerProtocol_1", #["String"], false, m_setServerProtocol_1), 
        ("setServer_1", #["String"], false, m_setServer_1), 
        ("setServerPort_1", #["String"], false, m_setServerPort_1), 
        ("setServerPath_1", #["String"], false, m_setServerPath_1), 
        ("setTimeout_1", #["String"], false, m_setTimeout_1), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setPassword_1", #["String"], false, m_setPassword_1), 
        ("setProxyProtocol_1", #["String"], false, m_setProxyProtocol_1), 
        ("setProxyServer_1", #["String"], false, m_setProxyServer_1), 
        ("setProxyPort_1", #["String"], false, m_setProxyPort_1), 
        ("setProxyPath_1", #["String"], false, m_setProxyPath_1), 
        ("setProxyUserName_1", #["String"], false, m_setProxyUserName_1), 
        ("setProxyPassword_1", #["String"], false, m_setProxyPassword_1), 
        ("setProxyTimeout_1", #["String"], false, m_setProxyTimeout_1), 
        ("setSpecial1_1", #["String"], false, m_setSpecial1_1), 
        ("setSpecial2_1", #["String"], false, m_setSpecial2_1), 
        ("setSpecial3_1", #["String"], false, m_setSpecial3_1), 
        ("setSpecial4_1", #["String"], false, m_setSpecial4_1), 
        ("setSpecial5_1", #["String"], false, m_setSpecial5_1), 
        ("setSpecial6_1", #["String"], false, m_setSpecial6_1), 
        ("setSpecial7_1", #["String"], false, m_setSpecial7_1), 
        ("setSpecial8_1", #["String"], false, m_setSpecial8_1), 
        ("setSpecial9_1", #["String"], false, m_setSpecial9_1), 
        ("setLastModified_1", #["String"], false, m_setLastModified_1), 
        ("setTimeEntered_1", #["String"], false, m_setTimeEntered_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toHashMap_1", #["boolean"], false, m_toHashMap_1), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toVector_1", #["boolean"], false, m_toVector_1), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGateway


