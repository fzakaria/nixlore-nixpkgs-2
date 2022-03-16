From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add UnityDoorstop
Date: Wed, 16 Mar 2022 11:18:57 +0000
Message-ID: <164413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164413
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Copy-paste from [current README.md](https://github.com/NeighTools/UnityDoorstop/blob/v3.4.0.0/README.md)
```
*Run managed code before Unity does!*

# Unity Doorstop
Doorstop is a tool to execute managed assemblies inside Unity as early as possible!

This repository is indented mainly for developers!  
Developers should package Doorstop into their applications for the end-users.

## Features

* **Runs first**: Doorstop runs its own code before Unity has an ability to do so.
* **Configurable**: A very basic configuration file allows to specify your own assembly to execute!
* **Public domain!** You are fully free to embed Doorstop into your application!
```

**Metadata**

* homepage URL: https://github.com/NeighTools/UnityDoorstop.Unix
* source URL: https://github.com/NeighTools/UnityDoorstop.Unix
* license: Creative Commons Zero v1.0 Universal
* platforms: unix, linux, darwin

---
**Rationale why**

Seems to be leveraged by at least one (if not more) game mods/mod managers:
1. https://github.com/BepInEx/BepInEx#used-libraries
1. https://github.com/valheimPlus/ValheimPlus
1. My own headbanging against this metaphorical wall: https://paste.sr.ht/~x10an14/b475abcde59de91290617105ba5828255e643ee6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164413
