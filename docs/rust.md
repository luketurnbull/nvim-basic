# Rust debugging

Open Neovim from your Cargo project root and wait for `rust-analyzer` to initialise. Mason provides both `rust-analyzer` and CodeLLDB.

## Debug a Cargo target

1. Open a Rust source file and press `<leader>b` to set a breakpoint.
2. Run `:RustLsp debuggables` and select a target. Rustaceanvim builds and launches it without asking for an executable path.

Alternatively, press `<F5>` and select a generated Cargo configuration.

## Debug an existing binary

1. Build with `cargo build`.
2. Set a breakpoint and press `<F5>`.
3. Select **LLDB: Launch** or **LLDB: Launch (args)**.
4. Enter `target/debug/<binary_name>` when prompted.

## Controls

| Key | Action |
| --- | --- |
| `<F5>` | Start or continue |
| `<F1>` | Step into |
| `<F2>` | Step over |
| `<F3>` | Step out |
| `<leader>b` | Toggle breakpoint |
| `<leader>B` | Conditional breakpoint |
| `<F7>` | Toggle DAP UI |
