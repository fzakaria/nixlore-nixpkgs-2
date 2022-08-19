From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: 0.10.1 -> 0.10.2
Date: Fri, 19 Aug 2022 10:05:33 +0000
Message-ID: <187385.r1078590586@nixpkgs.nixlore.dev>
In-Reply-To: <187385@nixpkgs.nixlore.dev>
References: <187385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187385#pullrequestreview-1078590586
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on my machine.
pixelorama 0.10.2 seems to require godot 3.5, which was not yet updated:
https://github.com/NixOS/nixpkgs/pull/186692
