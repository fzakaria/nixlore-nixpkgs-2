From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxPython_4_0: build on darwin
Date: Sat, 28 Nov 2020 00:05:04 +0000
Message-ID: <105159.c735014752@nixpkgs.nixlore.dev>
In-Reply-To: <105159@nixpkgs.nixlore.dev>
References: <105159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105159#issuecomment-735014752
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add WebKit at pkgs/top-level/all-packages.nix:761
Please check my old PR.
