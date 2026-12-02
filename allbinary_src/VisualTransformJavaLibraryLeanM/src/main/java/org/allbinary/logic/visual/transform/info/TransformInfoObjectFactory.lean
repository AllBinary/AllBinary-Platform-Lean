-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfoObjectFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TransformInfoObjectFactory" "instance" (<- JR.new "TransformInfoObjectFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TransformInfoObjectFactory" "instance")


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Creating View: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField l_commonStrings "GET_INSTANCE")])
            pure ()
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 1)])
        JR.aset l_classes (JV.int 0) (<- JR.classOf "TransformInfoInterface")
        JR.aset l_params (JV.int 0) l_transformInfoInterface
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_4" #[l_abeClientInformation, (<- JR.call l_transformInfoInterface "getObjectFile_0" #[]), l_classes, l_params])
        if JR.truth (<- JR.eq l_anyType JV.null) then
            if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNo Such View Name: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_transformInfoInterface "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nNo Such View Object: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_transformInfoInterface "getObjectFile_0" #[])])
                throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
            else
                throw (<- JR.new "Exception" #[(JV.str "No Such View Object since transformInfo is null")])
            pure ()
        return l_anyType
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed To Get Instance: ")
            if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call l_transformInfoInterface "getName_0" #[]))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[l_error, this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed To Get Instance: ")
            if JR.truth (<- JR.ne l_transformInfoInterface JV.null) then
                l_error := (<- JR.concat l_error (<- JR.call l_transformInfoInterface "getName_0" #[]))
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[l_error, this, (<- JR.getField l_commonStrings "GET_INSTANCE"), l_e])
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
    name := "TransformInfoObjectFactory",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfoObjectFactory


