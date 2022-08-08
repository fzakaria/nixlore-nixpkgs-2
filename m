From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Mon, 08 Aug 2022 16:57:27 +0000
Message-ID: <185234.c1208373090@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1208373090
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current naming comes C++ which states that you `declare` the `interface` and `define` the `implementation`.

Old modules still have a few remnant mentions of it:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/printing/cupsd.nix#L124
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/printing/cupsd.nix#L297
