From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.26.0 -> 1.30.0
Date: Wed, 10 Mar 2021 23:09:36 +0000
Message-ID: <115421.c796271307@nixpkgs.nixlore.dev>
In-Reply-To: <115421@nixpkgs.nixlore.dev>
References: <115421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115421#issuecomment-796271307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I have the same problem with git on master, and it's also preventing me from fully rebuilding my system to test #115436 (and I assume my `nixpkgs-review` run for that will face the same problem at some point during the night). I've actually ran into it for a while now (at least a month or so), and I usually just waited until I could pull git from the nix cache...

I disabled the test in https://github.com/NixOS/nixpkgs/pull/115847
