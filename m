From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnome-documents: remove
Date: Mon, 23 Jan 2023 04:02:15 +0000
Message-ID: <212210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212210
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disabled this in gnome module starting from dcbad82 and the package was removed e84c8d6.

The original motivation is actually remove [gnome-online-miners](https://discourse.gnome.org/t/gnome-online-miners-is-archived/10374) but I guess I need to understand https://gitlab.gnome.org/GNOME/gnome-photos/-/issues/202 better before doing that :-/

/cc @jtojnar

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212210
base-commit: 109d610f48744f410d78281cc9b9ed1b91c9aa4e
