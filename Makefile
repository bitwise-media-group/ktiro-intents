# Copyright 2026 Bitwise Media Group Ltd.
# SPDX-License-Identifier: MIT
#
# bitwise-media-group/ktiro-intents: the records ktiro keeps in git. Everything
# lives in mise tasks: the common tasks come from the shared toolchain
# submodule at .mise/, selected in the root mise.toml, and tasks.toml adds the
# record contract. This Makefile is only the thin forwarding shim:
# `make <task>` == `mise run <task>`.
include .mise/common/include.mk
