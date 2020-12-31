From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Thu, 31 Dec 2020 10:59:41 +0000
Message-ID: <106663.c752924594@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-752924594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be feasible to have
that as something Hydra would test?

Yes and its one of those topics that's been open for years. We need to revisit `release.nix` and the Hydra jobs we have, but there's only few people with those permissions to adjust jobs and nothing happens there.
