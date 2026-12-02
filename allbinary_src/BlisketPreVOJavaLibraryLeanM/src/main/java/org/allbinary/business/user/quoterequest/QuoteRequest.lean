-- Generated Code Do Not Modify
-- package org.allbinary.business.user.quoterequest
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteRequest

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "userName") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "userName") "length_0" #[]) (JV.int 4)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "userName") "length_0" #[]) (JV.int 250)))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "projectInfo") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "projectInfo") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "projectInfo") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "userComments") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "userComments") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "userComments") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "budget") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "budget") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "budget") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "timeFrame") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "timeFrame") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "timeFrame") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            l_valid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "comments") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "comments") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "comments") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            l_valid := (JV.bool false)
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "userName") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "userName") "length_0" #[]) (JV.int 4)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "userName") "length_0" #[]) (JV.int 250)))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a User Name with more than 4 characters.<br>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "projectInfo") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "projectInfo") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "projectInfo") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Please enter Project Info with less than ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " characters.<br>"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "userComments") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "userComments") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "userComments") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Please enter User Comments with less than ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " characters.<br>"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "budget") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "budget") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "budget") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Please enter Budget with less than ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " characters.<br>"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "timeFrame") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "timeFrame") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "timeFrame") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Please enter time frame with less than ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " characters.<br>"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.getField this "comments") JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "comments") "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "comments") "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Please enter comments with less than ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " characters.<br>"))])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_values : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "id")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "userName")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "projectInfo")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "userComments")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "budget")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "timeFrame")])
    let _ := (<- JR.call l_values "add_1" #[(<- JR.getField this "comments")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    let _ := (<- JR.call l_values "add_1" #[l_time])
    return l_values


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_quoteRequestData : JV := (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[])
    let mut l_values : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getStatic "UserData" "USERNAME"), (<- JR.getField this "userName")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField l_quoteRequestData "PROJECT_INFO"), (<- JR.getField this "projectInfo")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField l_quoteRequestData "CUSTOMER_COMMENTS"), (<- JR.getField this "userComments")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField l_quoteRequestData "BUDGET"), (<- JR.getField this "budget")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField l_quoteRequestData "TIMEFRAME"), (<- JR.getField this "timeFrame")])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField l_quoteRequestData "COMMENTS"), (<- JR.getField this "comments")])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_values "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_values


def m_setUserName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userName" l_value
    pure JV.null


def m_setProjectInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "projectInfo" l_value
    pure JV.null


def m_setUserComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "userComments" l_value
    pure JV.null


def m_setBudget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "budget" l_value
    pure JV.null


def m_setTimeFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "timeFrame" l_value
    pure JV.null


def m_setComments_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "comments" l_value
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    if JR.truth (<- JR.eq (<- JR.getField this "comments") JV.null) then
        JR.setField this "comments" (<- JR.getField l_stringUtil "EMPTY_STRING")
        pure ()
    pure JV.null


def m_getUserName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userName")


def m_getProjectInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "projectInfo")


def m_getUserComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "userComments")


def m_getBudget_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "budget")


def m_getTimeFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "timeFrame")


def m_getComments_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "comments")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_userName : JV := (JR.arg jargs 0)
    let mut l_request : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_quoteRequestData : JV := (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[])
    JR.setField this "id" (<- JR.call (<- JR.new "QuoteRequestIdGenerator" #[]) "getNext_0" #[])
    let _ := (<- JR.call this "setUserName_1" #[l_userName])
    let _ := (<- JR.call this "setProjectInfo_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getField l_quoteRequestData "PROJECT_INFO")])])
    let _ := (<- JR.call this "setUserComments_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getField l_quoteRequestData "CUSTOMER_COMMENTS")])])
    let _ := (<- JR.call this "setBudget_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getField l_quoteRequestData "BUDGET")])])
    let _ := (<- JR.call this "setTimeFrame_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getField l_quoteRequestData "TIMEFRAME")])])
    let _ := (<- JR.call this "setComments_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getField l_quoteRequestData "COMMENTS")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created with: ") (<- JR.call this "toHashMap_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_quoteRequestData : JV := (<- JR.callStatic "QuoteRequestData" "getInstance_0" #[])
    JR.setField this "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "ID")])
    let _ := (<- JR.call this "setUserName_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "UserData" "USERNAME")])])
    let _ := (<- JR.call this "setProjectInfo_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "PROJECT_INFO")])])
    let _ := (<- JR.call this "setUserComments_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "CUSTOMER_COMMENTS")])])
    let _ := (<- JR.call this "setBudget_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "BUDGET")])])
    let _ := (<- JR.call this "setTimeFrame_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "TIMEFRAME")])])
    let _ := (<- JR.call this "setComments_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_quoteRequestData "COMMENTS")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created with: ") (<- JR.call this "toHashMap_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "QuoteRequest",
    javaName := "org.allbinary.business.user.quoterequest.QuoteRequest",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("id", JV.null), ("userName", JV.null), ("projectInfo", JV.null), ("userComments", JV.null), ("budget", JV.null), ("timeFrame", JV.null), ("comments", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("setUserName_1", #["String"], false, m_setUserName_1), 
        ("setProjectInfo_1", #["String"], false, m_setProjectInfo_1), 
        ("setUserComments_1", #["String"], false, m_setUserComments_1), 
        ("setBudget_1", #["String"], false, m_setBudget_1), 
        ("setTimeFrame_1", #["String"], false, m_setTimeFrame_1), 
        ("setComments_1", #["String"], false, m_setComments_1), 
        ("getUserName_0", #[], false, m_getUserName_0), 
        ("getProjectInfo_0", #[], false, m_getProjectInfo_0), 
        ("getUserComments_0", #[], false, m_getUserComments_0), 
        ("getBudget_0", #[], false, m_getBudget_0), 
        ("getTimeFrame_0", #[], false, m_getTimeFrame_0), 
        ("getComments_0", #[], false, m_getComments_0), 
        ("jinit_2", #["String", "HttpServletRequest"], false, jinit_2), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteRequest


