From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update default to Nextcloud 20
Date: Mon, 04 Jan 2021 19:20:28 +0000
Message-ID: <108419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108419
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In line [375](https://github.com/NixOS/nixpkgs/blob/c5c6009fb436efe5732e07cd0e5692f495321752/nixos/modules/services/web-apps/nextcloud.nix#L375) of the nextcloud nixos module the current default is nextcloud 19.
On the one hand, this is not represented in the documentation. On the other, this yields the error that there are unpatched security issues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108419
