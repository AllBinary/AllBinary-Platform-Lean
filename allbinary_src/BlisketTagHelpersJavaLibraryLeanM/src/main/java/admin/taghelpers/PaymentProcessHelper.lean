-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentProcessHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "paymentProcessorComponent") "view_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TagHelper" this #[]
    let _ <- jfields this
    let mut l_transformInfoInterface : JV := (<- JR.callStatic "TransformInfoHttpFactory" "getInstance_2" #[l_propertiesHashMap, l_pageContext])
    JR.setField this "paymentProcessorComponent" (<- JR.new "PaymentProcessorComponent" #[l_transformInfoInterface])
    pure this

initialize JR.registerClass {
    name := "PaymentProcessHelper",
    javaName := "admin.taghelpers.PaymentProcessHelper",
    super := "TagHelper",
    interfaces := #[],
    isInterface := false,
    fields := #[("paymentProcessorComponent", JV.null)],
    statics := #[],
    methods := #[
        ("process_0", #[], false, m_process_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentProcessHelper


