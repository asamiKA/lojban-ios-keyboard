# lojban-ios-keyboard

# Lojban iOS Keyboard / iOS用ロジバンキーボード / lo lojbo ckiku

## English

An iOS keyboard extension prototype for Lojban. No autocorrect, so
`tatpi` stays `tatpi` instead of becoming `tarp`. No full access, no
network. The word list is embedded.

Features:
- QWERTY layout without h/q/w; apostrophe on the main layer
- Prefix completion from an embedded word list
- Place structure shown under the candidate bar (long-press a candidate)
- No full access required, no network use

Structure:
- `LojbanKeyboard/KeyboardViewController.swift` — keyboard extension
- `LojbanKeyboard/words.json` — embedded word list with place structures

### Install on an iPhone

This repository contains the extension's source files, not a ready-made
Xcode project or an App Store app. You need a Mac with Xcode, an Apple
account for signing, and an iPhone connected to the Mac.

1. Download or clone this repository. In Xcode, create a new iOS App
   project (the containing app can use the default template).
2. Select **File > New > Target**, choose **Custom Keyboard Extension**,
   and give it a name such as `LojbanKeyboard`.
3. Replace the contents of the extension's generated
   `KeyboardViewController.swift` with the contents of the repository's
   `LojbanKeyboard/KeyboardViewController.swift`. Make sure the file belongs
   to the keyboard extension target.
4. Add `LojbanKeyboard/words.json` to the project. In the file inspector,
   check the keyboard extension under **Target Membership** so the file
   is included in the extension bundle.
5. In the extension's Info.plist, check
   `NSExtension > NSExtensionAttributes > RequestsOpenAccess` is `NO`
   (or absent). The keyboard does not need **Allow Full Access**.
   Keep the template's principal class pointing to
   `$(PRODUCT_MODULE_NAME).KeyboardViewController`.
6. In **Signing & Capabilities** for both the app and keyboard extension
   targets, select your development team and enable automatic signing.
   Use unique bundle identifiers if Xcode reports a signing conflict;
   the extension's identifier must start with the app's identifier plus `.`.
7. Connect and unlock your iPhone, trust the Mac if prompted, select the
   containing app scheme and your iPhone in Xcode, and press **Run**
   (Cmd+R). Follow any prompts to enable Developer Mode or trust the
   developer on the iPhone.
8. On the iPhone, open **Settings > General > Keyboard > Keyboards > Add
   New Keyboard**, then select the keyboard extension. Open a text field
   and use the globe key to switch to it. Type `ta` to see completions;
   tap a candidate to insert it.

With a free Apple account's Personal Team, the development provisioning
profile expires after seven days. To renew it, reconnect the iPhone and
run the containing app from Xcode again with the same team and bundle
identifiers. If the keyboard is no longer enabled, add it again in Settings.

License: MIT for the code. Lojban vocabulary, grammar, and language
definition materials are explicitly in the public domain (Logical
Language Group): https://mw.lojban.org/papri/lojbo_karni_number_18/19
So the full gismu/cmavo word forms and LLG definitions can be bundled.
Community-edited definitions (e.g. jbovlaste/lensisku) are not included
here; check their terms separately before bundling those.

## 日本語

ロジバン用のiOSキーボード拡張プロトタイプ。自動修正がないので、
`tatpi` が `tarp` に化けない。フルアクセス不要、通信なし。
単語リストはアプリ内に埋め込み。

機能:
- h/q/wを除いたQWERTY配置、アポストロフィをメイン層に配置
- 埋め込み単語リストによる前方一致補完
- 候補バーの下に場所構造を表示（候補の長押しでも表示）
- フルアクセス不要、ネットワーク使用なし

構成:
- `LojbanKeyboard/KeyboardViewController.swift` — キーボード拡張本体
- `LojbanKeyboard/words.json` — 場所構造つき単語リスト

実機でのビルド:
詳しい手順は上の英語の「Install on an iPhone」を参照。

1. XcodeでiOSアプリプロジェクトを作り、Custom Keyboard Extension
   ターゲットを追加する。
2. 拡張のビューコントローラを `KeyboardViewController.swift` に置き換える。
3. `words.json` を拡張ターゲットに追加する。
4. 拡張のInfo.plistで `NSExtension > NSExtensionAttributes >
   RequestsOpenAccess` をNOにする（または省略する）。
5. 実機で実行し、設定＞一般＞キーボード＞キーボードで有効化する。

無料Apple IDでの7日ごとの更新: 無料Apple IDでXcodeから入れたアプリは
7日で期限切れになる。更新は、iPhoneをMacにつなぎ、Xcodeで
プロジェクトを開いてiPhoneを選び、Run（Cmd+R）を押すだけ。
再署名と再インストール後、必要なら設定からキーボードを再追加する。
bundle IDとPersonal Teamを変えないこと。

ライセンス: コードはMIT。ロジバンの語彙・文法・言語定義資料は
Logical Language Groupにより明示的にパブリックドメインとされている:
https://mw.lojban.org/papri/lojbo_karni_number_18/19
したがって全gismu/cmavoの語形とLLGの定義は同梱できる。
jbovlaste/lensisku等のコミュニティ編集の定義はここには含まれておらず、
同梱する場合はそちらの条件を別途確認すること。

## la lojban.

ti ckiku be lo iOS ke lojbo ciska .i na se sisti lo lerfu
.i lo tatpi cu stali lo tatpi .i na se curmi lo ka pilno ro da
.i na se benji lo datni

lo ka kakne:
- lo QWERTY be na se kansa lo h .e lo q .e lo w
  .i lo apostrofo cu cpana
- lo ka jmina lo valsi poi cfari
- lo ka jarco lo xamgu be lo valsi
- na curmi lo ka pilno ro da .i na benji

lo girzu:
- `LojbanKeyboard/KeyboardViewController.swift` — lo ckiku
- `LojbanKeyboard/words.json` — lo valsi liste

lo ka zbasu:
1. ko zbasu lo iOS pilno .i ko jmina lo Custom Keyboard Extension
2. ko basti lo `KeyboardViewController.swift`
3. ko jmina lo `words.json`
4. ko setca lo `RequestsOpenAccess` lo NO
5. ko pilno .i ko curmi ti'u lo Settings

lo ka benji ze'i lo ze djedi: lo pilno poi se benji lo nonpay Apple ID
cu fanmo ca lo ze djedi .i ko jorne lo iPhone lo Mac
.i ko kargau lo Xcode .i ko cuxna lo iPhone .i ko pilno lo Run
.i ko catlu lo English be lo ka zbasu

lo licence: MIT .i lo lojbo valsi .e lo gerna cu se curmi ro da
.i lo jbovlaste diknu na se kansa
