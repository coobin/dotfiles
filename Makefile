.PHONY: all nvim zsh agents git kitty ssh iterm2 rime zed brew

SQUIRREL := /Library/Input Methods/Squirrel.app/Contents/MacOS/Squirrel
WANXIANG_GRAM_URL := https://github.com/amzxyz/rime-wanxiang-data/releases/download/LTS/wanxiang-lts-zh-hans.gram

all: nvim zsh agents git kitty ssh iterm2 zed

nvim:
	ln -sfn $(CURDIR)/nvim ~/.config/nvim

zsh:
	ln -sf $(CURDIR)/zshrc/antigen ~/.zshrc

agents:
	ln -sf $(CURDIR)/agents/statusline-command.sh ~/.claude/statusline-command.sh

git:
	ln -sf $(CURDIR)/git/gitconfig ~/.gitconfig
	ln -sf $(CURDIR)/git/gitignore ~/.gitignore

kitty:
	ln -sfn $(CURDIR)/kitty ~/.config/kitty

ssh:
	mkdir -p ~/.ssh
	ln -sf $(CURDIR)/ssh/config ~/.ssh/config
	ln -sf $(CURDIR)/ssh/allowed_signers ~/.ssh/allowed_signers
	for f in $(CURDIR)/ssh/*.pub; do ln -sf "$$f" ~/.ssh/"$$(basename "$$f")"; done

iterm2:
	rm -f ~/Library/Application\ Support/iTerm2/DynamicProfiles/tonic.json
	python3 $(CURDIR)/iterm2/install_profile.py $(CURDIR)/iterm2/tonic.json
	defaults write com.googlecode.iterm2 HideTab -bool false
	defaults write com.googlecode.iterm2 QuitWhenAllWindowsClosed -bool true
	defaults write com.googlecode.iterm2 ShowFullScreenTabBar -bool false
	defaults write com.googlecode.iterm2 ShowPaneTitles -bool false
	defaults write com.googlecode.iterm2 SplitPaneDimmingAmount -float 0.2
	defaults write com.googlecode.iterm2 TabStyleWithAutomaticOption -int 5
	defaults write com.googlecode.iterm2 WindowNumber -bool false
	defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "E234DD19-031C-40DE-AD80-6A4A1B0AA6FB"

rime:
	test -d ~/Library/Rime/.git || git clone --depth 1 https://github.com/iDvel/rime-ice.git ~/Library/Rime
	test -f ~/Library/Rime/wanxiang-lts-zh-hans.gram || curl -L --fail -o ~/Library/Rime/wanxiang-lts-zh-hans.gram $(WANXIANG_GRAM_URL)
	ln -sf $(CURDIR)/rime/default.custom.yaml ~/Library/Rime/default.custom.yaml
	ln -sf $(CURDIR)/rime/double_pinyin_flypy.custom.yaml ~/Library/Rime/double_pinyin_flypy.custom.yaml
	ln -sf $(CURDIR)/rime/squirrel.custom.yaml ~/Library/Rime/squirrel.custom.yaml
	ln -sf $(CURDIR)/rime/melt_eng.custom.yaml ~/Library/Rime/melt_eng.custom.yaml
	ln -sf $(CURDIR)/rime/radical_pinyin.custom.yaml ~/Library/Rime/radical_pinyin.custom.yaml
	mkdir -p ~/Library/Rime/lua
	ln -sf $(CURDIR)/rime/lua/symbol_commit_raw.lua ~/Library/Rime/lua/symbol_commit_raw.lua
	"$(SQUIRREL)" --reload

zed:
	mkdir -p ~/.config/zed
	ln -sf $(CURDIR)/zed/settings.json ~/.config/zed/settings.json

brew:
	brew bundle --file=$(CURDIR)/Brewfile
