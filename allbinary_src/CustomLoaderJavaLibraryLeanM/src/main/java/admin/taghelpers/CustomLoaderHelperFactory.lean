-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomLoaderHelperFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let mut l_abeClientInformation : JV := (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    return (<- JR.callStatic "HelperFactory" "getInstance_5" #[l_abeClientInformation, (<- JR.getStatic "CustomLoaderHelperFactory" "FACTORYNAME"), (<- JR.getStatic "CustomLoaderHelperFactory" "CLASSNAME"), l_hashMap, l_pageContext])


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "HelperFactory" "getInstance_3" #[l_abeClientInformation, (<- JR.getStatic "CustomLoaderHelperFactory" "FACTORYNAME"), (<- JR.getStatic "CustomLoaderHelperFactory" "CLASSNAME")])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomLoaderHelperFactory",
    javaName := "admin.taghelpers.CustomLoaderHelperFactory",
    super := "Object",
    interfaces := #["TagHelperFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("CLASSNAME", (JV.str "admin.taghelpers.CustomLoaderHelper")), ("FACTORYNAME", (JV.str "CustomLoaderHelperFactory"))],
    methods := #[
        ("getInstance_2", #["HashMap", "PageContext"], false, m_getInstance_2), 
        ("getInstance_1", #["AbeClientInformationInterface"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomLoaderHelperFactory


