From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_2: 2.7.0 -> 2.7.1
Date: Fri, 04 Sep 2020 04:59:06 +0000
Message-ID: <96995.c686906839@nixpkgs.nixlore.dev>
In-Reply-To: <96995@nixpkgs.nixlore.dev>
References: <96995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96995#issuecomment-686906839
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should we still maintain `irmin_1`? 
AFAIK all the upstream development is going to irmin 2.x; https://github.com/NixOS/nixpkgs/pull/74818 mentions that it was introduced for tezos (not yet in nixpkgs), and tezos [already uses irmin 2](https://gitlab.com/tezos/tezos/-/merge_requests/1956) cc: @alexfmpe irmin_1 maintainer
