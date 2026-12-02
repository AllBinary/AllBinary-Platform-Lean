-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventorySearchUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonPhoneStrings" (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    JR.setField this "basicItemData" (<- JR.callStatic "BasicItemData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InventorySearchUtil" "instance" (<- JR.new "InventorySearchUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InventorySearchUtil" "instance")


def m_getBasicItemIdColumn_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchRequest : JV := (JR.arg jargs 0)
    let mut l_inventoryEntityInterface : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
    let mut l_storeFrontInterface : JV := (<- JR.call l_searchRequest "getStoreFront_0" #[])
    let mut l_inventorySearchUtil : JV := (<- JR.callStatic "InventoryColumnUtil" "getInstance_0" #[])
    let mut l_column : JV := (<- JR.call l_inventorySearchUtil "getColumnWhereLike_3" #[l_inventoryEntityInterface, (<- JR.call l_storeFrontInterface "getCategoryPath_0" #[]), (<- JR.getField (<- JR.getField this "basicItemData") "ID")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Items Found: ") (<- JR.call l_column "size_0" #[])), this, (JV.str "search")])
        pure ()
    let mut l_subStoreVector : JV := (<- JR.call l_storeFrontInterface "getSubStores_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_subStoreVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_subStore : JV := (<- JR.call l_subStoreVector "get_1" #[l_index])
            let mut l_substoreIdColumn : JV := (<- JR.call l_inventorySearchUtil "getColumnWhereLike_3" #[l_inventoryEntityInterface, l_subStore, (<- JR.getField (<- JR.getField this "basicItemData") "ID")])
            let _ := (<- JR.call l_column "addAllList_1" #[l_substoreIdColumn])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Number Of Items Found Including SubStores: ") (<- JR.call l_column "size_0" #[])), this, (JV.str "search")])
        pure ()
    return l_column


def m_getNoResults_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_viewDocumentInterface : JV := (JR.arg jargs 0)
    let mut l_inventoryNode : JV := (JR.arg jargs 1)
    let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "TOTAL_NUMBER_PAGES"), (<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])])
    let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS"), (<- JR.getField (<- JR.getField this "commonPhoneStrings") "ZERO")])])
    let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "No Results Xml: ") l_success), this, (JV.str "search")])
        pure ()
    return l_success


