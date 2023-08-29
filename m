From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudo-rs: package and use as replacement for 'sudo'
Date: Tue, 29 Aug 2023 19:31:44 +0000
Message-ID: <252193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252193
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

`sudo-rs` (a Rust-written `sudo`-compatible replacement) is having a stable first release: https://www.memorysafety.org/blog/sudo-first-stable-release/

It would be nice to have this in nixpkgs, and have an option to use it in place of the traditional sudo.

(this would be in addition to `please` that is available in Nixpkgs already, which is a sudo-alternative also written in rust)

**Metadata**

* homepage URL: https://github.com/memorysafety/sudo-rs and more info: https://www.memorysafety.org/initiative/sudo-su/
* source URL: https://github.com/memorysafety/sudo-rs
* license: **mit** and **apl2**
* platforms: **unix**, **linux** (maybe darwin too?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252193
