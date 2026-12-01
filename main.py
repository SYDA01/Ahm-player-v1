"""Entry point for Ahm Player."""

from __future__ import annotations

import ctypes
import sys

from core.paths import setup_runtime_environment


def _set_windows_app_id() -> None:
    if sys.platform == "win32":
        try:
            ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID("Ahm.Player.Desktop.1")
        except Exception:
            pass


def main() -> None:
    _set_windows_app_id()
    setup_runtime_environment()

    from ui.app import AhmApp

    app = AhmApp()
    app.mainloop()


if __name__ == "__main__":
    main()
