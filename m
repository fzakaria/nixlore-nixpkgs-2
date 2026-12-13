From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: fix tests with Qt 6.12.1
Date: Sun, 13 Dec 2026 11:31:05 +0000
Message-ID: <601459.c7671397775@nixpkgs.nixlore.dev>
In-Reply-To: <601459@nixpkgs.nixlore.dev>
References: <601459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601459#issuecomment-7671397775
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601459`
Commit: [`1d0db410e4fa42997c68df9aa1ecbd75cf538667`](https://github.com/NixOS/nixpkgs/commit/1d0db410e4fa42997c68df9aa1ecbd75cf538667) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d0db410e4fa42997c68df9aa1ecbd75cf538667..pull/601459/head))
Merge: [`d9c74691c907a692c5f66056f25fdf8dfc0f3f29`](https://github.com/NixOS/nixpkgs/commit/d9c74691c907a692c5f66056f25fdf8dfc0f3f29)

Triggered by @lajp (31856315)
Logs: https://github.com/lajp/nixpkgs-review-gha/actions/runs/49100347191/attempts/1

---
### `x86_64-linux`
:white_check_mark: 22 packages built:

- cfclient
- gnss-sdr
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gnuradioPackages.fosphor
- gnuradio
- gr-dect2
- opcua-client-gui
- inkcut
- inkscape-extensions.inkcut
- python313Packages.pyqtgraph
- python313Packages.pglive
- python314Packages.enamlx
- python313Packages.enamlx
- python314Packages.pyqtgraph
- python314Packages.pglive
- qradiolink
- trunk-recorder
- python313Packages.stytra
- python314Packages.stytra

---
### `aarch64-linux`
:white_check_mark: 22 packages built:

- cfclient
- gnss-sdr
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gnuradioPackages.bladeRF
- inkcut
- inkscape-extensions.inkcut
- gr-dect2
- gnuradio
- opcua-client-gui
- python313Packages.pyqtgraph
- python313Packages.pglive
- python314Packages.enamlx
- python314Packages.pglive
- python314Packages.pyqtgraph
- python313Packages.enamlx
- qradiolink
- trunk-recorder
- python314Packages.stytra
- python313Packages.stytra

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- gnuradioPackages.osmosdr
- trunk-recorder
:white_check_mark: 10 packages built:

- gnuradio
- gnuradioPackages.lora_sdr
- inkcut
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python313Packages.pglive
- python313Packages.pyqtgraph
- python314Packages.enamlx
- python314Packages.pglive
- python314Packages.pyqtgraph
