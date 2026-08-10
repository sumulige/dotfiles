#!/usr/bin/env bash

set -u

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failures=0

pass() {
    printf 'PASS: %s\n' "$1"
}

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    failures=$((failures + 1))
}

expect_symlink() {
    local target="$1"
    local expected="$2"

    if [[ -L "$target" ]] && [[ "$(readlink "$target")" == "$expected" ]]; then
        pass "$target -> $expected"
    else
        fail "$target is not linked to $expected"
    fi
}

if jq empty "$repo_root/iterm2/OneDarkPro.json" >/dev/null; then
    pass "iTerm2 Dynamic Profile JSON is valid"
else
    fail "iTerm2 Dynamic Profile JSON is invalid"
fi

if plutil -lint "$repo_root/iterm2/com.googlecode.iterm2.plist" >/dev/null; then
    pass "iTerm2 preferences plist is valid"
else
    fail "iTerm2 preferences plist is invalid"
fi

if zsh -n "$repo_root/zsh/.zshenv" && zsh -n "$repo_root/zsh/.zshrc"; then
    pass "Zsh configuration syntax is valid"
else
    fail "Zsh configuration syntax is invalid"
fi

expect_symlink \
    "$HOME/.config/ghostty/config" \
    "$repo_root/ghostty/config"
expect_symlink \
    "$HOME/Library/Application Support/iTerm2/DynamicProfiles/OneDarkPro.json" \
    "$repo_root/iterm2/OneDarkPro.json"
expect_symlink "$HOME/.zshenv" "$repo_root/zsh/.zshenv"
expect_symlink "$HOME/.zshrc" "$repo_root/zsh/.zshrc"

macos_ghostty_config="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
if [[ -e "$macos_ghostty_config" || -L "$macos_ghostty_config" ]]; then
    fail "later-loading Ghostty config still exists: $macos_ghostty_config"
else
    pass "no later-loading macOS Ghostty config is active"
fi

ghostty_bin="/Applications/Ghostty.app/Contents/MacOS/ghostty"
if [[ -x "$ghostty_bin" ]]; then
    if "$ghostty_bin" +validate-config >/dev/null 2>&1; then
        pass "Ghostty accepts the active configuration"
    else
        fail "Ghostty rejected the active configuration"
    fi

    effective_config="$("$ghostty_bin" +show-config 2>/dev/null)"
    for expected_line in \
        "font-size = 19" \
        "theme = Flexoki Light" \
        "scrollback-limit = 50000" \
        "keybind = ctrl+backquote=toggle_quick_terminal"; do
        if rg -F -x -q "$expected_line" <<<"$effective_config"; then
            pass "Ghostty effective value: $expected_line"
        else
            fail "Ghostty effective value missing: $expected_line"
        fi
    done

    if rg -F -q "ctrl+space=toggle_quick_terminal" <<<"$effective_config"; then
        fail "Ghostty still binds Ctrl+Space as a quick-terminal shortcut"
    else
        pass "Ghostty does not bind the conflicting Ctrl+Space shortcut"
    fi
else
    fail "Ghostty binary not found at $ghostty_bin"
fi

if jq -e '
    .Profiles[0]
    | .["Normal Font"] == "JetBrainsMonoNLNFM-Regular 19"
      and .["Non Ascii Font"] == "JetBrainsMonoNLNFM-Regular 19"
      and .Rows == 50
      and .Columns == 120
      and .["Scrollback Lines"] == 50000
      and .["HotKey Modifier Flags"] == 262144
      and .["HotKey Key Code"] == 50
' "$repo_root/iterm2/OneDarkPro.json" >/dev/null; then
    pass "iTerm2 profile matches the terminal standard"
else
    fail "iTerm2 profile does not match the terminal standard"
fi

if (( failures > 0 )); then
    printf '\n%d terminal configuration check(s) failed.\n' "$failures" >&2
    exit 1
fi

printf '\nTerminal configuration is consistent.\n'
