From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.buildShellExtension: fix cross compilation
Date: Wed, 21 Jun 2023 09:40:19 +0000
Message-ID: <238924.c1600520736@nixpkgs.nixlore.dev>
In-Reply-To: <238924@nixpkgs.nixlore.dev>
References: <238924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238924#issuecomment-1600520736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Um, what is `buildPackages` and where does it come from? Never seen that before.

You can find about it in https://nixos.org/manual/nixpkgs/unstable/#chap-cross

And as this is a 0 rebuild change (at least for the native compilation case), the PR template is mostly useless.
