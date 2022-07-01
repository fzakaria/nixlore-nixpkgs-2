From: "moncheeta" <moncheeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trying to get Ly to work
Date: Fri, 01 Jul 2022 17:14:36 +0000
Message-ID: <179825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179825
X-GitHub-Login: moncheeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I saw that the offical ly package is not from the correct repo. And, the current package doesn't have the systemd service. So, you can't enable it to start on startup. Ly is a TUI display manager.

The correct repo: https://github.com/fairyglade/ly
The repo in nixpkgs/pkgs/applications/display-managers/ly/default.nix: https://github.com/cylgom/ly

**Metadata**

* homepage URL: https://github.com/fairyglade/ly
* license: wtfpl
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179825
