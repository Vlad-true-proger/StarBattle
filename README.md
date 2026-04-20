StarBattle
==========

macOS execution
---------------

This repository currently does not include the game source files yet, but it now
includes a macOS launcher script so the project can be started as an executable
entry point once the game script is present.

### Run on macOS

1. Open Terminal in this repository.
2. Ensure the launcher is executable:
   ```bash
   chmod +x starbattle.command
   ```
3. Run:
   ```bash
   ./starbattle.command
   ```

The launcher will:
- prefer `starbattle.sh` (if present),
- otherwise run `starbattle.py` with `python3` (if present),
- otherwise print a clear error about missing entry files.
