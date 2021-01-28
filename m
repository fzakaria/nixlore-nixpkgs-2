From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox: 84.0.2 -> 85.0; firefox-esr: 78.6.1esr -> 78.7.0esr
Date: Thu, 28 Jan 2021 03:27:24 +0000
Message-ID: <110984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110984
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/85.0/releasenotes/

###### Things done

- [x] Ran the nixos test for stable and esr
- [x] Tested on x86_64-linux Wayland with Pipewire
- [x] Tested on x86_64-linux X11
- [ ] Tested on aarch64

cc @ajs124 @taku0 @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110984
base-commit: ac05d50ffe6e11d962c979c1171a8cd43d79e574
