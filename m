From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_gnucash_4.12_=E2=86=92_4.14_(or_5.0)?=
Date: Thu, 27 Apr 2023 12:14:26 +0000
Message-ID: <228513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228513
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: gnucash
- Latest released version: 4.14 and 5.0

- Current version on the unstable channel: 4.12
- Current version on the stable/release channel: 4.12

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@domenkozar @AndersonTorres @rski

I could submit a PR myself, but I need some guidance

- 4.x vs 5.x? Both? I'm not too familiar with the upstream release convention / nixpkgs policy.
- What to do with 9c724505fa2037a7bd3192ef20aa0035a78e63f5? These patches are no longer required as of 4.14, as far as I can tell. Should they be conditionally applied based on glibc/gcc version?

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228513
