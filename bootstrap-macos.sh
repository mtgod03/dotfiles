#!/usr/bin/env bash
# NOTE: https://news.mynavi.jp/article/osxhack-178/

# 文頭を自動で大文字にしないようにする
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false

# F1, F2, ... を標準のファンクションキーとして使用する
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true

# トラックパッドの感度を最大にする
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 3.0

# Magic Trackpad を静音クリックにする
defaults write com.apple.AppleMultitouchTrackpad ActuationStrength -int 0

# バッテリー残量をパーセントで表示する
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

# Dock のアイコンサイズを 40 にする
defaults write com.apple.dock tilesize -int 40

# デスクトップのアイコンをグリッドに沿うようにする
# 設定対象は arrangeBy だが arrangeBy のみを設定すると再起動時に設定が元に戻る
plutil -replace 'DesktopViewSettings.IconViewSettings' -json '{
  "arrangeBy": "grid",
  "backgroundColorBlue": 1,
  "backgroundColorGreen": 1,
  "backgroundColorRed": 1,
  "backgroundType": 0,
  "gridOffsetX": 0,
  "gridOffsetY": 0,
  "gridSpacing": 54,
  "iconSize": 64,
  "labelOnBottom": true,
  "showIconPreview": true,
  "showItemInfo": false,
  "textSize": 12,
  "viewOptionsVersion": 1
}' ~/Library/Preferences/com.apple.finder.plist

# Finder のデフォルト表示をカラム形式にする
# （すでに存在しているディレクトリは個別に表示形式を記録しているため、この設定は反映されない）
defaults write com.apple.finder FXPreferredViewStyle -string 'clmv'

# Finder の新規ウィンドウで表示される場所をホームディレクトリにする
defaults write com.apple.finder NewWindowTarget -string 'PfHm'

# Finder でパスバーを表示する
defaults write com.apple.finder ShowPathbar -bool true

# ライブ変換を無効にする
defaults write com.apple.inputmethod.Kotoeri JIMPrefLiveConversionKey -bool false

# Windows 風のキー操作を有効にする
defaults write com.apple.inputmethod.Kotoeri JIMPrefWindowsModeKey -bool true

# 「Spotlight 検索を表示」のショートカットを無効化する（Raycast を使用するため）
plutil -replace 'AppleSymbolicHotKeys.64.enabled' -bool false ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「Finder の検索ウインドウを表示」のショートカットを無効化する
plutil -replace 'AppleSymbolicHotKeys.65.enabled' -bool false ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「画面全体に表示」のショートカットを Fn + Control + F から Control + Option + F に変更する
plutil -replace 'AppleSymbolicHotKeys.237' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [102, 3, 786432],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「中央に表示」のショートカットを Fn + Control + C から Control + Option + C に変更する
plutil -replace 'AppleSymbolicHotKeys.238' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [99, 8, 786432],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「前のサイズに戻す」のショートカットを Fn + Control + R から Control + Option + R に変更する
plutil -replace 'AppleSymbolicHotKeys.239' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [114, 15, 786432],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「左半分にタイル表示」のショートカットを Fn + Control + ← から Control + Option + ← に変更する
plutil -replace 'AppleSymbolicHotKeys.240' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [65535, 123, 9175040],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「右半分にタイル表示」のショートカットを Fn + Control + → から Control + Option + → に変更する
plutil -replace 'AppleSymbolicHotKeys.241' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [65535, 124, 9175040],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「上半分にタイル表示」のショートカットを Fn + Control + ↑ から Control + Option + ↑ に変更する
plutil -replace 'AppleSymbolicHotKeys.242' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [65535, 126, 9175040],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# 「下半分にタイル表示」のショートカットを Fn + Control + ↓ から Control + Option + ↓ に変更する
plutil -replace 'AppleSymbolicHotKeys.243' -json "{
  \"enabled\": false,
  \"value\": {
    \"parameters\": [65535, 125, 9175040],
    \"type\": \"standard\"
  }
}" ~/Library/Preferences/com.apple.symbolichotkeys.plist

# ファイアウォールを有効化する
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
