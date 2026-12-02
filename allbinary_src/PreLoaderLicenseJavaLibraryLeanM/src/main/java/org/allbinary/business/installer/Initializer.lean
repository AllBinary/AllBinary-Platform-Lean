-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Initializer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    try
        let mut l_initializerData : JV := (<- JR.callStatic "InitializerData" "getInstance_0" #[])
        JR.setField this "userJdbcDriver" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERJDBCDRIVER")])
        JR.setField this "userName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERNAME")])
        JR.setField this "userUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERUSERNAME")])
        JR.setField this "userPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERPASSWORD")])
        JR.setField this "userSchema" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERSCHEMA")])
        JR.setField this "userServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERSERVER")])
        JR.setField this "userPort" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "CUSTOMERPORT")])
        JR.setField this "historyJdbcDriver" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYJDBCDRIVER")])
        JR.setField this "historyName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYNAME")])
        JR.setField this "historyUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYUSERNAME")])
        JR.setField this "historyPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYPASSWORD")])
        JR.setField this "historySchema" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYSCHEMA")])
        JR.setField this "historyServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYSERVER")])
        JR.setField this "historyPort" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "HISTORYPORT")])
        JR.setField this "logJdbcDriver" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGJDBCDRIVER")])
        JR.setField this "logName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGNAME")])
        JR.setField this "logUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGUSERNAME")])
        JR.setField this "logPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGPASSWORD")])
        JR.setField this "logSchema" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGSCHEMA")])
        JR.setField this "logServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGSERVER")])
        JR.setField this "logPort" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "LOGPORT")])
        JR.setField this "inventoryJdbcDriver" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYJDBCDRIVER")])
        JR.setField this "inventoryName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYNAME")])
        JR.setField this "inventoryUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYUSERNAME")])
        JR.setField this "inventoryPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYPASSWORD")])
        JR.setField this "inventorySchema" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYSCHEMA")])
        JR.setField this "inventoryServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYSERVER")])
        JR.setField this "inventoryPort" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "INVENTORYPORT")])
        JR.setField this "staticPagesJdbcDriver" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESJDBCDRIVER")])
        JR.setField this "staticPagesName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESNAME")])
        JR.setField this "staticPagesUserName" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESUSERNAME")])
        JR.setField this "staticPagesPassword" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESPASSWORD")])
        JR.setField this "staticPagesSchema" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESSCHEMA")])
        JR.setField this "staticPagesServer" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESSERVER")])
        JR.setField this "staticPagesPort" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_initializerData "STATICPAGESPORT")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Unable to get form data"), this, (JV.str "getFormData()"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_isJdbcDriverValid_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jdbcDriverClassPathString : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.callStatic "Class" "forName_1" #[l_jdbcDriverClassPathString]) "newInstance_0" #[])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStrings "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isValid : JV := (JV.bool true)
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "userJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "userName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "userUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "userPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "historyJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "historyName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "historyUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "historyPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "logJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "logName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "logUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "logPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "inventoryJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "inventoryPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "staticPagesJdbcDriver")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "staticPagesName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "staticPagesUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "staticPagesPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        l_isValid := (JV.bool false)
        pure ()
    return l_isValid


