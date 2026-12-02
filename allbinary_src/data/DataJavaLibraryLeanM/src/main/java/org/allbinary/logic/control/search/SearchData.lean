-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SearchData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SearchData",
    javaName := "org.allbinary.logic.control.search.SearchData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("TOTAL_NUMBER_PAGES", (JV.str "SEARCHDATA_TOTALNUMBEROFPAGES")), ("TOTAL_NUMBER_ITEMS_ON_THIS_PAGE", (JV.str "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE")), ("TOTAL_NUMBER_ITEMS", (JV.str "SEARCHDATA_TOTALNUMBEROFITEMS")), ("DEFAULT_PAGE_LENGTH", (JR.asI (JV.int 10))), ("GENERATESTATICPAGES", (JV.str "Generate Static Pages")), ("SEARCHBYSUMMARY", (JV.str "Search By Summary")), ("SEARCHBYDESCRIPTION", (JV.str "Search By Description")), ("SEARCHBYCATEGORY", (JV.str "Search By Category")), ("SEARCHCATEGORIES", (JV.str "Search Categories")), ("FILENAME", (JV.str "SEARCHDATA_BASEFILENAME")), ("COLUMNNAME", (JV.str "COLUMN_NAME")), ("COLUMNVALUE", (JV.str "COLUMN_VALUE")), ("PARAMS", (JV.str "SEARCHDATA_PARAMS")), ("LENGTH", (JV.str "SEARCHDATA_LENGTH")), ("ORDER", (JV.str "SEARCHDATA_ORDER")), ("PAGE", (JV.str "SEARCHDATA_PAGE")), ("FIELDS", (JV.str "SEARCHDATA_FIELDS")), ("FIELD", (JV.str "SEARCHDATA_FIELD")), ("SORTBY", (JV.str "SEARCHDATA_SORTBY")), ("TYPE", (JV.str "SEARCHDATA_TYPE")), ("PAGE_INFO", (JV.str "pageInfo")), ("SEARCH", (JV.str "search")), ("MAKEPUBLIC", (JV.str "Make Public"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SearchData


