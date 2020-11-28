From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc: Ruby to CommonMark
Date: Sat, 28 Nov 2020 03:06:01 +0000
Message-ID: <105200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105200
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* incorporates #95025 to switch to existing CommonMark docs written by manveru
* no hard wrapping
* use ShellSession and nix info strings
* preserve old section anchor link
* update references to present default version

closes #95025
closes #104972

cc @kamronm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105200
base-commit: 85fe68bbc053c0e711da5c40166e6e669426bb0f
