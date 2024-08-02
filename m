From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Fri, 02 Aug 2024 21:38:51 +0000
Message-ID: <235147.c2266176071@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2266176071
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your information, implementing [this patch](https://git.hubrecht.ovh/hubrecht/nixos/src/commit/411ce0386c475eb569381b6a9f719ec49e4fc04e/machines/dell-r730/pixelfed/default.nix#L7-L9) by @Tom-Hubrecht fixed it for me.
