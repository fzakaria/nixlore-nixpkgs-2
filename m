From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nixos-containers: fix privateNetwork docs
Date: Fri, 26 Mar 2021 08:56:15 +0000
Message-ID: <117671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117671
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been outdated since commit 6d4b02df3f8cbc51b35b31208c4127b45d60f431 in 2018, when it was changed to only create a host interface if addresses were configured.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117671
base-commit: 81d7ca54fc0209a82843e28092a04080bd571ad2
