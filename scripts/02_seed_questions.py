#!/usr/bin/env python3
"""Thin wrapper so live-server docs can call scripts/02_seed_questions.py."""
from __future__ import annotations

import os
import sys

_BACKEND_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
if _BACKEND_ROOT not in sys.path:
    sys.path.insert(0, _BACKEND_ROOT)

from db_seeder import main  # noqa: E402

if __name__ == "__main__":
    main()
