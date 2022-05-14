From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upgrade to contour 0.3
Date: Sat, 14 May 2022 12:40:11 +0000
Message-ID: <173020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173020
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Currently, `contour` in nixpkgs is at 0.1.1 while upstream is currently at [0.3.1.200](https://github.com/contour-terminal/contour/releases/tag/v0.3.1.200).

I've attempted updating it myself, but I'm having issues with the new `libunicode` dependency. I'm not very familiar with cmake, ninja and C++ packaging in general. Perhaps someone else can help.
Here's my attempt: https://github.com/felschr/nixpkgs/commits/contour

**Metadata**
* homepage URL: https://github.com/contour-terminal/contour
* source URL: https://github.com/contour-terminal/contour
* license: asl20
* platforms: unix

**Maintainers**
@fortuneteller2k

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173020
