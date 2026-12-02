-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.data
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformStoreDocument

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TransformStoreDocument" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_weblisketSession : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformHttpRequestDocument" this #[l_pageContext, l_weblisketSession]
    let _ <- jfields this
    try
        let mut l_storeName : JV := (<- JR.call l_weblisketSession "getStoreName_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_TransformStoreDocument") "putF_3" #[(<- JR.concat (JV.str "Using Session StoreName: ") l_storeName), this, (<- JR.getField (<- JR.getInherited this "TransformStoreDocument" "commonStrings") "CONSTRUCTOR")])
            pure ()
        let _ := (<- JR.call (<- JR.callInherited this "TransformStoreDocument" "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call (<- JR.callStatic "StoreFrontViewFactory" "getInstance_1" #[l_storeName]) "toXmlNode_1" #[(<- JR.callInherited this "TransformStoreDocument" "getDoc_0" #[])])])
        let _ := (<- JR.call (<- JR.callInherited this "TransformStoreDocument" "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call (<- JR.new "RequestParams" #[(<- JR.call l_pageContext "getRequest_0" #[])]) "toXmlNode_1" #[(<- JR.callInherited this "TransformStoreDocument" "getDoc_0" #[])])])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransformStoreDocument") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformStoreDocument" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "TransformStoreDocument" "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformHttpRequestDocument" this #[l_searchRequest]
    let _ <- jfields this
    try
        let _ := (<- JR.call (<- JR.callInherited this "TransformStoreDocument" "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call (<- JR.callStatic "StoreFrontViewFactory" "getInstance_1" #[(<- JR.call (<- JR.call l_searchRequest "getStoreFront_0" #[]) "getName_0" #[])]) "toXmlNode_1" #[(<- JR.callInherited this "TransformStoreDocument" "getDoc_0" #[])])])
        let _ := (<- JR.call (<- JR.callInherited this "TransformStoreDocument" "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call (<- JR.call l_searchRequest "getParams_0" #[]) "getParamsNode_1" #[(<- JR.callInherited this "TransformStoreDocument" "getDoc_0" #[])])])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_TransformStoreDocument") "put_4" #[(<- JR.getField (<- JR.getInherited this "TransformStoreDocument" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "TransformStoreDocument" "commonStrings") "CONSTRUCTOR"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure this

initialize JR.registerClass {
    name := "TransformStoreDocument",
    javaName := "org.allbinary.logic.visual.transform.data.TransformStoreDocument",
    super := "TransformHttpRequestDocument",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TransformStoreDocument", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["PageContext", "WeblisketSession"], false, jinit_2), 
        ("jinit_1", #["SearchRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformStoreDocument


