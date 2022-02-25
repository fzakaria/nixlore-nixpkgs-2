From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_libxmlb:_0.3.1_=E2=86=92_0.3.7?=
Date: Fri, 25 Feb 2022 01:51:07 +0000
Message-ID: <161755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161755
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Try to bump `appstream` and `libxmlb >= 0.3.6` is a new dependency.

https://github.com/hughsie/libxmlb/blob/0.3.7/NEWS
https://github.com/hughsie/libxmlb/compare/0.3.1...0.3.7

`xz` is needed by https://github.com/hughsie/libxmlb/commit/d277ace303bd7eb91db5a471d4b88bc891fcc941

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161755
base-commit: 8c912d5c91ea4064ec905994e8f6e80f4d843c4a
