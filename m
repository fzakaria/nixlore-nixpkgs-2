From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maim: set meta.mainProgram
Date: Sat, 02 Sep 2023 06:10:54 +0000
Message-ID: <252884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252884
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Set the meta.mainProgram attribute for maim to maim

### Why?

https://github.com/NixOS/nixpkgs/pull/246386 introduced warnings for getExe use when this attribute isn't specified

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252884
base-commit: 9a1f3d1b1dc48aec0c7d68cb11703c7f9a7f286d
