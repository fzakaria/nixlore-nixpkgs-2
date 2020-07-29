From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spacemouse support for Blender?
Date: Wed, 29 Jul 2020 19:32:48 +0000
Message-ID: <94191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94191
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anybody ever packaged up 3D Mouse (e.g. [Spacemouse](https://www.3dconnexion.com/products/spacemouse.html)) support for Blender in Nixpkgs? Or have any tips to keep in mind before attempting to add support to NixOS/Blender?

The software is here http://spacenav.sourceforge.net/ and it seems like `spacenavd` would need to run as a NixOS service and `libspnav` would need to be made available to Blender at build-time and run-time. Right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94191
