From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: install documentation to -with-packages output
Date: Sun, 15 Jan 2023 16:36:59 +0000
Message-ID: <210762.c1383195223@nixpkgs.nixlore.dev>
In-Reply-To: <210762@nixpkgs.nixlore.dev>
References: <210762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210762#issuecomment-1383195223
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn for me it is mostly about correctness, i.e. having it look as normal as possible. Also it has been requested a couple of times now and there really is no cost, as we have the doc outputs in the dependency closure already anyways.
