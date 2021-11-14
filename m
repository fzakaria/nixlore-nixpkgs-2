From: "Redecorating" <Redecorating@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mbp2018-bridge build fails
Date: Sun, 14 Nov 2021 01:13:40 +0000
Message-ID: <120720.c968184983@nixpkgs.nixlore.dev>
In-Reply-To: <120720@nixpkgs.nixlore.dev>
References: <120720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120720#issuecomment-968184983
X-GitHub-Login: Redecorating
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also doesn't have tags, but this fork has been updated with some bug fixes and the module renamed from "bce" to "apple-bce", and might be a better one to package. https://github.com/t2linux/apple-bce-drv

Also notable is this one that has the same bigfixes + the ability to disable audio https://github.com/t2linux/nixos-overlay/blob/master/packages/kernel-modules/apple-bce/default.nix
