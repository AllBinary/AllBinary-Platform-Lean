-- Generated Code Do Not Modify
-- package views.generic.advertisement.area
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvertisementAreaView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_AdvertisementAreaView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        let mut l_advertisementAreasEntityInterface : JV := (<- JR.callStatic "AdvertisementAreasEntityFactory" "getInstance_0" #[])
        let mut l_advertisementAreaInterface : JV := (<- JR.call l_advertisementAreasEntityInterface "get_2" #[(<- JR.call (<- JR.callInherited this "AdvertisementAreaView" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]), (<- JR.getField this "advertisementAreaName")])
        return JV.null
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "XSLLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AdvertisementAreaView") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdvertisementAreaView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "AdvertisementAreaView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_AdvertisementAreaView") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdvertisementAreaView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "advertisementAreaName" (<- JR.call (<- JR.callInherited this "AdvertisementAreaView" "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "AdvertisementAreaData" "getInstance_0" #[]) "NAME")])
    pure this

initialize JR.registerClass {
    name := "AdvertisementAreaView",
    javaName := "views.generic.advertisement.area.AdvertisementAreaView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_AdvertisementAreaView", JV.null), ("advertisementAreaName", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvertisementAreaView


