-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadItemData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DownloadItemData",
    javaName := "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NAME", (JV.str "DOWNLOADITEM_NAME")), ("ID", (JV.str "DOWNLOADITEM_ID")), ("SYSTEM", (JV.str "DOWNLOADITEM_SYSTEM")), ("PLATFORM", (JV.str "DOWNLOADITEM_PLATFORM")), ("SPECIAL_NAME", (JV.str "DOWNLOADITEM_SPECIAL_NAME")), ("VERSION", (JV.str "DOWNLOADITEM_VERSION")), ("CHANGES", (JV.str "DOWNLOADITEM_CHANGES")), ("LICENSE_FILE", (JV.str "DOWNLOADITEM_LICENSE_FILE")), ("FILE", (JV.str "DOWNLOADITEM_FILE")), ("EXTRA_FILES", (JV.str "DOWNLOADITEM_EXTRA_FILES")), ("SIZE", (JV.str "DOWNLOADITEM_SIZE")), ("VALID_TIME", (JV.str "DOWNLOADITEM_VALID_TIME")), ("VALID_TIME_YEARS", (JV.str "DOWNLOADITEM_VALID_TIME_YEAR")), ("VALID_TIME_MONTHS", (JV.str "DOWNLOADITEM_VALID_TIME_MONTH")), ("VALID_TIME_DAYS", (JV.str "DOWNLOADITEM_VALID_TIME_DAY")), ("VALID_TIME_HOURS", (JV.str "DOWNLOADITEM_VALID_TIME_HOUR")), ("VALID_TIME_MINUTES", (JV.str "DOWNLOADITEM_VALID_TIME_MINUTES")), ("VALID_TIME_SECONDS", (JV.str "DOWNLOADITEM_VALID_TIME_SECONDS")), ("RETRIES", (JV.str "DOWNLOADITEM_RETRIES"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadItemData


