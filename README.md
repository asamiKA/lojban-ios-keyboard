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
- `demo/index.html` — browser demo of layout and completion logic

Try the demo: open `demo/index.html` in a browser. Type `ta` and
candidates appear; tap to insert.

Build on device:
1. Create an iOS app project in Xcode, add a Custom Keyboard Extension target.
2. Replace the extension's view controller with `KeyboardViewController.swift`.
3. Add `words.json` to the extension target.
4. In the extension Info.plist set `RequestsOpenAccess` to NO.
5. Run on device, enable in Settings > General > Keyboard > Keyboards.

Free Apple ID: re-signing every 7 days. Apps installed from Xcode with a
free Apple ID expire after 7 days. To renew, connect the iPhone to the
Mac, open the project in Xcode, select your iPhone, and press Run
(Cmd+R). Xcode re-signs and reinstalls; the keyboard stays enabled.
Keep the same bundle ID and Personal Team so settings persist.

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
- `demo/index.html` — 配置と補完ロジックのブラウザデモ

デモの試し方: `demo/index.html` をブラウザで開く。`ta` と打つと
候補が出て、タップで入力される。

実機でのビルド:
1. XcodeでiOSアプリプロジェクトを作り、Custom Keyboard Extension
   ターゲットを追加する。
2. 拡張のビューコントローラを `KeyboardViewController.swift` に置き換える。
3. `words.json` を拡張ターゲットに追加する。
4. 拡張のInfo.plistで `RequestsOpenAccess` をNOにする。
5. 実機で実行し、設定＞一般＞キーボード＞キーボードで有効化する。

無料Apple IDでの7日ごとの更新: 無料Apple IDでXcodeから入れたアプリは
7日で期限切れになる。更新は、iPhoneをMacにつなぎ、Xcodeで
プロジェクトを開いてiPhoneを選び、Run（Cmd+R）を押すだけ。
再署名と再インストールが走り、キーボードの設定はそのまま残る。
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
- `demo/index.html` — lo ka troci

ko kargau lo `demo/index.html` .i ko ciska lo `ta`
.i lo valsi cu jarco

lo ka zbasu:
1. ko zbasu lo iOS pilno .i ko jmina lo Custom Keyboard Extension
2. ko basti lo `KeyboardViewController.swift`
3. ko jmina lo `words.json`
4. ko setca lo `RequestsOpenAccess` lo NO
5. ko pilno .i ko curmi ti'u lo Settings

lo ka benji ze'i lo ze djedi: lo pilno poi se benji lo nonpay Apple ID
cu fanmo ca lo ze djedi .i ko jorne lo iPhone lo Mac
.i ko kargau lo Xcode .i ko cuxna lo iPhone .i ko pilno lo Run
.i lo ckiku cu stali

lo licence: MIT .i lo lojbo valsi .e lo gerna cu se curmi ro da
.i lo jbovlaste diknu na se kansa