def m_search_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_searchRequest : JV := (JR.arg jargs 1)
    let mut l_column : JV := (JR.arg jargs 2)
    try
        let mut l_inventoryEntityInterface : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        let mut l_searchParams : JV := (<- JR.call l_searchRequest "getParams_0" #[])
        let mut l_startPage : JV := (JR.asI (<- JR.call (<- JR.call l_searchParams "getStartPageInt_0" #[]) "intValue_0" #[]))
        let mut l_endPage : JV := (JR.asI (<- JR.call (<- JR.call l_searchParams "getEndPageInt_0" #[]) "intValue_0" #[]))
        let mut l_pageLength : JV := (JR.asI (<- JR.call (<- JR.call l_searchParams "getLengthInt_0" #[]) "intValue_0" #[]))
        let mut l_savedPagesInRange : JV := (JR.asI (JV.int 0))
        let mut l_columnValueHashMap : JV := (<- JR.call l_searchParams "get_0" #[])
        let mut l_keyword : JV := (<- JR.call (<- JR.new "Replace" #[(JV.str "-"), (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "all_1" #[(<- JR.call l_columnValueHashMap "get_1" #[(<- JR.getField (<- JR.getField this "basicItemData") "KEYWORDS")])])
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_keyword]) then
            return JV.null
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.ge l_startPage (JV.int 0)) then
            if JR.truth (<- JR.eq l_pageLength (JV.int 0)) then
                l_pageLength := (JR.asI (<- JR.getStatic "SearchData" "DEFAULT_PAGE_LENGTH"))
                pure ()
            let mut l_MAXPAGES : JV := (JR.asI (JV.int 100))
            let mut l_productListingPages : JV := (<- JR.newArray "L" 1 #[l_MAXPAGES])
            let mut l_documents : JV := (<- JR.newArray "L" 1 #[l_MAXPAGES])
            let mut l_inventoryNodes : JV := (<- JR.newArray "L" 1 #[l_MAXPAGES])
            l_keyword := (<- JR.call l_keyword "toUpperCase_0" #[])
            let mut l_lastPage : JV := (JR.asI (JV.int (-1)))
            let mut l_numberOfResultsOnCurrentPage : JV := (JR.asI (JV.int 0))
            let mut l_numberOfResults : JV := (JR.asI (JV.int 0))
            let mut l_viewDocumentInterface : JV := (<- JR.callStatic "TransformStoreDocumentFactory" "getInstance_1" #[l_searchRequest])
            let mut l_inventoryNode : JV := (<- JR.call (<- JR.call l_viewDocumentInterface "getDoc_0" #[]) "createElement_1" #[(<- JR.getStatic "InventoryData" "INVENTORY")])
            let _ := (<- JR.call (<- JR.call l_viewDocumentInterface "getBaseNode_0" #[]) "appendChild_1" #[l_inventoryNode])
            let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "PAGE"), (<- JR.call (<- JR.new "Integer" #[l_startPage]) "toString_0" #[])])])
            if JR.truth (<- JR.ne (<- JR.call l_searchRequest "getFileBaseName_0" #[]) JV.null) then
                let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.call l_searchRequest "getFileBaseNameNode_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])])
                pure ()
            let mut l_currentPage : JV := (JR.asI (JV.int (-1)))
            let mut l_size : JV := (JR.asI (<- JR.call l_column "size_0" #[]))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_product : JV := (<- JR.new "String" #[(<- JR.call l_column "get_1" #[l_index])])
                    let mut l_itemInterface : JV := (<- JR.call l_inventoryEntityInterface "getItem_1" #[l_product])
                    let mut l_keywords : JV := (<- JR.call l_itemInterface "getKeywords_0" #[])
                    l_keywords := (<- JR.call l_keywords "toUpperCase_0" #[])
                    if JR.truth (<- JR.ne (<- JR.call l_keywords "indexOf_1" #[l_keyword]) (JV.int (-1))) then
                        if JR.truth (<- JR.cand (<- JR.ge (<- JR.add l_currentPage (JV.int 1)) l_startPage) (do pure (<- JR.le (<- JR.add l_currentPage (JV.int 1)) l_endPage))) then
                            let mut l_itemNode : JV := (<- JR.call (<- JR.new "BasicItemView" #[l_itemInterface, (<- JR.new "BasicArrayListD" #[])]) "toXmlNode_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])
                            let _ := (<- JR.call l_itemNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "BasketData" "ITEMTOTALINBASKET"), (<- JR.getField (<- JR.getField this "commonPhoneStrings") "ONE")])])
                            let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.call l_itemNode "cloneNode_1" #[(JV.bool true)])])
                            pure ()
                        l_currentPage := (JR.asI (<- JR.sub ((<- JR.div ((<- JR.add l_numberOfResults (JV.int 1))) l_pageLength)) (JV.int 1)))
                        l_numberOfResultsOnCurrentPage := (JR.inc l_numberOfResultsOnCurrentPage)
                        if JR.truth (<- JR.lt l_lastPage l_currentPage) then
                            if JR.truth (<- JR.cand (<- JR.ge l_currentPage l_startPage) (do pure (<- JR.le l_currentPage l_endPage))) then
                                let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"), (<- JR.call (<- JR.new "Integer" #[l_numberOfResultsOnCurrentPage]) "toString_0" #[])])])
                                JR.aset l_documents l_currentPage (<- JR.call l_viewDocumentInterface "getDoc_0" #[])
                                JR.aset l_inventoryNodes l_currentPage l_inventoryNode
                                l_savedPagesInRange := (JR.inc l_savedPagesInRange)
                                l_viewDocumentInterface := (<- JR.callStatic "TransformStoreDocumentFactory" "getInstance_1" #[l_searchRequest])
                                l_inventoryNode := (<- JR.call (<- JR.call l_viewDocumentInterface "getDoc_0" #[]) "createElement_1" #[(<- JR.getStatic "InventoryData" "INVENTORY")])
                                let _ := (<- JR.call (<- JR.call l_viewDocumentInterface "getBaseNode_0" #[]) "appendChild_1" #[l_inventoryNode])
                                let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "PAGE"), (<- JR.call (<- JR.new "Integer" #[(<- JR.add l_currentPage (JV.int 1))]) "toString_0" #[])])])
                                if JR.truth (<- JR.ne (<- JR.call l_searchRequest "getFileBaseName_0" #[]) JV.null) then
                                    let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.call l_searchRequest "getFileBaseNameNode_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])])
                                    pure ()
                                pure ()
                            l_lastPage := (JR.asI l_currentPage)
                            l_numberOfResultsOnCurrentPage := (JR.asI (JV.int 0))
                            pure ()
                        l_numberOfResults := (JR.inc l_numberOfResults)
                        if JR.truth (<- JR.ge l_lastPage (<- JR.sub l_MAXPAGES (JV.int 1))) then
                            break
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.cand (<- JR.gt l_numberOfResultsOnCurrentPage (JV.int 0)) (do pure ((<- JR.cand (<- JR.ge (<- JR.add l_currentPage (JV.int 1)) l_startPage) (do pure (<- JR.le (<- JR.add l_currentPage (JV.int 1)) l_endPage)))))) then
                let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[]), (<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"), (<- JR.call (<- JR.new "Integer" #[(<- JR.sub l_numberOfResultsOnCurrentPage (JV.int 1))]) "toString_0" #[])])])
                JR.aset l_documents (<- JR.add l_lastPage (JV.int 1)) (<- JR.call l_viewDocumentInterface "getDoc_0" #[])
                JR.aset l_inventoryNodes (<- JR.add l_lastPage (JV.int 1)) l_inventoryNode
                l_savedPagesInRange := (JR.inc l_savedPagesInRange)
                pure ()
            if JR.truth (<- JR.gt l_numberOfResultsOnCurrentPage (JV.int 0)) then
                l_lastPage := (JR.inc l_lastPage)
                pure ()
            if JR.truth (<- JR.gt l_endPage (<- JR.sub l_MAXPAGES (JV.int 1))) then
                l_endPage := (JR.asI (<- JR.sub l_MAXPAGES (JV.int 1)))
                pure ()
            if true then
                let mut l_index : JV := (JR.asI l_startPage)
                repeat
                    if !(JR.truth (<- JR.le l_index l_endPage)) then break
                    if JR.truth (<- JR.le l_index l_lastPage) then
                        let mut l_tempDocument : JV := (<- JR.aget l_documents l_index)
                        let _ := (<- JR.call (<- JR.aget l_inventoryNodes l_index) "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_tempDocument, (<- JR.getStatic "SearchData" "TOTAL_NUMBER_PAGES"), (<- JR.call (<- JR.new "Integer" #[(<- JR.add l_lastPage (JV.int 1))]) "toString_0" #[])])])
                        let _ := (<- JR.call (<- JR.aget l_inventoryNodes l_index) "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_tempDocument, (<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS"), (<- JR.call (<- JR.new "Integer" #[l_numberOfResults]) "toString_0" #[])])])
                        if true then
                            let mut l_pageIndex : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.le l_pageIndex l_lastPage)) then break
                                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_searchRequest "getFileBaseName_0" #[])])
                                if JR.truth (<- JR.gt (<- JR.call l_stringBuffer "length_0" #[]) (JV.int 0)) then
                                    if JR.truth (<- JR.ne l_pageIndex (JV.int 0)) then
                                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "Integer" "toString_1" #[l_pageIndex])])
                                        pure ()
                                    let _ := (<- JR.call (<- JR.aget l_inventoryNodes l_index) "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_tempDocument, (<- JR.getStatic "SearchData" "PAGE_INFO"), (<- JR.callStatic "Integer" "toString_1" #[l_pageIndex]), (<- JR.call l_stringBuffer "toString_0" #[])])])
                                    pure ()
                                else
                                    let _ := (<- JR.call (<- JR.aget l_inventoryNodes l_index) "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_4" #[l_tempDocument, (<- JR.getStatic "SearchData" "PAGE_INFO"), (<- JR.callStatic "Integer" "toString_1" #[l_pageIndex]), (<- JR.getStatic "SearchData" "SEARCH")])])
                                    pure ()
                                l_pageIndex := (JR.inc l_pageIndex)
                                pure ()
                            pure ()
                        let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_tempDocument])
                        JR.aset l_productListingPages l_index (<- JR.call (<- JR.new "StoreTransformer" #[l_abeClientInformation, (<- JR.new "TransformInfoHttpSearch" #[l_searchRequest])]) "translate_1" #[l_success])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.eq l_savedPagesInRange (JV.int 0)) then
                let mut l_result : JV := (<- JR.call this "getNoResults_2" #[l_viewDocumentInterface, l_inventoryNode])
                JR.aset l_productListingPages (JV.int 0) (<- JR.call (<- JR.new "StoreTransformer" #[l_abeClientInformation, (<- JR.new "TransformInfoHttpSearch" #[l_searchRequest])]) "translate_1" #[l_result])
                pure ()
            return l_productListingPages
        else
            return JV.null
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (JV.str "search"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventorySearchUtil",
    javaName := "views.generic.inventory.InventorySearchUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonPhoneStrings", JV.null), ("basicItemData", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getBasicItemIdColumn_1", #["SearchRequest"], false, m_getBasicItemIdColumn_1), 
        ("getNoResults_2", #["TransformDocumentInterface", "Node"], false, m_getNoResults_2), 
        ("search_3", #["AbeClientInformationInterface", "SearchRequest", "BasicArrayList"], false, m_search_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventorySearchUtil


