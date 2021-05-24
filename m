From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 05:12:07 +0000
Message-ID: <124215.c846742458@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-846742458
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sumnerevans I got the error as far back as a73020b2a150322c9832b50baeb0296ba3b13dd7 which is 1 month ago. That makes me think that my nix store or something has been put in a bad state by the recent nixpkgs update?
