-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AutoSearchValidationInventoryView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InventorySearch" this #[l_searchRequest]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AutoSearchValidationInventoryView",
    javaName := "views.generic.inventory.AutoSearchValidationInventoryView",
    super := "InventorySearch",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("jinit_1", #["SearchRequest"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AutoSearchValidationInventoryView


