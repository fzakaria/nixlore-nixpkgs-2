From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor-browser-bundle-bin: 11.0.11 -> 11.0.13
Date: Tue, 24 May 2022 08:12:30 +0000
Message-ID: <174249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174249
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://blog.torproject.org/new-release-tor-browser-11013/

> This version includes important [security updates](https://www.mozilla.org/en-US/security/advisories/mfsa2022-19/) to Firefox.
> We also updated Tor to 0.4.7.7 (the first stable Tor release with support for [congestion control](https://blog.torproject.org/congestion-contrl-047/)).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files: access to normal websites and onion sites works
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174249
base-commit: 20d85c13aa9133d009c0bd68fa0b3f5af283a5ae
