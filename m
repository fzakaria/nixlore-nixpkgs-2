From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.ecpy: unbreak due to invalid code
Date: Sun, 29 Nov 2020 18:50:25 +0000
Message-ID: <105387.c735438002@nixpkgs.nixlore.dev>
In-Reply-To: <105387@nixpkgs.nixlore.dev>
References: <105387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105387#issuecomment-735438002
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I a not sure how to cleanly patch this problem, here I remove the line because nix provides the future dependency, but I don't know how it should be done with other setups
