-- Generated Code Do Not Modify
-- package bundle.input.automation
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ServiceReferenceMap

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_isEmpty_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_containsKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_containsValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "serviceReference") "getProperty_1" #[l_key])


def m_put_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    return JV.null


def m_putAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_m : JV := (JR.arg jargs 0)
    pure JV.null


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_keySet_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyStringArray : JV := (<- JR.call (<- JR.getField this "serviceReference") "getPropertyKeys_0" #[])
    return JV.null


def m_values_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_entrySet_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_map : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_serviceReference : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "serviceReference" l_serviceReference
    pure this

initialize JR.registerClass {
    name := "ServiceReferenceMap",
    javaName := "bundle.input.automation.ServiceReferenceMap",
    super := "Object",
    interfaces := #["Map"],
    isInterface := false,
    fields := #[("serviceReference", JV.null)],
    statics := #[],
    methods := #[
        ("size_0", #[], false, m_size_0), 
        ("isEmpty_0", #[], false, m_isEmpty_0), 
        ("containsKey_1", #["Any"], false, m_containsKey_1), 
        ("containsValue_1", #["Any"], false, m_containsValue_1), 
        ("get_1", #["Any"], false, m_get_1), 
        ("put_2", #["Any", "Any"], false, m_put_2), 
        ("remove_1", #["Any"], false, m_remove_1), 
        ("putAll_1", #["Map"], false, m_putAll_1), 
        ("clear_0", #[], false, m_clear_0), 
        ("keySet_0", #[], false, m_keySet_0), 
        ("values_0", #[], false, m_values_0), 
        ("entrySet_0", #[], false, m_entrySet_0), 
        ("toString_1", #["Map"], true, m_toString_1), 
        ("jinit_1", #["ServiceReference"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ServiceReferenceMap


