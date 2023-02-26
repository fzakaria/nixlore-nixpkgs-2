From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Valent
Date: Sun, 26 Feb 2023 06:38:27 +0000
Message-ID: <218392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Valent is an implementation of the KDE Connect protocol, built on GNOME platform libraries.

Seems to be a re-implementation of [GSConnect](https://github.com/GSConnect/gnome-shell-extension-gsconnect) without the GNOME Shell bits made by the same author, intended to work on more desktop environments but it also has a (separate) GNOME Shell extension.

I have packaged it myself ([here](https://github.com/FedericoSchonborn/valent-nix/blob/main/packages/valent/default.nix)) and it works surprisingly well for an alpha.

![imagen](https://user-images.githubusercontent.com/62166915/221396027-cbd92982-f7fb-4f95-85bf-e7a80746425e.png)

**Metadata**

* homepage URL: https://valent.andyholmes.ca/
* source URL: https://github.com/andyholmes/valent
* license: gpl3Plus, cc0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218392
