#Requires AutoHotkey v2.0

vk1D:: ; 無変換キー

{
    ; 現在のクリップボードを保存
    oldClip := ClipboardAll()

    ; 一時的にクリップボードを空にする
    A_Clipboard := ""

    ; コピーを試す
    Send("^c")

    ; コピー完了待ち
    ClipWait(0.3)


    ; 文字列コピーの場合
    if (IsClipboardText())
    {
        ; 選択解除
        Send("{Right}")

        return
    }


    ; ファイル・フォルダコピーの場合
    if (IsClipboardFile())
    {
        ; 元のクリップボードを復元
        A_Clipboard := oldClip

        return
    }


    ; コピー対象なし → ペースト
    A_Clipboard := oldClip
    Send("^v")
}



; クリップボードに文字列があるか確認
IsClipboardText()
{
    ; CF_UNICODETEXT = 13
    return DllCall(
        "IsClipboardFormatAvailable",
        "UInt",
        13
    )
}



; クリップボードにファイル情報があるか確認
IsClipboardFile()
{
    ; CF_HDROP = 15
    return DllCall(
        "IsClipboardFormatAvailable",
        "UInt",
        15
    )
}