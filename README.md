# Editor Restart (Godot 4 addon)

[English](#english) | [日本語](#日本語)

![Editor Restart in action: click the restart button, see the unsaved scenes, then cancel or restart](docs/demo.webp)

## English

Adds a one-click editor restart button to the Godot editor's main toolbar (next to the Run Project button).

![The restart button next to the Run Project button](docs/toolbar.png)

### Features
- Restart the editor with a single click (no need to go through *Project > Reload Current Project*).
- If there are unsaved scenes, scripts or resources, a dialog lists them before restarting.
  - Click an item to jump to it and save it.
  - Choose Restart Without Saving to discard the changes and restart.

  ![Unsaved Changes dialog listing two modified scenes](docs/unsaved-dialog.png)
- Ignores false "modified" flags on `.gdshader` files whose contents are identical to the file on disk.

### Requirements
- Godot 4.4 or later (developed and tested on Godot 4.7)

### Installation
1. Copy `addons/editor_restart/` into your project's `addons/` folder.
2. Open Project > Project Settings > Plugins and enable Editor Restart.

## 日本語

Godot エディターの上のツールバーに、エディターを再起動するボタンを足すアドオンです。「プロジェクトを実行」ボタンの左隣に、回る矢印（↻）のボタンが出ます。

上のアニメーションは、2 つのシーンを編集したまま再起動ボタンを押し、未保存の一覧を確かめてから Cancel で戻る様子です（仮のシーンを使った例）。

![「プロジェクトを実行」の左にある再起動ボタン](docs/toolbar.png)

### 入れ方

1. このリポジトリの `addons/editor_restart/` フォルダーを、自分のプロジェクトの `addons/` フォルダーにコピーします。`addons/` が無ければ作ります。
2. Godot でそのプロジェクトを開き、メニューの「プロジェクト > プロジェクト設定」を開きます。
3. 「プラグイン」タブの Editor Restart の「有効」にチェックを入れます。
4. ツールバーに再起動ボタンが出ます。出ないときは、一度エディターを開き直します。

### 使い方

- ボタンを押すと、エディターが閉じて同じプロジェクトを開き直します。「プロジェクト > 現在のプロジェクトを再読み込み」を選ぶのと同じ結果です。
- 未保存のシーン、スクリプト、リソースがあるときは、再起動する前に Unsaved Changes というダイアログが開き、未保存のものが一覧で出ます。
  - 一覧の項目をクリックすると、そのシーンやスクリプトに移動します。保存してからもう一度ボタンを押します。
  - Restart Without Saving を押すと、変更を捨てて再起動します。
  - Cancel を押すと、何もせずに戻ります。
- 一覧が長いときは 12 件までが出ます。

![未保存のシーン2つが並んだ確認ダイアログ](docs/unsaved-dialog.png)

内容がディスク上のファイルと同じなのに編集済みと扱われる `.gdshader` は、未保存の一覧に出しません。

### 動作環境

Godot 4.4 以降です（Godot 4.7 で開発・動作確認）。

## License
MIT
