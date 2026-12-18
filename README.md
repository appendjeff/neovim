# Jeff's LazyVim config
I've been using vim since a colleague showed me its power in 2015. I moved on to neovim in 2026 after reading Dusy Phillips book about LazyVim (see below).


#### About LazyVim
Checkout [LazyVim](https://github.com/LazyVim/LazyVim) to get yourself setup.
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

###### LazyVim for Ambitious Developers
I highly recommend beginners and advanced neovim users read [LazyVim for Ambitious Developers by Dusty Phillips](https://lazyvim-ambitious-devs.phillips.codes/). If you find value in his high quality tour of modern vim, you can sponsor him: [Dusty Phillips](https://github.com/sponsors/dusty-phillips).

- [Chapter 1: Intro](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-1/)
- [Chapter 2: Modal Editing](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-2/)
- [Chapter 3: Getting Around](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-3/)
- [Chapter 4: Opening Files (diff Root vs CWD)](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-4/)
- [Chapter 5: Plugin Basics](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-5/)
- [Chapter 6: Basic Editing](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-6/)
- [Chapter 7: Objects and Operator Mode](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-7/)
- [Chapter 8: Clipboard, Registers and Visual Mode](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-8/)
- [Chapter 9: Buffers, Windows, Tabs, and Sections](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-9/)
- [Chapter 10: LSP](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-10/)
- [Chapter 11: Navigating Between Source Files](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-11/)
- [Chapter 12: Searching...](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-12/)
- [Chapter 13: ... And Replacing](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-13/)
- [Chapter 14: Misc Tips](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-14/)
- [Chapter 15: Source Control](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-15/)
- [Chapter 16: AI](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-16/)
- [Chapter 17: Debugging](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-17/)
- [Chapter 18: Testing](https://lazyvim-ambitious-devs.phillips.codes/course/chapter-18/)

# Helpful Hints

The following are helpful hints or keymappings that I always forget about.

## If an error pops up but disappears quickly you can use the noice commands to review the errors.


| What | Keymap | Command |
|---|---|---|
| Last message (best for one recent error) | `<leader>snl` | `:Noice last` |
| Full message history | `<leader>snh` | `:Noice history` |
| Only errors | `<leader>sne` | `:Noice errors` |
| Notification history (Snacks) | `<leader>n` | `:lua Snacks.notifier.show_history()` |
| Built-in Neovim fallback | — | `:messages` |

For an error that already disappeared, `<leader>snl` is quick option. The history windows are normal buffers, so you can copy the full error text out of them.
