From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phosh is failing to build (on Hydra and locally)
Date: Sat, 30 Jul 2022 04:29:59 +0000
Message-ID: <183890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183890
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/185725982/nixlog/1

Fixed upstream in https://gitlab.gnome.org/World/Phosh/phosh/-/commit/16b46e295b86cbf1beaccf8218cf65ebb4b7a6f1 .

We're awaiting a release that contains that commit, likely 0.20 (soon?), or perhaps we could patch that commit in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183890
