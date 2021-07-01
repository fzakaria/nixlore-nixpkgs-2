From: "heisenberg33" <heisenberg33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added tappingDrag to libinput touchpad options
Date: Thu, 01 Jul 2021 06:45:59 +0000
Message-ID: <128851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128851
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The lack of this (extremely common) option adds **~200ms of latency to every single click** for every touchpad user on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128851
base-commit: f75e2a648c76976c8b2d5e9e147a1eaa0a84f3d8
