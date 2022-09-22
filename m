From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Thu, 22 Sep 2022 22:01:38 +0000
Message-ID: <190682.c1255600149@nixpkgs.nixlore.dev>
In-Reply-To: <190682@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#issuecomment-1255600149
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want, yeah. Probably better to have it in a state where you can reformat the entire file and produce no diff for future changes.

Makes sense :+1: Updated with the `nixpkgs-fmt` form.

> L9 would look nicer if the }: was on its own line

`nixpkgs-fmt` agreed and made the change for me :partying_face: 

>  the review: commits should be squashed into ldmud.

:heavy_check_mark:  Rebased to just the one commit - [065000](https://github.com/NixOS/nixpkgs/pull/190682/commits/0650000314d6a3bff5d63a74f14a2094946126f6) (_strange commit hash!_ :four_leaf_clover: )
