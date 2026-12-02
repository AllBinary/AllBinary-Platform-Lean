-- Generated Code Do Not Modify
-- package views.admin.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontComponent

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreFrontComponent" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreFrontComponent") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontComponent" "commonStrings") "EXCEPTION"), this, (JV.str "view"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "newStoreFrontInterface" (<- JR.new "StoreFront" #[(<- JR.call (<- JR.callInherited this "StoreFrontComponent" "getPageContext_0" #[]) "getRequest_0" #[])])
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "newStoreFrontInterface") "getName_0" #[]) JV.null) then
        let _ := (<- JR.call (<- JR.getField this "newStoreFrontInterface") "setName_1" #[(<- JR.call (<- JR.callInherited this "StoreFrontComponent" "getWeblisketSession_0" #[]) "getStoreName_0" #[])])
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFrontComponent",
    javaName := "views.admin.storefront.StoreFrontComponent",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreFrontComponent", JV.null), ("newStoreFrontInterface", JV.null)],
    statics := #[],
    methods := #[
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontComponent


