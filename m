From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Thu, 29 Dec 2022 16:24:21 +0000
Message-ID: <208253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous version used was quite old and not supporting USB3. This one is using an updated `fxload` binary from `libusb1`’s examples. 

libusb1 approved PR: https://github.com/NixOS/nixpkgs/pull/207880

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208253
base-commit: d031fa3c5e81ffff311a91d218e515cb7a3a0b61
