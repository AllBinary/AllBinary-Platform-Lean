-- Generated Code Do Not Modify
-- package views.admin.storefront.statistics
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontStatisticsComponent

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreFrontStatisticsComponent" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "StoreFrontStatisticsComponent" "addDomNodeInterface_1" #[(<- JR.getField this "domNodeInterface")])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreFrontStatisticsComponent") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreFrontStatisticsComponent" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "newStoreFrontInterface" (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_transformInfoInterface "getStoreName_0" #[])])
    JR.setField this "domNodeInterface" (<- JR.new "RealTimeStoreFrontStatisticsView" #[(<- JR.new "RealTimeStoreFrontStatistics" #[(<- JR.getField this "newStoreFrontInterface")]), (<- JR.call (<- JR.callInherited this "StoreFrontStatisticsComponent" "getWeblisketSession_0" #[]) "getRole_0" #[])])
    pure this

initialize JR.registerClass {
    name := "StoreFrontStatisticsComponent",
    javaName := "views.admin.storefront.statistics.StoreFrontStatisticsComponent",
    super := "HttpStoreComponentView",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreFrontStatisticsComponent", JV.null), ("newStoreFrontInterface", JV.null), ("domNodeInterface", JV.null)],
    statics := #[],
    methods := #[
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontStatisticsComponent


