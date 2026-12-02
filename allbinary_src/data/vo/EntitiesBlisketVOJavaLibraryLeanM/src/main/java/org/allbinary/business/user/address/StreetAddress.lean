-- Generated Code Do Not Modify
-- package org.allbinary.business.user.address
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StreetAddress

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "isDefault" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created Address: \n") (<- JR.call this "toHashMap_0" #[])), this, (JV.str "log")])
        pure ()
    pure JV.null


def m_setId_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.arg jargs 0)
    JR.setField this "id" l_id
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    JR.setField this "name" l_name
    pure JV.null


def m_setStreet_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "street" l_value
    pure JV.null


def m_setCity_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "city" l_value
    pure JV.null


def m_setState_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "state" l_value
    pure JV.null


def m_setCode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "code" l_value
    pure JV.null


def m_setCountry_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "country" l_value
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getStreet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "street")


def m_getCity_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "city")


def m_getState_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "state")


def m_getCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "code")


def m_getCountry_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "country")


def m_getId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "id")


def m_isDefault_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isDefault")


def m_isEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.eq (<- JR.call this "getName_0" #[]) JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getName_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getStreet_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getStreet_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCity_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCity_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getState_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getState_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCode_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCode_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCountry_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCountry_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) then
        return (JV.bool true)
    return (JV.bool false)


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_EMPTY_STRING : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call this "getName_0" #[]) JV.null) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getName_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getStreet_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getStreet_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCity_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCity_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getState_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getState_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCode_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCode_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) (do pure (<- JR.eq (<- JR.call this "getCountry_0" #[]) JV.null))) (do pure (<- JR.eq (<- JR.call (<- JR.call this "getCountry_0" #[]) "compareTo_1" #[l_EMPTY_STRING]) (JV.int 0)))) then
        return (JV.bool false)
    return (JV.bool true)


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Address Failed To Validate - All fields must contain data.<br></br>")])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getName_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid name")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getStreet_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid street")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getCity_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid city")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getState_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid state")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getCode_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid zipcode")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isValidRequired_3" #[(<- JR.call this "getCountry_0" #[]), (<- JR.getStatic "StreetAddressData" "MIN"), (<- JR.getStatic "StreetAddressData" "MAX")])) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Please enter a valid country")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "<br></br>")])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "StreetAddressData" "FORM")])
        let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call this "toXmlNode_1" #[l_document])])
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGINGERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "toValidationInfoNode"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "ID"), (<- JR.getField this "id")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "NAME"), (<- JR.getField this "name")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "STREET"), (<- JR.getField this "street")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "CITY"), (<- JR.getField this "city")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "STATE"), (<- JR.getField this "state")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "CODE"), (<- JR.getField this "code")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "StreetAddressData" "COUNTRY"), (<- JR.getField this "country")])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    let mut l_keySet : JV := (<- JR.call l_hashMap "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "StreetAddressData" "ADDRESS")])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_name : JV := (<- JR.aget l_keyArray l_i)
            let mut l_value : JV := (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[l_name])])
            let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_name, l_value])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_node


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_nameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "name" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_nameNode])
    let mut l_streetNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "STREET"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "street" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_streetNode])
    let mut l_cityNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "CITY"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "city" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_cityNode])
    let mut l_stateNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "STATE"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "state" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_stateNode])
    let mut l_codeNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "CODE"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "code" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_codeNode])
    let mut l_countryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "StreetAddressData" "COUNTRY"), (<- JR.call l_node "getChildNodes_0" #[])])
    JR.setField this "country" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_countryNode])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_1_StreetAddress (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_streetAddress : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" (<- JR.call l_streetAddress "getId_0" #[])
    JR.setField this "name" (<- JR.call l_streetAddress "getName_0" #[])
    JR.setField this "street" (<- JR.call l_streetAddress "getStreet_0" #[])
    JR.setField this "city" (<- JR.call l_streetAddress "getCity_0" #[])
    JR.setField this "state" (<- JR.call l_streetAddress "getState_0" #[])
    JR.setField this "code" (<- JR.call l_streetAddress "getCode_0" #[])
    JR.setField this "country" (<- JR.call l_streetAddress "getCountry_0" #[])
    JR.setField this "isDefault" (<- JR.call l_streetAddress "isDefault_0" #[])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setId_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "ID")])])
    let _ := (<- JR.call this "setName_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "NAME")])])
    let _ := (<- JR.call this "setStreet_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "STREET")])])
    let _ := (<- JR.call this "setCity_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "CITY")])])
    let _ := (<- JR.call this "setState_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "STATE")])])
    let _ := (<- JR.call this "setCode_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "CODE")])])
    let _ := (<- JR.call this "setCountry_1" #[(<- JR.call l_request "getParameter_1" #[(<- JR.getStatic "StreetAddressData" "COUNTRY")])])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_street : JV := (JR.arg jargs 1)
    let mut l_city : JV := (JR.arg jargs 2)
    let mut l_state : JV := (JR.arg jargs 3)
    let mut l_code : JV := (JR.arg jargs 4)
    let mut l_country : JV := (JR.arg jargs 5)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "street" l_street
    JR.setField this "city" l_city
    JR.setField this "state" l_state
    JR.setField this "code" l_code
    JR.setField this "country" l_country
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_address : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "id" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "ID")])
    JR.setField this "name" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "NAME")])
    JR.setField this "street" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "STREET")])
    JR.setField this "city" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "CITY")])
    JR.setField this "state" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "STATE")])
    JR.setField this "code" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "CODE")])
    JR.setField this "country" (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "COUNTRY")])
    let mut l_def : JV := (<- JR.call l_address "get_1" #[(<- JR.getStatic "StreetAddressData" "DEFAULT")])
    if JR.truth (<- JR.cand (<- JR.ne l_def JV.null) (do pure (<- JR.eq (<- JR.call l_def "compareTo_1" #[(<- JR.getStatic "StreetAddressData" "DEFAULT")]) (JV.int 0)))) then
        JR.setField this "isDefault" (JV.bool true)
        pure ()
    else
        JR.setField this "isDefault" (JV.bool false)
        pure ()
    let _ := (<- JR.call this "log_0" #[])
    pure this

initialize JR.registerClass {
    name := "StreetAddress",
    javaName := "org.allbinary.business.user.address.StreetAddress",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("id", JV.null), ("name", JV.null), ("street", JV.null), ("city", JV.null), ("state", JV.null), ("code", JV.null), ("country", JV.null), ("isDefault", (JV.bool false))],
    statics := #[],
    methods := #[
        ("log_0", #[], false, m_log_0), 
        ("setId_1", #["String"], false, m_setId_1), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setStreet_1", #["String"], false, m_setStreet_1), 
        ("setCity_1", #["String"], false, m_setCity_1), 
        ("setState_1", #["String"], false, m_setState_1), 
        ("setCode_1", #["String"], false, m_setCode_1), 
        ("setCountry_1", #["String"], false, m_setCountry_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getStreet_0", #[], false, m_getStreet_0), 
        ("getCity_0", #[], false, m_getCity_0), 
        ("getState_0", #[], false, m_getState_0), 
        ("getCode_0", #[], false, m_getCode_0), 
        ("getCountry_0", #[], false, m_getCountry_0), 
        ("getId_0", #[], false, m_getId_0), 
        ("isDefault_0", #[], false, m_isDefault_0), 
        ("isEmpty_0", #[], false, m_isEmpty_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["StreetAddress"], false, jinit_1_StreetAddress), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_6", #["String", "String", "String", "String", "String", "String"], false, jinit_6), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StreetAddress


