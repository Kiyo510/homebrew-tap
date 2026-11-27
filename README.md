# homebrew-tap

homebrew/cask で無効化・削除された cask を、自分の Mac で brew のまま入れ続けるための tap。

| cask | 公式で止められた理由 | 写しで変えたこと |
|---|---|---|
| `alacritty` | Gatekeeper の検査を通らない（2026-09-01 に無効化） | `disable!` を外し、インストール後に隔離の印（`com.apple.quarantine`）を外す |
| `spectacle` | 開発終了（2025-12-17 に削除） | `disable!` を外しただけ |

## 使い方

Brewfile では tap を信頼してから、tap 名から書く。

```ruby
tap "kiyo510/tap", trusted: true
cask "kiyo510/tap/alacritty"
cask "kiyo510/tap/spectacle"
```

コマンドで入れるときは `brew trust --tap kiyo510/tap` のあと `brew install --cask kiyo510/tap/alacritty`。

`alacritty` は隔離の印を外すので、Gatekeeper の検査を受けない。版を上げるときは `version` と `sha256` を書き換える。
