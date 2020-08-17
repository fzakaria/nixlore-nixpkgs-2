From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-crev: 0.16.1 -> 0.17.0
Date: Mon, 17 Aug 2020 18:47:25 +0000
Message-ID: <95667.r468747875@nixpkgs.nixlore.dev>
In-Reply-To: <95667@nixpkgs.nixlore.dev>
References: <95667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95667#pullrequestreview-468747875
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of `nixpkgs-review pr 95667` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- cargo-crev

Binary works: :heavy_check_mark:

The formatting of the arguments was getting a bit wonky, so I ran `nixpkgs-fmt` on the derivation.

Let's see if ofborg is still happy and then merge.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
