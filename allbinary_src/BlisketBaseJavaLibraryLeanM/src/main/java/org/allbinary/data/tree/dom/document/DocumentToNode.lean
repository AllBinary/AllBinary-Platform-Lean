-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom.document
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DocumentToNode

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_convertDocumentToNodeString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_documentString : JV := (JR.arg jargs 0)
    l_documentString := (<- JR.callStatic "DocumentToNode" "remove_3" #[l_documentString, (<- JR.getStatic "DocumentToNode" "XMLJSPROOTSTART"), (<- JR.getStatic "DocumentToNode" "XMLEND")])
    l_documentString := (<- JR.callStatic "DocumentToNode" "remove_3" #[l_documentString, (<- JR.getStatic "DocumentToNode" "XMLJSPROOTENDSTART"), (<- JR.getStatic "DocumentToNode" "XMLEND")])
    let mut l_replaceXmlRoot : JV := (<- JR.new "Replace" #[(<- JR.getStatic "DocumentToNode" "XMLROOT"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    return (<- JR.call l_replaceXmlRoot "all_1" #[l_documentString])


def m_removeXmlDefinitionFromDocumentString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_documentString : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "DocumentToNode" "remove_3" #[l_documentString, (<- JR.getStatic "DocumentToNode" "XMLROOTSTART"), (<- JR.getStatic "DocumentToNode" "XMLROOTEND")])


def m_remove_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_documentString : JV := (JR.arg jargs 0)
    let mut l_start : JV := (JR.arg jargs 1)
    let mut l_end : JV := (JR.arg jargs 2)
    let mut l_startIndex : JV := (JR.asI (JV.int 0))
    repeat
        l_startIndex := (JR.asI (<- JR.call l_documentString "indexOf_1" #[l_start]))
        
        if !(JR.truth (<- JR.ne (l_startIndex) (JV.int (-1)))) then break
        if JR.truth (<- JR.ge l_startIndex (JV.int 0)) then
            let mut l_endIndex : JV := (JR.asI (<- JR.call l_documentString "indexOf_2" #[l_end, l_startIndex]))
            if JR.truth (<- JR.ge l_endIndex (JV.int 0)) then
                let mut l_startString : JV := (<- JR.call l_documentString "substring_2" #[(JV.int 0), l_startIndex])
                let mut l_resultString : JV := (<- JR.call l_documentString "substring_1" #[(<- JR.add l_endIndex (JV.int 1))])
                return (<- JR.concat l_startString l_resultString)
            pure ()
        pure ()
    return l_documentString


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DocumentToNode",
    javaName := "org.allbinary.data.tree.dom.document.DocumentToNode",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("XMLROOT", (JV.str "<?xml version=\"1.0\" encoding=\"UTF-8\"?>")), ("XMLROOTSTART", (JV.str "<?xml")), ("XMLROOTEND", (JV.str "?>")), ("XMLJSPROOTSTART", (JV.str "<jsp:root")), ("XMLEND", (JV.str ">")), ("XMLJSPROOTENDSTART", (JV.str "</jsp:root"))],
    methods := #[
        ("convertDocumentToNodeString_1", #["String"], true, m_convertDocumentToNodeString_1), 
        ("removeXmlDefinitionFromDocumentString_1", #["String"], true, m_removeXmlDefinitionFromDocumentString_1), 
        ("remove_3", #["String", "String", "String"], true, m_remove_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DocumentToNode


