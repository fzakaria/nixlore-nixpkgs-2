From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: functorch: move the test suite from checkPhase to passthru.tests
Date: Mon, 03 Oct 2022 13:39:04 +0000
Message-ID: <194224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194224
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Follow up to https://github.com/NixOS/nixpkgs/pull/174248

Functorch testsuite appears to be [taking more than ~~two hours~~ ok 15 minutes](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F94xnnycbf692d1i3qkpji00nnwdglfgd-python3.10-functorch-0.2.0.drv/log?via-job=ad648807-3d1c-4dad-9638-764af7df29b7)

@NixOS/cuda-maintainers 

---

EDIT: Sorry for the notification

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194224
