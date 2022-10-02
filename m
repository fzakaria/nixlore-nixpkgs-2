From: "bitonic" <bitonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sun, 02 Oct 2022 17:39:04 +0000
Message-ID: <100861.c1264695741@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-1264695741
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded to Mathematica 13.1.0 (not yet in nixpkgs), and got this error again, fixed it by adding a couple of libraries: https://github.com/NixOS/nixpkgs/pull/194102 .
