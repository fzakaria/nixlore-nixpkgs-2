From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dae: fix override existed config issue
Date: Tue, 12 Sep 2023 02:23:03 +0000
Message-ID: <254582.c1714867474@nixpkgs.nixlore.dev>
In-Reply-To: <254582@nixpkgs.nixlore.dev>
References: <254582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254582#issuecomment-1714867474
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me.

Changing type of `openFirewall.port` to `types.port` seems to be better