def m_getJdbcDriverValidationInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jdbcDriver : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "The JDBC driver (")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_jdbcDriver])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str ") you have provided is not valid.<br/>")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getJdbcDriverSolutionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "1. A JDBC driver you specified is not in your classpath.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "2. The JDBC driver you specified does not exit.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution: Get a JDBC driver. <br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "3. The JDBC driver you specified is not valid.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution: Use a valid JDBC driver.<p/>")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getInvalidInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isJdbcDriversValid : JV := (JV.bool true)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "userJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.getField this "userJdbcDriver")])])
        pure ()
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "userName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "User db name should be < ") (<- JR.getStatic "Initializer" "MAXDB")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "userUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "User db username should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "userPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "User DB password should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "historyJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.getField this "historyJdbcDriver")])])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "historyName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "History db should be < ") (<- JR.getStatic "Initializer" "MAXDB")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "historyUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "History db username should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "historyPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "History db password should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "logJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.getField this "logJdbcDriver")])])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "logName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Log db should be < ") (<- JR.getStatic "Initializer" "MAXDB")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "logUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Log db username should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "logPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Log db password should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "inventoryJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.getField this "inventoryJdbcDriver")])])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventory db should be < ") (<- JR.getStatic "Initializer" "MAXDB")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "inventoryUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventory db username should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "inventoryPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Inventory DB password should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call this "isJdbcDriverValid_1" #[(<- JR.getField this "staticPagesJdbcDriver")])) then
        l_isJdbcDriversValid := (JV.bool false)
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverValidationInfo_1" #[(<- JR.getField this "staticPagesJdbcDriver")])])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "staticPagesName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAXDB")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Static Pages db should be < ") (<- JR.getStatic "Initializer" "MAXDB")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.getField this "staticPagesUserName"), (<- JR.getStatic "Initializer" "MIN"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Static Pages db username should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MIN")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidNotRequired_3" #[(<- JR.getField this "staticPagesPassword"), (<- JR.getStatic "Initializer" "MINPASSWORD"), (<- JR.getStatic "Initializer" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Static Pages DB password should be < ") (<- JR.getStatic "Initializer" "MAX")) (JV.str " and > ")) (<- JR.getStatic "Initializer" "MINPASSWORD")) (JV.str " characters in length.<br />"))])
        pure ()
    if JR.truth (JR.not l_isJdbcDriversValid) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getJdbcDriverSolutionInfo_0" #[])])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Creating DB connection files"), this, (JV.str "set()")])
    let mut l_userDbInitInfo : JV := (<- JR.new "UserDbInitInfo" #[(JV.bool false)])
    let _ := (<- JR.call l_userDbInitInfo "setJdbcDriver_1" #[(<- JR.getField this "userJdbcDriver")])
    let _ := (<- JR.call l_userDbInitInfo "setName_1" #[(<- JR.getField this "userName")])
    let _ := (<- JR.call l_userDbInitInfo "setUserName_1" #[(<- JR.getField this "userUserName")])
    let _ := (<- JR.call l_userDbInitInfo "setPassword_1" #[(<- JR.getField this "userPassword")])
    let _ := (<- JR.call l_userDbInitInfo "setSchema_1" #[(<- JR.getField this "userSchema")])
    let _ := (<- JR.call l_userDbInitInfo "setServer_1" #[(<- JR.getField this "userServer")])
    let _ := (<- JR.call l_userDbInitInfo "setPort_1" #[(<- JR.getField this "userPort")])
    let _ := (<- JR.call l_userDbInitInfo "setHasRead_1" #[(JV.bool true)])
    let _ := (<- JR.call l_userDbInitInfo "write_0" #[])
    let mut l_historyDbInitInfo : JV := (<- JR.new "HistoryDbInitInfo" #[(JV.bool false)])
    let _ := (<- JR.call l_historyDbInitInfo "setJdbcDriver_1" #[(<- JR.getField this "historyJdbcDriver")])
    let _ := (<- JR.call l_historyDbInitInfo "setName_1" #[(<- JR.getField this "historyName")])
    let _ := (<- JR.call l_historyDbInitInfo "setUserName_1" #[(<- JR.getField this "historyUserName")])
    let _ := (<- JR.call l_historyDbInitInfo "setPassword_1" #[(<- JR.getField this "historyPassword")])
    let _ := (<- JR.call l_historyDbInitInfo "setSchema_1" #[(<- JR.getField this "historySchema")])
    let _ := (<- JR.call l_historyDbInitInfo "setServer_1" #[(<- JR.getField this "historyServer")])
    let _ := (<- JR.call l_historyDbInitInfo "setPort_1" #[(<- JR.getField this "historyPort")])
    let _ := (<- JR.call l_historyDbInitInfo "setHasRead_1" #[(JV.bool true)])
    let _ := (<- JR.call l_historyDbInitInfo "write_0" #[])
    let mut l_logDbInitInfo : JV := (<- JR.new "LogDbInitInfo" #[(JV.bool false)])
    let _ := (<- JR.call l_logDbInitInfo "setJdbcDriver_1" #[(<- JR.getField this "logJdbcDriver")])
    let _ := (<- JR.call l_logDbInitInfo "setName_1" #[(<- JR.getField this "logName")])
    let _ := (<- JR.call l_logDbInitInfo "setUserName_1" #[(<- JR.getField this "logUserName")])
    let _ := (<- JR.call l_logDbInitInfo "setPassword_1" #[(<- JR.getField this "logPassword")])
    let _ := (<- JR.call l_logDbInitInfo "setSchema_1" #[(<- JR.getField this "logSchema")])
    let _ := (<- JR.call l_logDbInitInfo "setServer_1" #[(<- JR.getField this "logServer")])
    let _ := (<- JR.call l_logDbInitInfo "setPort_1" #[(<- JR.getField this "logPort")])
    let _ := (<- JR.call l_logDbInitInfo "setHasRead_1" #[(JV.bool true)])
    let _ := (<- JR.call l_logDbInitInfo "write_0" #[])
    let mut l_staticPagesDbInitInfo : JV := (<- JR.new "StaticPagesDbInitInfo" #[(JV.bool false)])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setJdbcDriver_1" #[(<- JR.getField this "staticPagesJdbcDriver")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setName_1" #[(<- JR.getField this "staticPagesName")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setUserName_1" #[(<- JR.getField this "staticPagesUserName")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setPassword_1" #[(<- JR.getField this "staticPagesPassword")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setSchema_1" #[(<- JR.getField this "staticPagesSchema")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setServer_1" #[(<- JR.getField this "staticPagesServer")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setPort_1" #[(<- JR.getField this "staticPagesPort")])
    let _ := (<- JR.call l_staticPagesDbInitInfo "setHasRead_1" #[(JV.bool true)])
    let _ := (<- JR.call l_staticPagesDbInitInfo "write_0" #[])
    let mut l_inventoryDbInitInfo : JV := (<- JR.new "InventoryDbInitInfo" #[(JV.bool false)])
    let _ := (<- JR.call l_inventoryDbInitInfo "setJdbcDriver_1" #[(<- JR.getField this "inventoryJdbcDriver")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setName_1" #[(<- JR.getField this "inventoryName")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setUserName_1" #[(<- JR.getField this "inventoryUserName")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setPassword_1" #[(<- JR.getField this "inventoryPassword")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setSchema_1" #[(<- JR.getField this "inventorySchema")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setServer_1" #[(<- JR.getField this "inventoryServer")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setPort_1" #[(<- JR.getField this "inventoryPort")])
    let _ := (<- JR.call l_inventoryDbInitInfo "setHasRead_1" #[(JV.bool true)])
    let _ := (<- JR.call l_inventoryDbInitInfo "write_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Created DB connection files"), this, (JV.str "set()")])
    pure JV.null


def jinit_1_Map (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_keys : JV := (<- JR.call l_map "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_key : JV := (<- JR.aget l_keyArray l_index)
            let mut l_values : JV := (<- JR.call l_map "get_1" #[l_key])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))])])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "key: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Value: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.aget l_values (JV.int 0))])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getFormData()")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_1" #[l_initHashMap])
    pure this

initialize JR.registerClass {
    name := "Initializer",
    javaName := "org.allbinary.business.installer.Initializer",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("userJdbcDriver", JV.null), ("userName", JV.null), ("userUserName", JV.null), ("userPassword", JV.null), ("userSchema", JV.null), ("userServer", JV.null), ("userPort", JV.null), ("historyJdbcDriver", JV.null), ("historyName", JV.null), ("historyUserName", JV.null), ("historyPassword", JV.null), ("historySchema", JV.null), ("historyServer", JV.null), ("historyPort", JV.null), ("logJdbcDriver", JV.null), ("logName", JV.null), ("logUserName", JV.null), ("logPassword", JV.null), ("logSchema", JV.null), ("logServer", JV.null), ("logPort", JV.null), ("inventoryJdbcDriver", JV.null), ("inventoryName", JV.null), ("inventoryUserName", JV.null), ("inventoryPassword", JV.null), ("inventorySchema", JV.null), ("inventoryServer", JV.null), ("inventoryPort", JV.null), ("staticPagesJdbcDriver", JV.null), ("staticPagesName", JV.null), ("staticPagesUserName", JV.null), ("staticPagesPassword", JV.null), ("staticPagesSchema", JV.null), ("staticPagesServer", JV.null), ("staticPagesPort", JV.null)],
    statics := #[("MAXDB", (JR.asI (JV.int 30))), ("MAX", (JR.asI (JV.int 16))), ("MIN", (JR.asI (JV.int 4))), ("MINPASSWORD", (JR.asI (JV.int 0)))],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isJdbcDriverValid_1", #["String"], false, m_isJdbcDriverValid_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("getJdbcDriverValidationInfo_1", #["String"], false, m_getJdbcDriverValidationInfo_1), 
        ("getJdbcDriverSolutionInfo_0", #[], false, m_getJdbcDriverSolutionInfo_0), 
        ("getInvalidInfo_0", #[], false, m_getInvalidInfo_0), 
        ("set_0", #[], false, m_set_0), 
        ("jinit_1", #["Map"], false, jinit_1_Map), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Initializer


