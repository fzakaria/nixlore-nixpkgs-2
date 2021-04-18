From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.qtwebengine, webkitgtk: try harder to avoid timeouts
Date: Sun, 18 Apr 2021 08:03:43 +0000
Message-ID: <119777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this will improve the situation on aarch64-linux.
I don't think it could make anything worse.
Recent staging-next timeouts:
https://hydra.nixos.org/build/141551270
https://hydra.nixos.org/build/141547098

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119777
base-commit: 36faabcd7c0f53bca8e2e8566c80c0697db8ac52
