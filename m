From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set ALSA_PLUGIN_DIR to mindustry
Date: Sat, 09 Apr 2022 14:26:39 +0000
Message-ID: <168004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168004
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, there is no audio.
I tested adding the same variable locally in a wrapper and it works as intended.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168004
base-commit: c2b6e029cd1efa0efd37daab89264ef040ae5669
