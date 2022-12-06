From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxFormBuilder fails to build, ld: framework not found Cocoa
Date: Tue, 06 Dec 2022 16:22:40 +0000
Message-ID: <204760.c1339629305@nixpkgs.nixlore.dev>
In-Reply-To: <204760@nixpkgs.nixlore.dev>
References: <204760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204760#issuecomment-1339629305
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wxFormBuilder-unstable-2020-08-18

Iunno how nix-darwin works, but 22.11 & unstable channels have this [bumped to unstable-2022-09-26 with some Darwin fixes](https://github.com/NixOS/nixpkgs/commit/ec987f1e7f19f307023a8a1dfe9e871d0780be40). You might have to change or update your channel?
