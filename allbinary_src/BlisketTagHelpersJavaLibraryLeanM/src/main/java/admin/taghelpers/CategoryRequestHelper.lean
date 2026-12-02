-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CategoryRequestHelper" "categoryRequest" (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "<")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "REQUEST")]) "append_1" #[(JV.str ">")]) "toString_0" #[])
    pure JV.null


def m_getXmlData_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_map : JV := (<- JR.call (<- JR.getField this "request") "getParameterMap_0" #[])
        let mut l_categoryData : JV := (<- JR.callStatic "CategoryData" "getInstance_0" #[])
        let mut l_keys : JV := (<- JR.call l_map "keySet_0" #[])
        let mut l_keyArray : JV := (<- JR.call l_keys "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
        if JR.truth (<- JR.gt l_size (JV.int 0)) then
            let mut l_xmlRequest : JV := (<- JR.aget l_keyArray (JV.int 0))
            let mut l_index : JV := (JR.asI (JV.int 1))
            repeat
                if !(JR.truth (<- JR.cand (<- JR.lt l_index l_size) (do pure (JR.not (<- JR.call l_xmlRequest "startsWith_1" #[(<- JR.getStatic "CategoryRequestHelper" "categoryRequest")]))))) then break
                l_xmlRequest := (<- JR.aget l_keyArray l_index)
                if JR.truth (<- JR.call l_xmlRequest "startsWith_1" #[(<- JR.getStatic "CategoryRequestHelper" "categoryRequest")]) then
                    break
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_xmlRequest, this, (JV.str "getXmlData()")])
                pure ()
            let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_xmlRequest])
            let mut l_requestNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_categoryData "REQUEST"), (<- JR.call l_document "getChildNodes_0" #[])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document]), this, (JV.str "getXmlData()")])
                pure ()
            let _ := (<- JR.call this "setCategoryLoader_1" #[l_requestNode])
            let mut l_parentCategoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_categoryData "PARENT"), (<- JR.call l_requestNode "getChildNodes_0" #[])])
            let mut l_categoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField l_categoryData "NAME"), (<- JR.call l_parentCategoryNode "getChildNodes_0" #[])])
            JR.setField this "categoryInterface" (<- JR.call (<- JR.new "StoreCategoryFactory" #[(<- JR.getField this "transformInfoInterface")]) "getRootInstanceFromNode_1" #[l_categoryNode])
            JR.setField this "categoryInterface" (<- JR.call (<- JR.getField this "categoryLoaderInterface") "get_1" #[(<- JR.getField this "categoryInterface")])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                let _ := (<- JR.call (<- JR.getField this "categoryInterface") "log_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Loaded Parent Category"), this, (JV.str "getXmlData()")])
                pure ()
            let mut l_childCategoryNode : JV := (<- JR.callStatic "DomSearchHelper" "getNodeNoThrow_2" #[(<- JR.getField l_categoryData "NAME"), (<- JR.call l_requestNode "getChildNodes_0" #[])])
            if JR.truth (<- JR.ne l_childCategoryNode JV.null) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Loading Child Category"), this, (JV.str "getXmlData()")])
                    pure ()
                JR.setField this "childCategoryInterface" (<- JR.call (<- JR.new "StoreCategoryFactory" #[(<- JR.getField this "transformInfoInterface")]) "getInstance_1" #[l_childCategoryNode])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
                    let _ := (<- JR.call (<- JR.getField this "childCategoryInterface") "log_0" #[])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Loaded Child Category"), this, (JV.str "getXmlData()")])
                    pure ()
                pure ()
            else
                JR.setField this "childCategoryInterface" (<- JR.getField this "categoryInterface")
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "getXmlData()"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def m_setCategoryLoader_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_requestNode : JV := (JR.arg jargs 0)
    let mut l_storeNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.call l_requestNode "getChildNodes_0" #[])])
    if JR.truth (<- JR.ne l_storeNameNode JV.null) then
        let mut l_storeName : JV := (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_storeNameNode])
        if JR.truth (<- JR.ne l_storeName JV.null) then
            let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[l_storeName])
            JR.setField this "transformInfoInterface" (<- JR.new "TransformInfoBasic" #[l_storeFrontInterface, (<- JR.getField this "hashMap"), (<- JR.getField this "pageContext")])
            if JR.truth (<- JR.eq (<- JR.getField this "transformInfoInterface") JV.null) then
                throw (<- JR.new "Exception" #[(JV.str "TransformInfo null")])
            let mut l_storeCategoryFactory : JV := (<- JR.new "StoreCategoryFactory" #[(<- JR.getField this "transformInfoInterface")])
            JR.setField this "categoryLoaderInterface" (<- JR.callStatic "CategoryLoaderFactory" "getInstance_1" #[l_storeCategoryFactory])
            pure ()
        else
            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Store Name Error: ") l_storeName)])
        pure ()
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Successfully Added the following to the Category table")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "inserting"), this, (JV.str "insert()")])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "categoryLoaderInterface") "insert_2" #[(<- JR.getField this "categoryInterface"), (<- JR.getField this "childCategoryInterface")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "insert()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to add item to Category")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "insert()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Successfully Removed ") (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")) (JV.str "=")) (<- JR.call (<- JR.getField this "childCategoryInterface") "getPath_0" #[]))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Deleting"), this, (JV.str "delete()")])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "categoryLoaderInterface") "delete_2" #[(<- JR.getField this "categoryInterface"), (<- JR.getField this "childCategoryInterface")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return l_success
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            try
                let mut l_error : JV := (<- JR.concat (JV.str "Failed to remove category: ") (<- JR.call (<- JR.getField this "childCategoryInterface") "getPath_0" #[]))
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                    pure ()
                return l_error
            catch jex4 =>
                if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
                    let mut l_e2 : JV := jex4
                    let mut l_error : JV := (JV.str "Failed to remove category and show the path of the failed category")
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e2])
                        pure ()
                    return l_error
                else
                    throw jex4
            pure ()
        else
            throw jex3
    pure JV.null


def m_viewCategory_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_document : JV := (<- JR.call (<- JR.new "CategoryComponent" #[(<- JR.getField this "childCategoryInterface")]) "toXmlDoc_0" #[])
        let mut l_xmlString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_xmlString, this, (JV.str "viewCategory()")])
            pure ()
        return l_xmlString
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let mut l_error : JV := (JV.str "Failed to get Category")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "viewCategory()"), l_e])
                pure ()
            return l_error
        else
            throw jex5
    pure JV.null


def m_viewCategories_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "viewCategories()")])
            pure ()
        return l_success
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let mut l_error : JV := (JV.str "Failed to view Categories table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "viewCategories()"), l_e])
                pure ()
            return l_error
        else
            throw jex6
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "New Item Successfully added")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            let mut l_error : JV := (JV.str "Failed to add Item")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex7
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    try
        JR.setField this "request" (<- JR.call l_pageContext "getRequest_0" #[])
        JR.setField this "pageContext" l_pageContext
        JR.setField this "hashMap" l_hashMap
        let _ := (<- JR.call this "getXmlData_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "CategoryRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "CategoryRequestHelper()"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "CategoryRequestHelper",
    javaName := "admin.taghelpers.CategoryRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("pageContext", JV.null), ("hashMap", JV.null), ("request", JV.null), ("categoryLoaderInterface", JV.null), ("categoryInterface", JV.null), ("childCategoryInterface", JV.null), ("transformInfoInterface", JV.null)],
    statics := #[("categoryRequest", JV.null)],
    methods := #[
        ("getXmlData_0", #[], false, m_getXmlData_0), 
        ("setCategoryLoader_1", #["Node"], false, m_setCategoryLoader_1), 
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("viewCategory_0", #[], false, m_viewCategory_0), 
        ("viewCategories_0", #[], false, m_viewCategories_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryRequestHelper


