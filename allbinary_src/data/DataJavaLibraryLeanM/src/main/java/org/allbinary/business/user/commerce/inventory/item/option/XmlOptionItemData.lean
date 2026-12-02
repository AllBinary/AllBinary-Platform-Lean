-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.option
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlOptionItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XmlOptionItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("XML_FILE_STATUS", (JV.str "XMLOPTIONITEM_XML_FILE_STATUS")), ("OPTION_XML_FILE", (JV.str "XMLOPTIONITEM_OPTION_XML_FILE"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlOptionItemData


