From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] haskellPackages: update stackage and hackage
Date: Mon, 26 Jun 2023 12:40:57 +0000
Message-ID: <236431.c1607387970@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431#issuecomment-1607387970
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can indexed-profunctors, optics-core and optics be bumped again in this PR? I'd like to see Nixpkgs include https://github.com/well-typed/optics/pull/492 (which has been released on Hackage) since that fixes the optics tests and allows it to build on GHC 9.4.*.
