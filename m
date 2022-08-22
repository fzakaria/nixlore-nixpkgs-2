From: "BenBE" <BenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: umlaeute/v4l2loopback
Date: Mon, 22 Aug 2022 17:39:15 +0000
Message-ID: <187907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187907
X-GitHub-Login: BenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c83b87fecd1a86d6a1861667664e6f45eb76d763/pkgs/os-specific/linux/v4l2loopback/default.nix#L10

Please upgrade to v0.12.6 or later to address a recently fixed security issue (CVE-2022-2652).
https://github.com/umlaeute/v4l2loopback/releases/tag/v0.12.6
https://github.com/umlaeute/v4l2loopback/releases/tag/v0.12.7

As the referenced commit https://github.com/umlaeute/v4l2loopback/commit/baf9de279afc7a7c7513e9c40a0c9ff88f456af4 does not look to be any official tag, updating to the latest commit on main may be an alternative solution as the relevant commits have been merged there too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187907
