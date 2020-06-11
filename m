From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.11.0
Date: Thu, 11 Jun 2020 21:06:16 +0000
Message-ID: <90158.c642928047@nixpkgs.nixlore.dev>
In-Reply-To: <90158@nixpkgs.nixlore.dev>
References: <90158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90158#issuecomment-642928047
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build coqPackages_8_11.mathcomp coqPackages_8_11.mathcomp-analysis coqPackages_8_11.mathcomp-multinomials coqPackages_8_11.mathcomp-real-closed.

@vbgl  Extensive tests have been performed here: https://github.com/math-comp/math-comp-nix/actions/runs/132533090 for every compatible pairs (coq-version, mathcomp-version)
