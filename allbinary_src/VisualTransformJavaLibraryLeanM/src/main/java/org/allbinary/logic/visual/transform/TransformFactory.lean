-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformFactory" "instance" (<- JR.new "TransformFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformFactory" "instance")


def m_getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_viewName : JV := (JR.arg jargs 1)
    let mut l_ownerTransformInfoInterface : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Creating Transform: ") l_viewName), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        let mut l_ownerTransformInfoHttpInterface : JV := l_ownerTransformInfoInterface
        let mut l_transformInfoEntity : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
        let mut l_transformInfoInterface : JV := (<- JR.call l_transformInfoEntity "get_3" #[l_viewName, (<- JR.call l_ownerTransformInfoHttpInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_ownerTransformInfoHttpInterface "getPageContext_0" #[])])
        if JR.truth (<- JR.eq l_transformInfoInterface JV.null) then
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such View In DB: ") l_viewName)])
        let _ := (<- JR.call l_transformInfoInterface "setChild_0" #[])
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_transformInfoInterface])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created Transform: ") l_viewName), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        return l_anyType
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_getInstance_3_AbeClientInformationInterface_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_propertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_pageContext : JV := (JR.arg jargs 2)
    try
        let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Creating Transform: ") (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField l_transformInfoData "NAME")])), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        let mut l_transformInfoEntity : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
        let mut l_transformInfoInterface : JV := (<- JR.call l_transformInfoEntity "get_3" #[(<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField l_transformInfoData "NAME")]), l_propertiesHashMap, l_pageContext])
        if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
            let _ := (<- JR.call l_transformInfoInterface "override_1" #[l_propertiesHashMap])
            pure ()
        else
            l_transformInfoInterface := (<- JR.callStatic "TransformInfoHttpFactory" "getInstance_2" #[l_propertiesHashMap, l_pageContext])
            pure ()
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_transformInfoInterface])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created Transform: ") (<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField l_transformInfoData "NAME")])), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE")])
            pure ()
        return l_anyType
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Failed To Get Instance: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME")])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->TransformFactory")])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Creating Transform: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "getInstance(TransformInfoInterface)")])
            pure ()
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "TransformInfoObjectFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_transformInfoInterface])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Created Transform: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "getInstance(TransformInfoInterface)")])
            pure ()
        return l_anyType
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(TransformInfoInterface)"), l_e])
                pure ()
            throw l_e
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TransformFactory",
    javaName := "org.allbinary.logic.visual.transform.TransformFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_3", #["AbeClientInformationInterface", "String", "TransformInfoInterface"], false, m_getInstance_3_AbeClientInformationInterface_String_TransformInfoInterface), 
        ("getInstance_3", #["AbeClientInformationInterface", "HashMap", "PageContext"], false, m_getInstance_3_AbeClientInformationInterface_HashMap_PageContext), 
        ("getInstance_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformFactory


