-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HelperFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_factoryName : JV := (JR.arg jargs 1)
    let mut l_className : JV := (JR.arg jargs 2)
    let mut l_hashMap : JV := (JR.arg jargs 3)
    let mut l_httpServletRequest : JV := (JR.arg jargs 4)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        let mut l_abeFactory : JV := (<- JR.callStatic "AbeFactory" "getInstance_0" #[])
        JR.aset l_classes (JV.int 0) (<- JR.call l_hashMap "getClass_0" #[])
        JR.aset l_classes (JV.int 1) (<- JR.call l_abeFactory "getClass_2" #[l_abeClientInformation, (JV.str "javax.servlet.http.HttpServletRequest")])
        JR.aset l_params (JV.int 0) l_hashMap
        JR.aset l_params (JV.int 1) l_httpServletRequest
        let mut l_anyType : JV := (<- JR.call l_abeFactory "getInstance_4" #[l_abeClientInformation, l_className, l_classes, l_params])
        return l_anyType
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed To Get Instance Args: HashMap=") (<- JR.call l_hashMap "toString_0" #[])) (JV.str " HttpServletRequest=")) l_httpServletRequest)
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[l_error, (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed To Get Instance")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[l_error, (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_factoryName : JV := (JR.arg jargs 1)
    let mut l_className : JV := (JR.arg jargs 2)
    let mut l_hashMap : JV := (JR.arg jargs 3)
    let mut l_pageContext : JV := (JR.arg jargs 4)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
        let mut l_abeFactory : JV := (<- JR.callStatic "AbeFactory" "getInstance_0" #[])
        JR.aset l_classes (JV.int 0) (<- JR.call l_hashMap "getClass_0" #[])
        JR.aset l_classes (JV.int 1) (<- JR.call l_abeFactory "getClass_2" #[l_abeClientInformation, (JV.str "javax.servlet.jsp.PageContext")])
        JR.aset l_params (JV.int 0) l_hashMap
        JR.aset l_params (JV.int 1) l_pageContext
        let mut l_anyType : JV := (<- JR.call l_abeFactory "getInstance_4" #[l_abeClientInformation, l_className, l_classes, l_params])
        return l_anyType
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_error : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed To Get Instance Args: HashMap=") (<- JR.call l_hashMap "toString_0" #[])) (JV.str " PageContext=")) l_pageContext)
                let _ := (<- JR.call l_logUtil "put_4" #[l_error, (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getInstance_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_factoryName : JV := (JR.arg jargs 1)
    let mut l_className : JV := (JR.arg jargs 2)
    let mut l_hashMap : JV := (JR.arg jargs 3)
    let mut l_specialhashMap : JV := (JR.arg jargs 4)
    let mut l_pageContext : JV := (JR.arg jargs 5)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_params : JV := (<- JR.newArray "L" 1 #[(JV.int 3)])
        let mut l_classes : JV := (<- JR.newArray "L" 1 #[(JV.int 3)])
        let mut l_abeFactory : JV := (<- JR.callStatic "AbeFactory" "getInstance_0" #[])
        JR.aset l_classes (JV.int 0) (<- JR.call l_hashMap "getClass_0" #[])
        JR.aset l_classes (JV.int 1) (<- JR.call l_specialhashMap "getClass_0" #[])
        JR.aset l_classes (JV.int 2) (<- JR.call l_abeFactory "getClass_2" #[l_abeClientInformation, (JV.str "javax.servlet.jsp.PageContext")])
        JR.aset l_params (JV.int 0) l_hashMap
        JR.aset l_params (JV.int 1) l_specialhashMap
        JR.aset l_params (JV.int 2) l_pageContext
        let mut l_anyType : JV := (<- JR.call l_abeFactory "getInstance_4" #[l_abeClientInformation, l_className, l_classes, l_params])
        return l_anyType
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_error : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed To Get Instance Args: HashMap=") (<- JR.call l_hashMap "toString_0" #[])) (JV.str " PageContext=")) l_pageContext)
                let _ := (<- JR.call l_logUtil "put_4" #[l_error, (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_getInstance_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_factoryName : JV := (JR.arg jargs 1)
    let mut l_className : JV := (JR.arg jargs 2)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        let mut l_anyType : JV := (<- JR.call (<- JR.callStatic "AbeFactory" "getInstance_0" #[]) "getInstance_2" #[l_abeClientInformation, l_className])
        return l_anyType
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["LicensingException"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            throw l_e
        else if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORYERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), (<- JR.concat l_factoryName (JV.str "->HelperFactory")), (JV.str "getInstance(String, String, HashMap, PageContext)"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HelperFactory",
    javaName := "admin.taghelpers.HelperFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getInstance_5", #["AbeClientInformationInterface", "String", "String", "HashMap", "HttpServletRequest"], true, m_getInstance_5_AbeClientInformationInterface_String_String_HashMap_HttpServletRequest), 
        ("getInstance_5", #["AbeClientInformationInterface", "String", "String", "HashMap", "PageContext"], true, m_getInstance_5_AbeClientInformationInterface_String_String_HashMap_PageContext), 
        ("getInstance_6", #["AbeClientInformationInterface", "String", "String", "HashMap", "HashMap", "PageContext"], true, m_getInstance_6), 
        ("getInstance_3", #["AbeClientInformationInterface", "String", "String"], true, m_getInstance_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HelperFactory


