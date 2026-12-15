# Editor Restart (Godot 4 addon)

[English](#english) | [日本語](#日本語)

![Editor Restart in action: click the restart button, see the unsaved scenes, then cancel or restart](docs/demo.webp)

## English

Adds a **one-click editor restart button** to the Godot editor's main toolbar (next to the Run Project button).

![The restart button next to the Run Project button](docs/toolbar.png)

### Features
- Restart the editor with a single click (no need to go through *Project > Reload Current Project*).
- If there are unsaved scenes, scripts or resources, a dialog lists them before restarting.
  - Click an item to jump to it and save it.
  - Choose **Restart Without Saving** to discard the changes and restart.

  ![Unsaved Changes dialog listing two modified scenes](docs/unsaved-dialog.png)
- Ignores false "modified" flags on `.gdshader` files whose contents are identical to the file on disk.

### Requirements
- Godot 4.4 or later (developed and tested on Godot 4.7)

### Installation
1. Copy `addons/editor_restart/` into your project's `addons/` folder.
2. Open **Project > Project Settings > Plugins** and enable **Editor Restart**.

## 日本語

Godotエディターのメインツールバー（「プロジェクトを実行」ボタンの隣）に、**ワンクリックでエディターを再起動するボタン**を追加します。

上のアニメーションは、2つのシーンを編集したまま再起動ボタン（↻）を押し、未保存の一覧を確かめてから「Cancel」で戻る様子です（仮のシーンを使った例）。

![「プロジェクトを実行」の左にある再起動ボタン](docs/toolbar.png)

### できること
- ボタン1つでエディターを再起動（「プロジェクト > 現在のプロジェクトを再読み込み」を辿る必要なし）
- 未保存のシーン・スクリプト・リソースがあれば、再起動前に一覧をダイアログで表示
  - 項目をクリックするとその場所へジャンプ（保存しに行ける）
  - **Restart Without Saving** を選ぶと変更を破棄して再起動

  ![未保存のシーン2つが並んだ確認ダイアログ](docs/unsaved-dialog.png)
- 内容がディスク上と同一なのに編集済み扱いになる `.gdshader` は警告から除外

### 動作環境
- Godot 4.4以降（Godot 4.7で開発・動作確認）

### インストール
1. `addons/editor_restart/` をプロジェクトの `addons/` フォルダへコピー
2. **プロジェクト > プロジェクト設定 > プラグイン** で **Editor Restart** を有効化

## License
MIT
