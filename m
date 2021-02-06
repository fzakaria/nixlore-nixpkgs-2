From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox: 85.0 -> 85.0.1; firefox-esr: 78.7.0esr -> 78.7.1esr
Date: Sat, 06 Feb 2021 19:04:54 +0000
Message-ID: <112184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://www.mozilla.org/en-US/firefox/85.0.1/releasenotes/
https://www.mozilla.org/en-US/firefox/78.7.1/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2021-06/

###### Things done

- [x] Ran the nixos test for stable and esr
- [x] Tested on x86_64-linux Wayland with Pipewire
- [ ] Tested on x86_64-linux X11
- [ ] Tested on aarch64

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112184
base-commit: f11c4708da19f1ce7af7d4a55fc6b5db81c7e958
