From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: upgrade to Dune 3
Date: Sat, 01 Oct 2022 18:20:16 +0000
Message-ID: <193942.c1264445000@nixpkgs.nixlore.dev>
In-Reply-To: <193942@nixpkgs.nixlore.dev>
References: <193942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193942#issuecomment-1264445000
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the use have control over which dune version they want?

That's an option, but I don't see any use case for it yet (given that Dune respects backward-compatibility pretty well and allows users to set which version of the Dune language they want to use).
