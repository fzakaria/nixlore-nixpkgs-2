From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: neptune
Date: Wed, 06 Sep 2023 01:32:43 +0000
Message-ID: <253551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253551
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
 an experimental client mod for TIDAL

Tidal extension system akin to Discord better-discord, etc

There should be a override option for the tidal-hifi akin to the discord package to add neptune to it.
eg:
(pkgs.tidal-hifi.override {
  withNeptune = true;
})

**Metadata**

* homepage URL: https://neptune.uwu.network/
* source URL: https://github.com/uwu/neptune
* license: MS-PL
* platforms: linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253551
