From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.clifford: fix broken hash
Date: Sun, 10 Jan 2021 03:53:06 +0000
Message-ID: <108083.r564826572@nixpkgs.nixlore.dev>
In-Reply-To: <108083@nixpkgs.nixlore.dev>
References: <108083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108083#pullrequestreview-564826572
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(I didn't notice that the builds failed until after I approved... Oops.)

Though this is covered in #108799, I feel that it's better to get this in sooner rather than later.

That said, could you also add the stuff from [`cc6bd03` (#108799)](https://github.com/NixOS/nixpkgs/pull/108799/commits/cc6bd032fcc544247494ec0941194f98c1a04f38) that fixes the tests and credits @SuperSandro2000 (by adding `Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>`)?
