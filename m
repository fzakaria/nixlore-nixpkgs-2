From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: game-porting-toolkit
Date: Wed, 07 Jun 2023 08:01:10 +0000
Message-ID: <236414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236414
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Apple put their fork of Crossover's Wine [on GitHub](https://github.com/apple/homebrew-apple/tree/main/Formula). This will make running x86_64 games on much more performant/compatible. Here's a gist from someone explaining how to use it: https://gist.github.com/Frityet/448a945690bd7c8cff5fef49daae858e

It consists of two packages: a patched version of clang and wine. Both are derived from a crossover open-source release.

Blogpost from Crossover: https://www.codeweavers.com/blog/mjohnson/2023/6/6/wine-comes-to-macos-apple-s-game-porting-toolkit-powered-by-crossover-source-code

**Metadata**

* homepage URL: n/a
* source URL: https://github.com/apple/homebrew-apple/tree/main/Formula
* license: LGPL
* platforms: darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236414
