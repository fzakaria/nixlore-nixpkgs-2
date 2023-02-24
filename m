From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (btrfsmaintenance) Btrfs maintenance toolbox
Date: Fri, 24 Feb 2023 07:47:07 +0000
Message-ID: <217983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217983
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Btrfs maintenance toolbox

This is a set of scripts supplementing the btrfs filesystem and aims to automate a few maintenance tasks. This means the scrub, balance, trim or defragmentation.

Each of the tasks can be turned on/off and configured independently. The default config values were selected to fit the default installation profile with btrfs on the root filesystem.

Overall tuning of the default values should give a good balance between effects of the tasks and low impact of other work on the system. If this does not fit your needs, please adjust the settings.

**Metadata**

* homepage URL: https://github.com/kdave/btrfsmaintenance
* source URL: https://github.com/kdave/btrfsmaintenance/tree/master
* license: gpl2
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217983
