From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coqPackages.VST:_2.10_=E2=86=92_2.11.1?=
Date: Thu, 13 Jul 2023 03:42:32 +0000
Message-ID: <206205.c1633500765@nixpkgs.nixlore.dev>
In-Reply-To: <206205@nixpkgs.nixlore.dev>
References: <206205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206205#issuecomment-1633500765
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `VST` package is still there. It is available for Coq versions from 8.12 to 8.16; in particular not available for Coq 8.17. Give a try to the `coqPackages_8_16.VST` attribute path.
