From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zathura: init
Date: Sat, 02 Apr 2022 14:09:53 +0000
Message-ID: <166709.c1086648855@nixpkgs.nixlore.dev>
In-Reply-To: <166709@nixpkgs.nixlore.dev>
References: <166709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166709#issuecomment-1086648855
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if NixOS can provide the interface for configuration of so many other things, why not also this?

because HM was not possible/harder to use as a module. For a datapoint, I've added a neovim module to nixpkgs but I now regret it as it's not in sync with HM and is unnecessarily confusing.
