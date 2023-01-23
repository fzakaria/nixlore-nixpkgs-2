From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc924Binary: remove unnecessary hadrian workaround
Date: Mon, 23 Jan 2023 13:54:38 +0000
Message-ID: <212099.c1400389500@nixpkgs.nixlore.dev>
In-Reply-To: <212099@nixpkgs.nixlore.dev>
References: <212099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212099#issuecomment-1400389500
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Dynamic Libraries are disabled in the binary package sets, so TH doesn't work.
