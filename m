From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gradio: remove
Date: Fri, 03 Jun 2022 03:35:58 +0000
Message-ID: <176048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176048
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

/cc maintainer @samdroid-apps

This no longer build with Vala 0.56.1 (https://hydra.nixos.org/build/178458159/nixlog/2), and is no longer maintained by upstream (https://github.com/haecker-felix/gradio), upstream suggests `shortwave` and it is [available in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/shortwave/default.nix).

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176048
base-commit: 8d154ac14c6746ed6c58caa2685d6e6959e82038
