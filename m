From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_jamesdsp_2.5.1_=E2=86=92_2.6.0?=
Date: Thu, 20 Jul 2023 19:16:39 +0000
Message-ID: <244548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244548
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: jamesdsp
- Latest released version: 2.6.0

- Current version on the unstable channel: 2.6.0
- Current version on the stable/release channel: ~~2.4~~ **2.5.1**

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Found #243423 which updated the package for unstable, but i don't think this would break things to prevent a 23.05 backport.

actually why aren't backports the default? i think most updates shouldn't break things, so most of the time a backport is warranted.
despite that, though, it's not always done, resulting in needlessly out-of-date packages.

**Notify maintainers**

@pasqui23 @wineee

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244548
