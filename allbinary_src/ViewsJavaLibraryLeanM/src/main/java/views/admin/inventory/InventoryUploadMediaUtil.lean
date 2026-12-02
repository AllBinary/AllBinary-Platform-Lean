-- Generated Code Do Not Modify
-- package views.admin.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryUploadMediaUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "mediaUtil" (<- JR.callStatic "MediaUtil" "getInstance_0" #[])
    JR.setField this "LARGEWIDTH" (JR.asI (JV.int 1024))
    JR.setField this "LARGEHEIGHT" (JR.asI (JV.int 1024))
    JR.setField this "MEDIUMWIDTH" (JR.asI (JV.int 256))
    JR.setField this "MEDIUMHEIGHT" (JR.asI (JV.int 256))
    JR.setField this "SMALLWIDTH" (JR.asI (JV.int 128))
    JR.setField this "SMALLHEIGHT" (JR.asI (JV.int 128))
    JR.setField this "SMALL" (JV.str "Small")
    JR.setField this "MEDIUM" (JV.str "Medium")
    JR.setField this "LARGE" (JV.str "Large")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_saveFiles_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_byteArray : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    let mut l_mediaData : JV := (JR.arg jargs 2)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Start FileName: ") l_fileName), this, (JV.str "saveFiles()")])
        pure ()
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_fileName]) then
        throw (<- JR.new "Exception" #[(JV.str "Image File Name Was Null")])
    let mut l_fileUtil : JV := (<- JR.callStatic "FileUtil" "getInstance_0" #[])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "storeFrontInterface") "getCurrentHostNamePath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[])])
    let mut l_fullPath : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let mut l_imageDirectoryFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[l_fullPath])
    if JR.truth (JR.not (<- JR.call l_imageDirectoryFile "isDirectory_0" #[])) then
        throw (<- JR.new "Exception" #[(JV.str "Unable to save file to non existant directory")])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fullPath])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_mediaData "getName_0" #[])])
    let mut l_originalImageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call l_stringBuffer "toString_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Saving Original Image: ") l_originalImageFile), this, (JV.str "saveFiles()")])
        pure ()
    let _ := (<- JR.call l_originalImageFile "createNewFile_0" #[])
    let _ := (<- JR.call l_fileUtil "write_2" #[(<- JR.new "ByteArrayInputStream" #[l_byteArray]), l_originalImageFile])
    let mut l_uploadMedia : JV := (<- JR.callStatic "UploadMediaSingleton" "getInstance_0" #[])
    let mut l_isMediaSupported : JV := (<- JR.cor (<- JR.call l_uploadMedia "isWriterSupported_1" #[(<- JR.call l_mediaData "getName_0" #[])]) (do pure (<- JR.call l_uploadMedia "isReaderSupported_1" #[(<- JR.call l_mediaData "getName_0" #[])])))
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Is Image Type: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_mediaData "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " supported: ")])
        let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_isMediaSupported])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "saveFiles()")])
        pure ()
    let mut l_defaultMediaData : JV := (<- JR.callStatic "MediaData" "getDefault_0" #[])
    let _ := (<- JR.call this "setFileNames_1" #[l_fileName])
    if JR.truth l_isMediaSupported then
        let mut l_isMediaResizable : JV := (<- JR.call l_uploadMedia "isWriterMedia_2" #[(<- JR.call l_mediaData "getName_0" #[]), (<- JR.getField (<- JR.callStatic "MediaTypeData" "getInstance_0" #[]) "RESIZABLE_MEDIA")])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Is ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_mediaData "toString_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Image Resize Supported:")])
            let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call l_uploadMedia "isSupported_1" #[(<- JR.call l_mediaData "getName_0" #[])])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " WriterMedia: ")])
            let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_isMediaResizable])
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "saveFiles()")])
            pure ()
        if JR.truth l_isMediaResizable then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Saving Small Image: ") (<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[])), this, (JV.str "saveFiles()")])
                pure ()
            let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[]), l_fullPath, l_mediaData, (<- JR.getField this "SMALLWIDTH"), (<- JR.getField this "SMALLHEIGHT")])
            let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getMediumImage_0" #[]), l_fullPath, l_mediaData, (<- JR.getField this "MEDIUMWIDTH"), (<- JR.getField this "MEDIUMHEIGHT")])
            let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getLargeImage_0" #[]), l_fullPath, l_mediaData, (<- JR.getField this "LARGEWIDTH"), (<- JR.getField this "LARGEHEIGHT")])
            pure ()
        else
            let mut l_isConvertable : JV := (<- JR.call l_mediaData "isConvertableTo_1" #[l_defaultMediaData])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Converting: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_defaultMediaData "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " into ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_mediaData "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " if Convertable is it: ")])
                let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[l_isConvertable])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "saveFiles()")])
                pure ()
            if JR.truth l_isConvertable then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Saving Small Image: ") (<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[])), this, (JV.str "saveFiles()")])
                    pure ()
                let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[]), l_fullPath, l_defaultMediaData, (<- JR.getField this "SMALLWIDTH"), (<- JR.getField this "SMALLHEIGHT")])
                let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getMediumImage_0" #[]), l_fullPath, l_defaultMediaData, (<- JR.getField this "MEDIUMWIDTH"), (<- JR.getField this "MEDIUMHEIGHT")])
                let _ := (<- JR.call (<- JR.getField this "mediaUtil") "saveImageFile_6" #[l_originalImageFile, (<- JR.call (<- JR.getField this "itemInterface") "getLargeImage_0" #[]), l_fullPath, l_defaultMediaData, (<- JR.getField this "LARGEWIDTH"), (<- JR.getField this "LARGEHEIGHT")])
                pure ()
            else
                let mut l_smallImageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[])])
                let _ := (<- JR.call l_smallImageFile "createNewFile_0" #[])
                let _ := (<- JR.call l_fileUtil "write_2" #[(<- JR.new "ByteArrayInputStream" #[l_byteArray]), l_smallImageFile])
                let mut l_mediumImageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getMediumImage_0" #[])])
                let _ := (<- JR.call l_smallImageFile "createNewFile_0" #[])
                let _ := (<- JR.call l_fileUtil "write_2" #[(<- JR.new "ByteArrayInputStream" #[l_byteArray]), l_mediumImageFile])
                let mut l_largeImageFile : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getSmallImage_0" #[])])
                let _ := (<- JR.call l_largeImageFile "createNewFile_0" #[])
                let _ := (<- JR.call l_fileUtil "write_2" #[(<- JR.new "ByteArrayInputStream" #[l_byteArray]), l_largeImageFile])
                pure ()
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "END"), this, (JV.str "saveFiles()")])
        pure ()
    return (<- JR.getField this "itemInterface")


def m_setFileNames_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileName : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callStatic "MediaData" "getDefault_0" #[]) "getName_0" #[])])
    let mut l_END : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SMALL")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_END])
    let mut l_newImageFileName : JV := (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "itemInterface") "setSmallImage_1" #[l_newImageFileName])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "MEDIUM")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_END])
    l_newImageFileName := (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "itemInterface") "setMediumImage_1" #[l_newImageFileName])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "LARGE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_END])
    l_newImageFileName := (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call (<- JR.getField this "itemInterface") "setLargeImage_1" #[l_newImageFileName])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeFrontInterface : JV := (JR.arg jargs 0)
    let mut l_itemInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "storeFrontInterface" l_storeFrontInterface
    JR.setField this "itemInterface" l_itemInterface
    pure this

initialize JR.registerClass {
    name := "InventoryUploadMediaUtil",
    javaName := "views.admin.inventory.InventoryUploadMediaUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("mediaUtil", JV.null), ("LARGEWIDTH", (JV.int 0)), ("LARGEHEIGHT", (JV.int 0)), ("MEDIUMWIDTH", (JV.int 0)), ("MEDIUMHEIGHT", (JV.int 0)), ("SMALLWIDTH", (JV.int 0)), ("SMALLHEIGHT", (JV.int 0)), ("SMALL", JV.null), ("MEDIUM", JV.null), ("LARGE", JV.null), ("storeFrontInterface", JV.null), ("itemInterface", JV.null)],
    statics := #[],
    methods := #[
        ("saveFiles_3", #["byteArr", "String", "MediaData"], false, m_saveFiles_3), 
        ("setFileNames_1", #["String"], false, m_setFileNames_1), 
        ("jinit_2", #["StoreFrontInterface", "ItemInterface"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryUploadMediaUtil


