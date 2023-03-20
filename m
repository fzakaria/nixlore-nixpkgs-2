From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.babel
Date: Mon, 20 Mar 2023 12:24:02 +0000
Message-ID: <222180.c1476132671@nixpkgs.nixlore.dev>
In-Reply-To: <222180@nixpkgs.nixlore.dev>
References: <222180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222180#issuecomment-1476132671
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started failing by itself, fixed on staging-next, was unfortunately too big of a rebuild (via sphinx) for the previous cycle.

cebf6aa8fd0da7d70630eb4699ba4f7e6348d6fa
86fc05326935889e2cfc6f0b1bceeeabc63924bf
3607a737006fe222c1eff66ae78bbc1ea5993fb4
a9b7d738fc1437f8d796607ed31093921685b2b4
