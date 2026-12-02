-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NameSpaceRequestParams

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_NameSpaceRequestParams" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createPackageNode_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_packageName : JV := (JR.arg jargs 1)
    let mut l_packagePropertiesHashMap : JV := (JR.arg jargs 2)
    let mut l_node : JV := (<- JR.call l_document "createElement_1" #[l_packageName])
    let mut l_propertyKeySet : JV := (<- JR.call l_packagePropertiesHashMap "keySet_0" #[])
    let mut l_propertyKeySetArray : JV := (<- JR.call l_propertyKeySet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_propertyKeySetArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_propertyName : JV := (<- JR.aget l_propertyKeySetArray l_index)
            let mut l_propertyValue : JV := (<- JR.call l_packagePropertiesHashMap "get_1" #[l_propertyName])
            let mut l_propertyNode : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, l_propertyName, l_propertyValue])
            let _ := (<- JR.call l_node "appendChild_1" #[l_propertyNode])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_createPackageMultiNode_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_nameSpaceRequestParam : JV := (JR.arg jargs 1)
    let mut l_packageName : JV := (JR.arg jargs 2)
    let mut l_packagePropertiesHashMap : JV := (JR.arg jargs 3)
    let mut l_beginIndex : JV := (JR.asI (<- JR.call l_packageName "indexOf_1" #[(JV.char 91)]))
    let mut l_indexValue : JV := (<- JR.call l_packageName "substring_2" #[(<- JR.add l_beginIndex (JV.int 1)), (<- JR.sub (<- JR.call l_packageName "length_0" #[]) (JV.int 1))])
    let mut l_multiElementPackage : JV := (<- JR.call l_packageName "substring_2" #[(JV.int 0), l_beginIndex])
    let mut l_selectedValue : JV := (<- JR.call l_nameSpaceRequestParam "getValue_0" #[])
    let mut l_propertyValue : JV := (<- JR.call l_packagePropertiesHashMap "get_1" #[(<- JR.getStatic "DomData" "VALUE")])
    if JR.truth (<- JR.ne (<- JR.call l_propertyValue "compareTo_1" #[(<- JR.getStatic "NameSpaceRequestParamData" "VALUE")]) (JV.int 0)) then
        l_selectedValue := l_propertyValue
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nAppending Multinode Element: ") l_multiElementPackage) (JV.str "[")) l_indexValue) (JV.str "] ")) l_selectedValue), this, (JV.str "createPackageMultiNode")])
        pure ()
    let mut l_nextNode : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, l_multiElementPackage, l_selectedValue])
    let mut l_indexNode : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, (<- JR.getStatic "DomData" "INDEX"), l_indexValue])
    let _ := (<- JR.call l_nextNode "appendChild_1" #[l_indexNode])
    return l_nextNode


def m_getRootNode_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootElementPackage : JV := (JR.arg jargs 0)
    let mut l_packagePropertiesHashMap : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    let mut l_rootNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[l_rootElementPackage, (<- JR.call l_document "getChildNodes_0" #[])])
    if JR.truth (<- JR.eq l_rootNode JV.null) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nAppending Document Root: ") (JV.str "\nElementName: ")) l_rootElementPackage) (JV.str "\nProperties: ")) (<- JR.call l_packagePropertiesHashMap "toString_0" #[])), this, (JV.str "getRootNode")])
            pure ()
        let mut l_node : JV := (<- JR.call this "createPackageNode_3" #[l_document, l_rootElementPackage, l_packagePropertiesHashMap])
        let _ := (<- JR.call l_document "appendChild_1" #[l_node])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "\nAppended Document Created: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])), this, (JV.str "getRootNode")])
            pure ()
        return l_node
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "\nUsing Existing Root Node"), this, (JV.str "getRootNode")])
            pure ()
        return l_rootNode
    pure JV.null


def m_addNewProperties_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_nextPackagePropertiesHashMap : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "\nAdding Any New Properties: ")]) "append_1" #[(<- JR.call l_nextPackagePropertiesHashMap "toString_0" #[])]) "append_1" #[(JV.str "\nto node: ")]) "append_1" #[(<- JR.call l_node "getNodeName_0" #[])]) "toString_0" #[]), this, (JV.str "addNewProperties")])
        pure ()
    let mut l_propertyNameSet : JV := (<- JR.call l_nextPackagePropertiesHashMap "keySet_0" #[])
    let mut l_propertyNameSetArray : JV := (<- JR.call l_propertyNameSet "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_propertyNameSetArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextPropertyName : JV := (<- JR.aget l_propertyNameSetArray l_index)
            let mut l_propertyValue : JV := (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.call l_nextPackagePropertiesHashMap "get_1" #[l_nextPropertyName])])
            let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[l_nextPropertyName, (<- JR.call l_node "getChildNodes_0" #[])])
            if JR.truth (<- JR.ne l_valueNode JV.null) then
                let mut l_existingElementNodeTextNodeValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nIf property: \"") l_nextPropertyName) (JV.str " is the same as:\n")) (JV.str "Node: ")) (<- JR.call l_node "getNodeName_0" #[])) (JV.str " then: ")) l_propertyValue) (JV.str "==")) l_existingElementNodeTextNodeValue), this, (JV.str "addNewProperties")])
                    pure ()
                if JR.truth (<- JR.ne (<- JR.call l_propertyValue "compareTo_1" #[l_existingElementNodeTextNodeValue]) (JV.int 0)) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "At least one Property from NameSpaceRequest Package was different from Node"), this, (JV.str "addNewProperties")])
                        pure ()
                    throw (<- JR.new "Exception" #[(JV.str "Property Modifications Should Not Occur")])
                pure ()
            else
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Adding a new Property: ") l_nextPropertyName) (JV.str "=")) l_propertyValue), this, (JV.str "addNewProperties")])
                    pure ()
                let mut l_newPropertyNode : JV := (<- JR.callStatic "ModDomHelper" "createTextNode_3" #[l_document, l_nextPropertyName, l_propertyValue])
                let _ := (<- JR.call l_node "appendChild_1" #[l_newPropertyNode])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_node


def m_isElementValueTextNodeEqual_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextPackagePropertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "\nComparing the value property in: ") (<- JR.call l_nextPackagePropertiesHashMap "toString_0" #[])) (JV.str "\nto node child leaves of node: ")) (<- JR.call l_node "getNodeName_0" #[])), this, (JV.str "isElementValueTextNodeEqual")])
        pure ()
    let mut l_propertyValue : JV := (<- JR.call l_nextPackagePropertiesHashMap "get_1" #[(<- JR.getStatic "DomData" "VALUE")])
    let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_node "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_valueNode JV.null) then
        let mut l_existingElementNodeTextNodeValue : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
        if JR.truth (<- JR.eq (<- JR.call l_propertyValue "compareTo_1" #[l_existingElementNodeTextNodeValue]) (JV.int 0)) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Value Node is the same"), this, (JV.str "isElementValueTextNodeEqual")])
                pure ()
            return (JV.bool true)
        pure ()
    else
        return (JV.bool true)
    return (JV.bool false)


def m_isElementValueTextNodeUnique_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextPackagePropertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_elementNodeVector : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "\nComparing Properties of: ") (<- JR.call l_elementNodeVector "size_0" #[])) (JV.str " Nodes")), this, (JV.str "isElementValueTextNodeUnique")])
        pure ()
    let mut l_size : JV := (JR.asI (<- JR.call l_elementNodeVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_existingElementNode : JV := (<- JR.call l_elementNodeVector "get_1" #[l_index])
            if JR.truth (<- JR.call this "isElementValueTextNodeEqual_2" #[l_nextPackagePropertiesHashMap, l_existingElementNode]) then
                return (JR.asI l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JR.asI (JV.int (-1)))


def m_addChildren_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_rootNode : JV := (JR.arg jargs 1)
    let mut l_nameSpaceRequestParam : JV := (JR.arg jargs 2)
    let mut l_node : JV := l_rootNode
    let mut l_packageVector : JV := (<- JR.call l_nameSpaceRequestParam "getPackages_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_packageVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_nextPackageName : JV := (<- JR.call l_packageVector "get_1" #[l_index])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "\nTrying to Add Child to Node: ")]) "append_1" #[(<- JR.call l_node "getNodeName_0" #[])]) "append_1" #[(JV.str "\nwith new PackageName: ")]) "append_1" #[l_nextPackageName]) "toString_0" #[]), this, (JV.str "addChildren")])
                pure ()
            let mut l_nextPackagePropertiesHashMap : JV := (<- JR.call l_nameSpaceRequestParam "getPackageProperties_1" #[l_index])
            let mut l_elementNodeVector : JV := (<- JR.callStatic "DomSearchHelper" "getAllNodesNoThrow_2" #[l_nextPackageName, (<- JR.call l_node "getChildNodes_0" #[])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "\nDocument Contains ") (<- JR.call l_elementNodeVector "size_0" #[])) (JV.str " Node(s) With Same Name")), this, (JV.str "addChildren")])
                pure ()
            let mut l_isElementValueTextNodeUniqueIndex : JV := (JR.asI (<- JR.call this "isElementValueTextNodeUnique_2" #[l_nextPackagePropertiesHashMap, l_elementNodeVector]))
            if JR.truth (<- JR.cand ((<- JR.cor (<- JR.eq (<- JR.call l_elementNodeVector "size_0" #[]) (JV.int 0)) (do pure (<- JR.eq l_isElementValueTextNodeUniqueIndex (JV.int (-1)))))) (do pure (JR.not (<- JR.call l_nextPackageName "endsWith_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "BRACKET_CLOSE")])))) then
                let mut l_nextNode : JV := (<- JR.call this "createPackageNode_3" #[l_document, l_nextPackageName, l_nextPackagePropertiesHashMap])
                let _ := (<- JR.call l_node "appendChild_1" #[l_nextNode])
                l_node := l_nextNode
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "\nAppended Package: ") (<- JR.call l_node "getNodeName_0" #[])), this, (JV.str "addChildren")])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "\nAppended Document Created: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])), this, (JV.str "addChildren")])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.call l_nextPackageName "endsWith_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "BRACKET_CLOSE")]) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Package is MultiNode: just append"), this, (JV.str "addChildren")])
                        pure ()
                    let mut l_nextNode : JV := (<- JR.call this "createPackageMultiNode_4" #[l_document, l_nameSpaceRequestParam, l_nextPackageName, l_nextPackagePropertiesHashMap])
                    let _ := (<- JR.call l_node "appendChild_1" #[l_nextNode])
                    l_node := l_nextNode
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "\nAppended Multinode Element: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])), this, (JV.str "addChildren")])
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Value Node already exists: Now compare (properties to leaf nodes)"), this, (JV.str "addChildren")])
                        pure ()
                    let mut l_nodeNameDuplicateNode : JV := (<- JR.call l_elementNodeVector "get_1" #[l_isElementValueTextNodeUniqueIndex])
                    l_node := (<- JR.call this "addNewProperties_3" #[l_document, l_nodeNameDuplicateNode, l_nextPackagePropertiesHashMap])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "\nDuplicate Node Found: Moving to next child ^"), this, (JV.str "addChildre")])
                        pure ()
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_document


def m_addNameSpace_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "NameSpace key: ")]) "append_1" #[l_key]) "append_1" #[(JV.str " Value: ")]) "append_1" #[l_value]) "toString_0" #[]), this, (JV.str "addNameSpace")])
        pure ()
    let mut l_nameSpaceRequestParam : JV := (<- JR.new "NameSpaceRequestParam" #[l_key, l_value])
    let mut l_packageVector : JV := (<- JR.call l_nameSpaceRequestParam "getPackages_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_packageVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_packageName : JV := (<- JR.call l_packageVector "get_1" #[l_index])
            let mut l_packagePropertiesHashMap : JV := (<- JR.call l_nameSpaceRequestParam "getPackageProperties_1" #[(<- JR.call l_packageVector "indexOf_1" #[l_packageName])])
            let mut l_rootNode : JV := (<- JR.call this "getRootNode_3" #[l_packageName, l_packagePropertiesHashMap, l_document])
            if JR.truth (<- JR.lt l_index (<- JR.sub l_size (JV.int 1))) then
                return (<- JR.call this "addChildren_3" #[l_document, l_rootNode, l_nameSpaceRequestParam])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_document


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_keys : JV := (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "keySet_0" #[])
    let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
    let mut l_keySize : JV := (JR.asI (<- JR.alen l_keyArray))
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "NameSpace Request Size: ") (<- JR.call l_keys "size_0" #[])), this, (JV.str "toHashMap")])
        pure ()
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_keySize)) then break
            let mut l_key : JV := (<- JR.aget l_keyArray l_i)
            let mut l_anyType : JV := (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "get_1" #[l_key])
            let mut l_className : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (JV.str "Request Param Class: ") l_className), this, (JV.str "toHashMap")])
                pure ()
            if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "get_1" #[l_key]) "String") then
                let mut l_value : JV := (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "get_1" #[l_key])
                if JR.truth (<- JR.lt (<- JR.call l_key "indexOf_1" #[(<- JR.getStatic "NameSpaceRequestParamData" "NAME")]) (JV.int 0)) then
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Not NameSpace key: ") l_key) (JV.str " Value: ")) l_value), this, (JV.str "toHashMap()")])
                        pure ()
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[l_value])])
                    pure ()
                else
                    l_document := (<- JR.call this "addNameSpace_3" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[l_value]), l_document])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.instanceOf (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "get_1" #[l_key]) "Object") then
                    let mut l_values : JV := (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "get_1" #[l_key])
                    if JR.truth (<- JR.lt (<- JR.call l_key "indexOf_1" #[(<- JR.getStatic "NameSpaceRequestParamData" "NAME")]) (JV.int 0)) then
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                            let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Not NameSpace key: ") l_key) (JV.str " Value: ")) (<- JR.aget l_values (JV.int 0))), this, (JV.str "toHashMap()")])
                            pure ()
                        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))])])
                        pure ()
                    else
                        l_document := (<- JR.call this "addNameSpace_3" #[(<- JR.new "String" #[l_key]), (<- JR.new "String" #[(<- JR.aget l_values (JV.int 0))]), l_document])
                        pure ()
                    pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "NameSpaceRequestParams: ") (<- JR.call (<- JR.callInherited this "NameSpaceRequestParams" "getMap_0" #[]) "toString_0" #[])) (JV.str "\ntoHashMap(): ")) (<- JR.call l_hashMap "toString_0" #[])) (JV.str "\nDocument Created: ")) (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])), this, (JV.str "toHashMap()")])
        pure ()
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getStatic "NameSpaceRequestParamData" "DOCUMENT"), l_document])
    return l_hashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RequestParams" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Constructing empty"), this, (<- JR.getField (<- JR.getInherited this "NameSpaceRequestParams" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RequestParams" this #[l_httpServletRequest]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Constructing from HttpServletRequest"), this, (<- JR.getField (<- JR.getInherited this "NameSpaceRequestParams" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this


def jinit_1_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RequestParams" this #[l_pageContext]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_NameSpaceRequestParams") "putF_3" #[(JV.str "Constructing from PageContext"), this, (<- JR.getField (<- JR.getInherited this "NameSpaceRequestParams" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "NameSpaceRequestParams",
    javaName := "org.allbinary.logic.communication.http.request.NameSpaceRequestParams",
    super := "RequestParams",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_NameSpaceRequestParams", JV.null)],
    statics := #[],
    methods := #[
        ("createPackageNode_3", #["Document", "String", "HashMap"], false, m_createPackageNode_3), 
        ("createPackageMultiNode_4", #["Document", "NameSpaceRequestParam", "String", "HashMap"], false, m_createPackageMultiNode_4), 
        ("getRootNode_3", #["String", "HashMap", "Document"], false, m_getRootNode_3), 
        ("addNewProperties_3", #["Document", "Node", "HashMap"], false, m_addNewProperties_3), 
        ("isElementValueTextNodeEqual_2", #["HashMap", "Node"], false, m_isElementValueTextNodeEqual_2), 
        ("isElementValueTextNodeUnique_2", #["HashMap", "BasicArrayList"], false, m_isElementValueTextNodeUnique_2), 
        ("addChildren_3", #["Document", "Node", "NameSpaceRequestParam"], false, m_addChildren_3), 
        ("addNameSpace_3", #["String", "String", "Document"], false, m_addNameSpace_3), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["PageContext"], false, jinit_1_PageContext)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NameSpaceRequestParams


