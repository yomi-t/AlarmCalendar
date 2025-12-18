# AlarmCalendar

AlarmCalendarは、SwiftUIで構築されたiOSカレンダーアプリケーションです。イベント管理と繰り返し予定の機能を備えた、シンプルで使いやすいカレンダーアプリです。

## 機能

- 📅 **月表示カレンダー**: スワイプで月を切り替え可能
- ✏️ **イベント管理**: イベントの作成、編集、削除
- 🔄 **繰り返し予定**: 毎日、毎週、毎月、毎年の繰り返し設定
- 🏷️ **カテゴリー管理**: 色分けされたカテゴリー（仕事、個人、家族、趣味、その他）
- 📋 **選択日のイベント表示**: カレンダー下部に選択した日のイベント一覧を表示
- ⌨️ **キーボード管理**: テキストフィールド外をタップまたはスクロールでキーボードを閉じる

## 技術スタック

- **言語**: Swift 5.0
- **UIフレームワーク**: SwiftUI
- **データ永続化**: SwiftData
- **アーキテクチャ**: MVVM
- **テスティング**: Swift Testing (Unit Tests), XCTest (UI Tests)
- **対応OS**: iOS 26.2+
- **開発環境**: Xcode 26.2

## プロジェクト構成

```
AlarmCalendar/
├── AlarmCalendar/              # メインアプリターゲット
│   ├── AlarmCalendarApp.swift  # アプリエントリーポイント
│   ├── ContentView.swift       # ルートビュー
│   ├── Models/                 # SwiftDataモデル
│   ├── ViewModels/             # MVVMビューモデル
│   ├── Views/                  # SwiftUIビュー
│   │   ├── Calendar/           # カレンダー表示コンポーネント
│   │   ├── EventList/          # イベント表示コンポーネント
│   │   └── EventForm/          # イベント作成/編集フォーム
│   ├── Utilities/              # ヘルパー関数と拡張機能
│   └── Assets.xcassets/        # アイコン、カラー、画像
├── AlarmCalendarTests/         # ユニットテスト
└── AlarmCalendarUITests/       # UIテスト
```

## セットアップ

### 必要要件

- macOS (最新版推奨)
- Xcode 26.2以降
- iOS 26.2以降のシミュレーターまたはデバイス

### インストール

1. リポジトリをクローン:
```bash
git clone <repository-url>
cd AlarmCalendar
```

2. Xcodeでプロジェクトを開く:
```bash
open AlarmCalendar.xcodeproj
```

3. シミュレーターまたはデバイスを選択してビルド&実行 (⌘R)

## ビルドとテスト

### ビルド

```bash
# デバッグビルド
xcodebuild -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -configuration Debug build

# リリースビルド
xcodebuild -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -configuration Release build
```

### テスト実行

```bash
# すべてのテストを実行
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro'

# ユニットテストのみ
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -only-testing:AlarmCalendarTests

# UIテストのみ
xcodebuild test -project AlarmCalendar.xcodeproj -scheme AlarmCalendar -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -only-testing:AlarmCalendarUITests
```

### ビルドクリーン

```bash
xcodebuild clean -project AlarmCalendar.xcodeproj -scheme AlarmCalendar
```

## アーキテクチャ

### MVVMパターン

- **Models**: SwiftDataを使用したデータモデル (`CalendarEvent`, `RecurrenceRule`, `EventCategory`)
- **ViewModels**: ビジネスロジックと状態管理 (`CalendarViewModel`, `EventFormViewModel`)
- **Views**: SwiftUIによるUI実装

### データモデル

- **CalendarEvent**: イベントの基本情報と繰り返しルールを格納
- **RecurrenceInstance**: 繰り返しイベントの表示用インスタンス（データベースには保存しない）
- **EventCategory**: 定義済みカテゴリー（仕事、個人、家族、趣味、その他）

### 繰り返しイベントシステム

効率的な設計のため、繰り返しイベントは1つのレコードとしてデータベースに保存し、表示時に動的にインスタンスを生成します。

## 開発ガイド

### Swift Concurrency

このプロジェクトでは、Swift Concurrencyを有効にしており、`MainActor`分離がデフォルトで適用されています。

### テストフレームワーク

- **ユニットテスト**: Swift Testingフレームワークを使用（`@Test`マクロ）
- **UIテスト**: XCTestフレームワークを使用

## ライセンス

このプロジェクトのライセンス情報については、LICENSEファイルを参照してください。

## 開発者

Bundle Identifier: `com.ito.taiga.AlarmCalendar`
Development Team: 2KUQ5AS45S

## 貢献

バグ報告や機能リクエストは、Issuesでお知らせください。
