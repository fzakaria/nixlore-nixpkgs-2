From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qhyccd-sdk: add new package
Date: Tue, 21 Feb 2023 21:13:21 +0000
Message-ID: <217564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217564
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new Nix package for the QHYCCD SDK, version 23.01.11. The package includes libraries, header files, and sample code for interfacing with QHYCCD astronomy cameras, and is licensed for non-commercial use only. The package supports both x86-64 and ARM64 architectures, and includes an installation script for setting up the SDK on a system. The package has been successfully tested using nix-build and nix-shell, and has been added to the nixpkgs repository.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217564
base-commit: 1a4efa07f430817a5570433d45b736bbdb9ddbba
