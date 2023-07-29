From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_woodpecker_0.15.11_=E2=86=92_1.0.0?=
Date: Sat, 29 Jul 2023 21:43:44 +0000
Message-ID: <246104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246104
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `woodpecker-*`
- Latest released version: 0.15.8

- Current version on the unstable channel: 0.15.8
- Current version on the stable/release channel: 0.15.8
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@ambroisie @techknowlogick

# Details

v1.0.0 [was released today](https://github.com/woodpecker-ci/woodpecker/releases/tag/v1.0.0), after a recent release candidate. There are a number of breaking changes, listed in the linked release notes. In particular, [the YAML config files have changed schema](https://github.com/woodpecker-ci/woodpecker/pull/1833) in a backward-incompatible way. However, this release does bring a number of welcome changes, e.g. [`when` evaluation filter expressions](https://github.com/woodpecker-ci/woodpecker/pull/1213), as well as a laundry list of bugfixes.

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246104
