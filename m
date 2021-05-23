From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 17:15:37 +0000
Message-ID: <124155.c846595823@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846595823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The flexibility sounded nice originally, but practice has shown us that for most people the price is too high, so we (upstream) are in the process of designing a different configuration format. The plans are to use standard YAML with additional checks, so there it will be much easier and I'll certainly want it for the NixOS service. (Extra lua without checks should still be possible in some way, if people need something very specific.)

Is that something that could be considered for knot as well?
