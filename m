From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Muse Sounds Manager
Date: Wed, 15 Feb 2023 04:11:39 +0000
Message-ID: <216432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216432
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Muse Hub allows for the installation of MuseSounds, a high-quality selection of sounds for MuseScore. MuseScore already exists within the Nixpkgs repo, so having access to MuseSounds would be incredibly useful to MuseScore users using Nix.

**Metadata**

* homepage URL: https://www.musehub.com/
* source URL: N/A (closed-source)
* license: proprietary
* platforms: Linux

**Notes**
~~Muse Hub also acts as an installer for MuseScore, Audacity, and other apps, which may conflict with Nix's model. I am unsure of how feasible this all is, but I would like to be able to take advantage of MuseSounds on NixOS if at all possible.~~

***EDIT***
Muse Hub on Linux only provides MuseSounds, so please disregard the previous note. However, MuseSounds is installed in /srv, not within the home folder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216432
