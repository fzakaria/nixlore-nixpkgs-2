From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: fix description
Date: Tue, 08 Nov 2022 23:11:28 +0000
Message-ID: <200252.c1307961565@nixpkgs.nixlore.dev>
In-Reply-To: <200252@nixpkgs.nixlore.dev>
References: <200252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200252#issuecomment-1307961565
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, package descriptions should be short, not repeat the package name and not end with a dot. NixOS module descriptions should be full sentences.

I see now the issue. Just for future reference, this what the `enable` description looked like before: `Whether to enable Fast and lightweight DNS proxy as ad-blocker for local network with many features.`.

--
Victor Freire
