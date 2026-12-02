-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DbWorkFlowFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DbWorkFlowFactory" "instance" (<- JR.new "DbWorkFlowFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DbWorkFlowFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    try
        let mut l_className : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DynamicObjectData" "NAME")])
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
        JR.aset l_classes (JV.int 0) (<- JR.call l_hashMap "getClass_0" #[])
        JR.aset l_params (JV.int 0) l_hashMap
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, l_className, l_classes, l_params])
        return (<- JR.new "WorkFlowWrapper" #[l_anyType])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getInstance(HashMap)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getInstance(HashMap)"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DbWorkFlowFactory",
    javaName := "org.allbinary.logic.control.workflow.DbWorkFlowFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["AbeClientInformationInterface", "HashMap"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DbWorkFlowFactory


