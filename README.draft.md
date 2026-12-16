# Editor Restart

[日本語](#日本語) | [English](#english)

## 日本語

Godot 4 のエディター拡張（プラグイン）です。

- エディターのツールバーに、ワンクリックで再起動するボタンを追加します
- 未保存のシーン・スクリプト・リソースがあれば、再起動の前に一覧で知らせます
- 一覧の項目をクリックすると、その場所へ移動して保存しに行けます

### スクリーンショット

再起動ボタンを押し、未保存の一覧を確認してから Cancel で戻る様子です（仮のシーンを使用）。

![再起動ボタンを押し、未保存のシーンを確認して Cancel で戻る様子](docs/demo.webp)

「プロジェクトを実行」ボタンの隣に追加される再起動ボタンです。

![「プロジェクトを実行」の左にある再起動ボタン](docs/toolbar.png)

未保存のシーンが2つ並んだ確認ダイアログです。

![未保存のシーン2つが並んだ確認ダイアログ](docs/unsaved-dialog.png)

### 使い方

動作環境: Godot 4.4 以降（README では Godot 4.7 で開発・動作確認）。

インストール:

1. このリポジトリの `addons/editor_restart/` を、自分のプロジェクトの `addons/` フォルダーにコピーします。
2. 「プロジェクト → プロジェクト設定 → プラグイン」で「Editor Restart」を有効にします。

操作:

- ツールバーの再起動ボタンを押すと、エディターが再起動します。
- 未保存の変更があるときは、一覧のダイアログが出ます。項目をクリックするとその場所へ移動します。変更を捨てて再起動するときは「Restart Without Saving」を選びます。

### 使った技術

- GDScript（Godot のスクリプト言語）。エディター拡張（`EditorPlugin`）として実装
- ライセンス: MIT（[LICENSE](LICENSE)）

---

## English

A Godot 4 editor plugin.

- Adds a one-click restart button to the editor toolbar.
- If there are unsaved scenes, scripts or resources, it lists them before restarting.
- Clicking an item in the list takes you to it so you can save it.

### Screenshots

Pressing the restart button, checking the unsaved list, then cancelling (placeholder scenes used).

![Pressing the restart button, checking unsaved scenes, then cancelling](docs/demo.webp)

The restart button, added next to the Run Project button.

![The restart button next to the Run Project button](docs/toolbar.png)

The confirmation dialog listing two unsaved scenes.

![Unsaved Changes dialog listing two modified scenes](docs/unsaved-dialog.png)

### Usage

Requirements: Godot 4.4 or later (the existing README states it was developed and tested on Godot 4.7).

Installation:

1. Copy `addons/editor_restart/` from this repository into your project's `addons/` folder.
2. In Project > Project Settings > Plugins, enable "Editor Restart".

Operation:

- Press the restart button on the toolbar to restart the editor.
- If there are unsaved changes, a dialog lists them. Click an item to jump to it. To discard changes and restart, choose "Restart Without Saving".

### Technology

- GDScript (Godot's scripting language), implemented as an editor plugin (`EditorPlugin`)
- License: MIT ([LICENSE](LICENSE))
