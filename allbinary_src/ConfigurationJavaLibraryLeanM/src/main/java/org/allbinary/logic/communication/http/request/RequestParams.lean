-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RequestParams

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "KEY" (JV.str "Key: ")
    JR.setField this "VALUE" (JV.str " Value: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setMap_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    JR.setField this "map" l_map
    pure JV.null


def m_getMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "map")


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_node : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "RequestData" "REQUEST")])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_keys : JV := (<- JR.call (<- JR.getField this "map") "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i l_size)) then break
                let mut l_key : JV := (<- JR.aget l_keyArray l_i)
                let mut l_values : JV := (<- JR.call (<- JR.getField this "map") "get_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "KEY")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_key])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "VALUE")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.aget l_values (JV.int 0))])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "toXmlNode(document)")])
                let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_document, (<- JR.getStatic "RequestData" "PARAMETER"), (<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))])])])
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        return l_node
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "toXmlNode(document)"), l_e])
            return JV.null
        else
            throw jex0
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_keys : JV := (<- JR.call (<- JR.getField this "map") "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_key : JV := (<- JR.aget l_keyArray l_i)
            let mut l_values : JV := (<- JR.call (<- JR.getField this "map") "get_1" #[l_key])
            let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))])])
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "RequestParams: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "map") "toString_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\ntoHashMap: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_hashMap "toString_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "toHashMap()")])
    return l_hashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "New RequestParams Size: 0"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "map" (<- JR.call l_request "getParameterMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "RequestParams Size: ") (<- JR.call (<- JR.call (<- JR.call this "getMap_0" #[]) "keySet_0" #[]) "size_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this


def jinit_1_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "map" (<- JR.call (<- JR.call l_pageContext "getRequest_0" #[]) "getParameterMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Request Params Size: ") (<- JR.call (<- JR.call (<- JR.call this "getMap_0" #[]) "keySet_0" #[]) "size_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "RequestParams",
    javaName := "org.allbinary.logic.communication.http.request.RequestParams",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("map", JV.null), ("KEY", JV.null), ("VALUE", JV.null)],
    statics := #[],
    methods := #[
        ("setMap_1", #["Map"], false, m_setMap_1), 
        ("getMap_0", #[], false, m_getMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["PageContext"], false, jinit_1_PageContext)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RequestParams


