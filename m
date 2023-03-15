From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 15 Mar 2023 21:37:23 +0000
Message-ID: <209870.c1470878746@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1470878746
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just merged a staging-next, and the next staging-next's quota of ~~horrible stdenv crimes~~ breaking stdenv changes is taken up by #217568, so I think we can just let this cook until staging-next+1 and then immediately go for a full size staging jobset.
